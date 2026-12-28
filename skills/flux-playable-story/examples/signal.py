"""Build Across the Sound, a playable Flux scene. Python 3.9+, standard library."""
import argparse
import json
import math
import uuid
from pathlib import Path

DURATION = 13
# Start and release times in seconds. Live playback has no prerecorded contacts.
TAKES = {
    "Quick": [(3.0, 3.2), (3.7, 3.9), (4.6, 4.8)],
    "Slow": [(3.0, 3.2), (5.2, 5.4)],
    "Held": [(3.0, 6.6)],
    "Single": [(3.0, 3.2)],
    "Early": [(2.1, 2.9)],
    "Late": [(6.2, 6.4), (6.9, 7.1)],
}


def take(name, presses):
    """Script touches only. Rehearsals and live viewers use the same controller."""
    gestures = []
    for frame in range(DURATION * 30 + 1):
        t = frame / 30
        contacts = {}
        for i, (start, end) in enumerate(presses):
            if round(start*30) <= frame <= round(end*30):
                x = .22 if i % 2 == 0 else .72
                owner = 0 if x < .5 else 1
                # Slow exercises the Full Pad. The other tests use the viewer.
                channel = "0" if name == "Slow" else str(10 + owner)
                contacts[channel] = dict(position=[x, .4], start=[x, .4], began=start,
                    moved=t, hold=t-start, down=t < end, resting=False,
                    press=frame == round(start*30), release=frame == round(end*30),
                    travel=0, tap=False, velocity=[0, 0], owner=owner)
        gestures.append(dict(contacts=contacts, strikes=[], time=t))
    return dict(id=uid("take/" + name), name=name, duration=DURATION, loop=False,
                automation=[], ports=[], samples=[], gestures=gestures, moments=[], video=[],
                transform=dict(counterpoint=False, delay=.35, mirrorX=False, mirrorY=False, speed=1))


def uid(name):
    return str(uuid.uuid5(uuid.NAMESPACE_URL, "flux-community/across-the-sound/" + name)).upper()


class Scene:
    """Small writer for Flux 1.8. A tuple names a patch output."""
    def __init__(self):
        self.doc = dict(version=10, patches=[], links=[], ports=[], presets=[],
                        mappings=[], library=[], fadeSeconds=0)
        self.rows = {}
        self.clock = self.add(0, "Time", "Playback"), "Seconds"

    def add(self, col, kind, name, **inputs):
        key = uid(name)
        row = self.rows.get(col, 0)
        self.rows[col] = row + 1
        node = dict(id=key, title=name, kind=kind, position=[col * 380, row * 440],
                    colors={}, numbers={})
        self.doc["patches"].append(node)
        for field, value in inputs.items():
            if isinstance(value, tuple):
                source, port = value
                self.doc["links"].append(dict(source=dict(id=source, name=port),
                                              target=dict(id=key, name=field)))
            elif field == "text":
                node["text"] = value
            elif isinstance(value, str):
                r, g, b = bytes.fromhex(value)
                node["colors"][field] = dict(r=r/255, g=g/255, b=b/255, a=1)
            else:
                node["numbers"][field] = value
        return key

    def publish(self, name, node, socket):
        self.doc["ports"].append(dict(id=uid("control/" + name), label=name,
                                      direction="input", signal="number",
                                      socket=dict(id=node, name=socket)))

    def expr(self, col, name, code, **signals):
        return self.add(col, "Expression", name, text=code, **signals), "Value"

    def blend(self, col, name, base, layer, amount=1, mode=0):
        return self.add(col, "Blend", name, Base=(base, "Image"), Layer=(layer, "Image"),
                        Opacity=amount, Mode=mode)


def signals(s):
    def edge(col, name, value):
        return s.add(col, "Threshold", name, Value=value, Threshold=.5), "Pulse"

    def stamp(col, name, event):
        return s.add(col, "Sample & Hold", name, Value=s.clock,
                     Trigger=event, Initial=-99), "Value"

    down = s.add(0, "Touch Contact", "Full Pad"), "Down"
    for i in range(4):
        corner = s.add(0, "Player Corner", f"Viewer {i+1}", Player=i)
        down = s.expr(1, f"Include corner {i+1}", "max(held,prior)",
                      held=(corner, "Down"), prior=down)

    # Detect the edge before opening the window. An early hold is not a new press.
    press = stamp(2, "Last press", edge(2, "Fresh contact", down))
    valid = s.expr(3, "Inside the invitation", "(began>=2.5)*(began<6)*(tick-began<.1)",
                   tick=s.clock, began=press)
    pulse = edge(3, "One flash", valid)
    clean = s.add(3, "Event Throttle", "Separate presses", Trigger=pulse, Seconds=.45)
    count = s.add(4, "Counter", "Press count", Trigger=(clean, "Pulse")), "Value"
    first = stamp(4, "First tap", edge(4, "First edge", count))
    both = s.expr(5, "Pair complete", "marks>1.5", marks=count)
    second = stamp(5, "Second tap", edge(5, "Second edge", both))

    # The two latched times never change on a third tap. Fill only missing flashes.
    one = s.expr(6, "First signal", "if(a>0,a,6.3)", a=first)
    two = s.expr(6, "Second signal", "if(b>0,b,if(a>0,6.65,7.2))", a=first, b=second)
    span = s.expr(6, "Remember the interval", "if(b>0,b-a,.90)", a=first, b=second)
    wait = s.add(6, "Interpolation", "Distance", A=.8, B=1.6, Mix=.5)
    s.publish("Reply wait", wait, "Mix")
    reply = s.expr(7, "Reply begins", "sent+pause", sent=two, pause=(wait, "Value"))
    finish = s.expr(8, "Reply ends", "start+gap", start=reply, gap=span)
    invite = s.expr(6, "Your turn", "(tick>=2.5)*(tick<6)*(won<0)",
                    tick=s.clock, won=second)
    once = s.expr(6, "One received", "a>0", a=first)

    def flash(name, at):
        return s.expr(9, name,
                      "smoothstep(0,.045,tick-at)-smoothstep(.15,.31,tick-at)",
                      tick=s.clock, at=at)

    outgoing = s.expr(10, "Amber", "max(a,b)", a=flash("First light", one),
                      b=flash("Second light", two))
    return_light = s.expr(10, "Mint", "max(hello,max(a,b))", hello=flash("Hello", .9),
                          a=flash("Reply one", reply), b=flash("Reply two", finish))
    elapsed = s.expr(10, "After the answer", "tick-endtime", tick=s.clock, endtime=finish)
    return invite, once, outgoing, return_light, elapsed


def sound(s, gold, mint):
    # Short radio pips use the very same envelopes as the lamps.
    ports = {}
    for label, control, hz, slot in [("Shore", gold, 530, "A"), ("Sea", mint, 830, "B")]:
        gate = s.expr(11, label + " gate", "v>.025", v=control)
        power = s.expr(11, label + " level", ".27*v", v=control)
        osc = s.add(12, "Oscillator", label + " signal", Frequency=hz, Level=power,
                    Tone=.08, Gate=gate, Release=.02)
        ports[slot] = osc, "Audio"
    bus = s.add(13, "Audio Mixer", "Signals", Level=1, **ports)
    output = s.add(14, "Audio Output", "Receiver", Level=.8, Audio=(bus, "Audio"))
    s.publish("Volume", output, "Level")


def picture(s, invite, once, gold, mint, elapsed):
    def box(name, x, y, w, h, color):
        return s.add(13, "Rectangle", name, Width=w, Height=h, X=x, Y=y,
                     Color=color, Softness=.0015)

    def disc(name, x, y, r, color, soft=.001):
        return s.add(14, "Circle", name, X=x, Y=y, Radius=r, Color=color, Softness=soft)

    def stack(name, items):
        level = 15
        while len(items) > 1:
            pairs = [s.blend(level, f"{name} {level}.{i}", items[i], items[i+1])
                     for i in range(0, len(items)-1, 2)]
            items = pairs + (items[-1:] if len(items) % 2 else [])
            level += 1
        return items[0]

    def shift(name, image, x, y, angle=0):
        return s.add(23, "Transform", name, Image=(image, "Image"),
                     X=x, Y=y, Angle=angle, Scale=1)

    sea = "0b3451"
    dark = "081b33"
    sky = s.add(12, "Gradient", "Evening", Start="102047", End="90528a", Angle=90, Style=0)
    background = [sky, disc("Moon", .795, .235, .098, "ffdda6")]
    for i in range(21):
        background.append(disc(f"Star {i}", .04+(i*.173) % .90, .04+(i*.383) % .39,
                               .0025+.001*(i%3), "ffe9c2"))
    for i in range(8):
        background.append(disc(f"Far shore {i}", .14*i, .65, .09+.07*math.sin(i*2.3)**2,
                               "244068"))
    background.append(box("Water", .5, .795, 1, .41, sea))
    for i in range(16):
        x = s.expr(12, f"Drift {i}", f"{.787+.016*math.cos(i):.4f}+.019*sin(tick+{i})",
                   tick=s.clock)
        background.append(box(f"Moon path {i}", x, .607+i*.023, .046+(i%4)*.024,
                              .004, "ba8984" if i%3 else "efba86"))
    for i in range(17):
        x = s.expr(12, f"Wave {i}", f"{.07+(i*.27)%.87:.4f}+.021*sin(tick*1.7+{i})",
                   tick=s.clock)
        background.append(box(f"Waterline {i}", x, .62+(i*.119)%.35, .047, .004, "296284"))

    # The shore stays fixed. The boat keeps bobbing even while waiting for input.
    background += [
        disc("Headland", .036, .796, .289, dark),
        disc("Rocks", .175, .818, .176, dark),
        box("Stone", .205, .52, .079, .39, "f4cd9d"),
        box("Paint", .205, .50, .079, .08, "e06455"),
        box("Side", .236, .52, .017, .39, "c17263"),
        box("Door", .195, .662, .018, .082, dark),
        box("Rail", .205, .354, .12, .017, dark),
        disc("Roof", .205, .235, .055, dark),
        box("Lantern room", .205, .296, .069, .103, dark),
        box("Glass", .205, .296, .057, .075, "be7251"),
        box("West mullion", .192, .296, .003, .076, dark),
        box("East mullion", .218, .296, .003, .076, dark),
        box("Tower window", .196, .412, .013, .038, "794052"),
        box("Eaves", .205, .24, .098, .015, dark),
        box("Finial", .205, .17, .005, .044, "ffb768"),
        box("Step", .205, .71, .089, .025, dark),
        disc("Lower ledge", .235, .826, .134, dark),
        disc("Boulder", .279, .853, .064, dark),
        box("Hut", .106, .643, .103, .086, "ab5057"),
        box("Shingles", .106, .60, .117, .024, dark),
        box("Hut light", .087, .64, .018, .026, "ffbf74"),
        box("Kitchen", .121, .64, .018, .026, "ffbf74"),
        box("Chimney", .076, .568, .016, .05, dark),
        disc("Bank", .07, .893, .178, dark),
    ]
    stage = stack("Coast", background)
    beacon = stack("Amber signal", [
        disc("Amber halo", .205, .296, .095, "fb982d", .1),
        disc("Amber lens", .205, .296, .042, "fffbb1")])
    stage = s.blend(22, "Shore light", stage, beacon, gold, 1)
    hull = stack("Boat", [
        box("Mast", .495, .413, .006, .18, dark),
        box("Flag", .512, .338, .031, .029, "ff7863"),
        box("Wheelhouse", .485, .481, .08, .084, "f6ca97"),
        box("Roof trim", .485, .442, .095, .014, dark),
        box("Windows", .485, .479, .068, .037, dark),
        box("Frame", .485, .479, .005, .038, "f6ca97"),
        box("Hull", .5, .537, .207, .059, "f27755"),
        box("Hull glint", .5, .548, .207, .009, "ffc174"),
        box("Keel", .5, .571, .188, .015, dark),
        box("Running light", .433, .492, .012, .046, dark),
        disc("Lamp", .433, .467, .014, "63a9a9")])
    lamp = stack("Green signal", [
        disc("Sea halo", .433, .467, .079, "26ffb5", .075),
        disc("Sea lens", .433, .467, .033, "f4fff6")])
    boat = s.blend(22, "Ship light", hull, lamp, mint, 1)
    x = s.expr(12, "Come home", ".22+.18*(1-smoothstep(0,2.4,tick))-.28*smoothstep(.42,2.6,age)",
               tick=s.clock, age=elapsed)
    y = s.expr(12, "Heave", ".176+.011*sin(2.65*tick)", tick=s.clock)
    moving = shift("Return", boat, x, y)
    stage = s.blend(24, "Harbor", stage, moving)

    def prompt(message):
        text = s.add(15, "Text", message, text=message, Size=.046, Color="fff0bf")
        return shift(message + " position", text, 0, -.30)

    cue = s.add(24, "Media Mix", "What remains", A=(prompt("TAP TWICE"), "Image"),
                B=(prompt("ONE MORE"), "Image"), Mix=once)
    # Replace the whole label, including the transparent area around the letters.
    card = s.blend(25, "Invitation", stage, cue, invite)
    s.add(26, "Render", "Across the Sound", Image=(card, "Image"), Glow=0)


def build():
    s = Scene()
    invite, once, amber, mint, age = signals(s)
    sound(s, amber, mint)
    picture(s, invite, once, amber, mint, age)
    s.doc["variationTakes"] = dict(counterpointDelay=.35,
        baseline=dict(autoPlay=False, automation=[], duration=DURATION, gestures=[],
                      loop=False, moments=[]),
        takes=[take(name, presses) for name, presses in TAKES.items()])
    return s.doc


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("output", type=Path, help="A new .flux document")
    args = parser.parse_args()
    if args.output.suffix != ".flux":
        parser.error("Choose a new filename ending in .flux")
    try:
        scene = build()
        with args.output.open("x", encoding="utf-8") as out:
            json.dump(scene, out, allow_nan=False, separators=(",", ":"))
    except OSError as error:
        parser.error(str(error))
