"""Build one editable, offline Flux 1.8 example. Uses only the Python standard library."""
import argparse
import base64
import json
import math
import random
import sys
import uuid
import wave
from array import array
from pathlib import Path

RATE = 48000
# File time, duration and peak. The common playback trigger adds 0.20 s.
ACCENTS = {
    "Lamp": [(0.30, .22, .42), (.59, .41, .39), (1.70, .30, .23), (2.13, .57, .21)],
    "Kettle": [(2.20, .24, .39), (2.49, .22, .40), (2.76, .25, .38), (3.08, .42, .44)],
}


def rehearsal(actor):
    """Two different textures of filtered noise, with a gap between accents."""
    audio = array("f", [0]) * (4 * RATE)
    rng = random.Random(actor)
    for start, duration, peak in ACCENTS[actor]:
        length = round(duration * RATE)
        slow = 0.0
        for i in range(length):
            noise = rng.uniform(-1, 1)
            slow += .12 * (noise - slow)
            sample = 2.9 * slow if actor == "Lamp" else noise - slow
            envelope = min(1, i / 1200, (length - i) / 2400)
            audio[round(start * RATE) + i] = peak * envelope * max(-1, min(1, sample))
    return audio


def read_take(path):
    with wave.open(str(path), "rb") as wav:
        if (wav.getnchannels(), wav.getsampwidth(), wav.getframerate()) != (1, 2, RATE):
            raise ValueError(f"{path} needs mono 16-bit PCM at 48000 Hz")
        frames = wav.getnframes()
        if frames < 2:
            raise ValueError(f"{path} needs at least 2 audio frames for Flux")
        if frames > 4.8 * RATE:
            raise ValueError(f"{path} must fit between the trigger and the end (4.8 s)")
        pcm = wav.readframes(frames)
        if len(pcm) != frames * wav.getsampwidth():
            raise ValueError(f"Truncated recording in {path}")
    samples = array("h", pcm)
    if not any(samples):
        print(f"{path} is silent. Keeping it for the full duration.", file=sys.stderr)
    if sys.byteorder != "little":
        samples.byteswap()
    return array("f", (x / 32768 for x in samples))


def asset(samples):
    # A Flux sample has two planar, little-endian float channels.
    stereo = samples * 2
    if sys.byteorder != "little":
        stereo.byteswap()
    return base64.b64encode(b"FluxPCM1" + stereo.tobytes()).decode("ascii")


def identity(title):
    return str(uuid.uuid5(uuid.NAMESPACE_URL, "flux-community/kitchen/" + title)).upper()


def build(lamp, kettle):
    scene = dict(version=10, patches=[], links=[], ports=[], presets=[],
                 mappings=[], library=[], fadeSeconds=0)
    rows = {}

    def patch(column, kind, title, *, color=None, text=None, sound=None, **inputs):
        key = identity(title)
        row = rows.get(column, 0)
        rows[column] = row + 1
        node = dict(id=key, title=title, kind=kind, position=[column * 380, row * 440],
                    colors={}, numbers={})
        scene["patches"].append(node)
        if color:
            r, g, b = bytes.fromhex(color)
            node["colors"]["Color"] = dict(r=r/255, g=g/255, b=b/255, a=1)
        if text:
            node["text"] = text
        if sound is not None:
            node["asset"] = asset(sound)
        for name, value in inputs.items():
            if isinstance(value, tuple):
                source, port = value
                scene["links"].append(dict(source=dict(id=source, name=port),
                                           target=dict(id=key, name=name)))
            else:
                node["numbers"][name] = value
        return key

    def publish(label, key, field):
        scene["ports"].append(dict(id=identity(label), label=label, direction="input",
                                   signal="number", socket=dict(id=key, name=field)))

    clock = patch(0, "Time", "Clock")
    gate = patch(1, "Expression", "Start at 0.20 s", text="min(1,max(0,tick*30-5))",
                 tick=(clock, "Seconds"))
    cue = patch(2, "Threshold", "Start once", Value=(gate, "Value"), Threshold=.5)

    def player(actor, samples):
        return patch(3, "Sample Player", actor + " take", sound=samples, Player=0,
                     Level=1, Rate=1, Repeat=0, Trigger=(cue, "Pulse"))

    def actor(name, track, gain):
        meter = patch(4, "Audio Follower", name + " voice", Audio=(track, "Audio"),
                      Gain=gain, Threshold=.025, Release=.040)
        publish(name + " sensitivity", meter, "Gain")
        recent = patch(5, "Smooth", name + " memory", Value=(meter, "Value"), Seconds=.078)
        pressure = patch(6, "Expression", name + " articulation",
                         text="smoothstep(.135,.785,voice*1.52-lag*.74)",
                         voice=(meter, "Value"), lag=(recent, "Value"))
        motion = patch(7, "Smooth", name + " inertia", Value=(pressure, "Value"), Seconds=.032)
        return (motion, "Value"), (meter, "Audio")

    first = player("Lamp", lamp)
    second = first if kettle is None else player("Kettle", kettle)
    light, left = actor("Lamp", first, 2.05)
    steam, right = actor("Kettle", second, 2.10)
    mix = patch(5, "Audio Mixer", "Two returns", A=left, B=right, Level=.5)
    output = patch(6, "Audio Output", "House", Audio=(mix, "Audio"), Level=1)
    publish("Playback level", output, "Level")

    def formula(title, expression, **signals):
        return patch(9, "Expression", title, text=expression, **signals), "Value"

    def box(name, x, y, width, height, color, softness=.002):
        return patch(10, "Rectangle", name, X=x, Y=y, Width=width, Height=height,
                     Softness=softness, color=color)

    def disc(name, x, y, radius, color, softness=.002):
        return patch(11, "Circle", name, X=x, Y=y, Radius=radius, Softness=softness, color=color)

    def combine(pictures, label, column=12):
        # Pair neighbors to keep the compositing chain shallow.
        while len(pictures) > 1:
            merged = []
            for i in range(0, len(pictures) - 1, 2):
                merged.append(patch(column, "Blend", f"{label} {column}-{i//2}",
                                    Base=(pictures[i], "Image"), Layer=(pictures[i+1], "Image"),
                                    Opacity=1, Mode=0))
            pictures = merged + (pictures[-1:] if len(pictures) % 2 else [])
            column += 1
        return pictures[0]

    # A fixed lamp and its pool of light on the counter.
    room = "24223e"
    pool = formula("Pool width", ".064+.217*v", v=light)
    halo = formula("Light spill", ".089+.23*v", v=light)
    stage = [
        box("Wall", .5, .5, 1, 1, room, 0),
        box("Back rail", .5, .676, 1, .009, "da7b57"),
        box("Counter", .5, .84, 1, .32, "8c4245", 0),
        box("Front edge", .5, .93, 1, .14, "512b41", 0),
        box("Edge glint", .5, .862, 1, .006, "f89963"),
        box("Lamp foot", .132, .765, .132, .033, "131931", .008),
        box("Lamp stem", .132, .534, .013, .43, "ed7955"),
        box("Lamp arm", .243, .318, .222, .018, "ed7955"),
        disc("Joint", .132, .318, .035, "fac064"),
        disc("Pin", .132, .318, .014, room),
        box("Socket", .354, .365, .023, .104, "ffc26d"),
        disc("Shade", .354, .462, .116, "f2644d"),
        box("Shade cut", .354, .544, .148, .104, room, 0),
        disc("Filament", .354, .495, .033, "fff4b7"),
        disc("Vent one", .336, .387, .008, "ffca68"),
        disc("Vent two", .354, .387, .008, "ffca68"),
        disc("Vent three", .372, .387, .008, "ffca68"),
        box("Brass rim", .354, .477, .143, .027, "ffad52"),
        box("Glow", .354, .779, halo, .05, "f19649", .020),
        box("Pool", .354, .779, pool, .029, "fff2a7", .009),
    ]
    # The handle, stem and spout are fixed references for the steam.
    stage += [
        disc("Handle", .782, .576, .125, "ee9165"),
        disc("Handle gap", .782, .576, .091, room),
        box("Spout neck", .592, .527, .029, .131, "77dbcd"),
        box("Spout lip", .592, .459, .047, .019, "ffd98a"),
        box("Spout elbow", .63, .581, .098, .068, "51bcb9", .018),
        disc("Enamel", .708, .605, .183, "43b9b7"),
        box("Bottom trim", .708, .772, .129, .041, "19324b", .006),
        box("Racing stripe", .708, .700, .176, .011, "79ded0"),
        box("Lid", .708, .452, .139, .035, "79ded0", .008),
        box("Lid rim", .708, .468, .148, .012, "186486"),
        disc("Knob", .708, .411, .031, "ffc463"),
        disc("Large glint", .662, .537, .023, "adebdd"),
        disc("Small glint", .645, .582, .010, "adebdd"),
    ]
    # Place the spill behind the bulb, using one dimmer for the whole cone.
    strips = [box(f"Ray {i}", .354, .51 + i * .023, .040 + i * .013,
                  .027, "ffbb72", .003) for i in range(12)]
    brightness = formula("Beam strength", ".06+.18*v", v=light)
    beam = patch(16, "Blur", "Soften the beam", Image=(combine(strips, "Beam"), "Image"), Radius=7)
    stage_light = patch(17, "Blend", "Cast light", Base=(combine(stage, "Stage"), "Image"),
                        Layer=(beam, "Image"), Opacity=brightness, Mode=0)
    tip = patch(8, "Smooth", "Steam tip", Value=steam, Seconds=.046)
    clouds = []
    for i in range(10):
        t = i / 9
        y = formula(f"Rise {i}", f".438-{.226*t:.4f}*v-{.050*t:.4f}*lag",
                    v=steam, lag=(tip, "Value"))
        x = .592 + .012 * math.sin(7 * t)
        clouds.append(disc(f"Curl {i}", x, y, .022 + .020*t, "def9ee", .013))
    opacity = formula("Steam opacity", ".88*smoothstep(.05,.65,v)", v=steam)
    picture = patch(18, "Blend", "Steam over the kitchen", Base=(stage_light, "Image"),
                    Layer=(combine(clouds, "Clouds"), "Image"), Opacity=opacity, Mode=0)
    patch(19, "Render", "Kitchen counter", Image=(picture, "Image"), Glow=0)
    return scene


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("output", type=Path, help="New .flux document")
    parser.add_argument("--lamp", type=Path, help="Lamp WAV, including pauses")
    parser.add_argument("--delay-lamp", action="store_true", help="Prepend 400 ms to the lamp")
    group = parser.add_mutually_exclusive_group()
    group.add_argument("--kettle", type=Path, help="Kettle WAV, including pauses")
    group.add_argument("--shared", action="store_true", help="Use the lamp player for both actors")
    args = parser.parse_args()
    if args.output.suffix != ".flux":
        parser.error("Choose a new filename ending in .flux")
    if args.shared and args.delay_lamp:
        parser.error("A shared player cannot delay just the lamp")
    try:
        lamp = read_take(args.lamp) if args.lamp else rehearsal("Lamp")
        if args.delay_lamp:
            lamp = array("f", [0]) * (RATE * 2 // 5) + lamp
            if len(lamp) > 4.8 * RATE:
                parser.error("Leave 400 ms at the end for the delayed lamp")
        kettle = None
        if not args.shared:
            kettle = read_take(args.kettle) if args.kettle else rehearsal("Kettle")
        scene = build(lamp, kettle)
        with args.output.open("x", encoding="utf-8") as out:
            json.dump(scene, out, indent=2, allow_nan=False)
    except (ValueError, wave.Error, EOFError, OSError) as error:
        parser.error(str(error) or "Invalid WAV file")


if __name__ == "__main__":
    main()
