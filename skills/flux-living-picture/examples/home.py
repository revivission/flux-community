"""Build Home Light, an editable Flux example. Python 3.9+, standard library."""
import argparse
import base64
import json
import math
import random
import struct
import uuid
import zlib
from pathlib import Path

W, H = 960, 540


class Print:
    """Draw the supplied illustration and transparent props from scratch."""
    def __init__(self):
        self.rows = [bytearray(W * 4) for _ in range(H)]

    def line(self, y, left, right, ink):
        a, b = max(0, round(left)), min(W, round(right))
        if 0 <= y < H and a < b:
            self.rows[y][4*a:4*b] = ink * (b-a)

    def box(self, x, y, width, height, color):
        ink = bytes.fromhex(color + "ff")
        for j in range(y, y+height):
            self.line(j, x, x+width, ink)

    def disc(self, x, y, radius, color):
        ink = bytes.fromhex(color + "ff")
        for j in range(-radius, radius+1):
            dx = math.sqrt(radius**2 - j**2)
            self.line(y+j, x-dx, x+dx, ink)

    def shape(self, color, *points):
        ink = bytes.fromhex(color + "ff")
        edges = list(zip(points, points[1:] + points[:1]))
        ys = [y for _, y in points]
        for y in range(min(ys), max(ys)):
            xs = sorted(x + (u-x)*(y-v)/(w-v) for (x, v), (u, w) in edges
                        if min(v, w) <= y < max(v, w))
            for a, b in zip(xs[::2], xs[1::2]):
                self.line(y, a, b, ink)

    def png(self):
        def chunk(tag, data):
            return (struct.pack(">I", len(data)) + tag + data
                    + struct.pack(">I", zlib.crc32(tag + data)))
        raw = b"".join(b"\0" + row for row in self.rows)
        header = struct.pack(">IIBBBBB", W, H, 8, 6, 0, 0, 0)
        return (b"\x89PNG\r\n\x1a\n" + chunk(b"IHDR", header)
                + chunk(b"IDAT", zlib.compress(raw, 9)) + chunk(b"IEND", b""))


def harbor():
    p = Print()
    rng = random.Random(417)
    for y in range(H):
        if y < 306:
            a, b, t = (76, 73, 125), (255, 163, 102), (y/306)**.84
        else:
            a, b, t = (70, 149, 159), (14, 44, 73), (y-306)/234
        p.line(y, 0, W, bytes(round(x+(z-x)*t) for x, z in zip(a, b)) + b"\xff")
    p.disc(325, 211, 81, "ffdf90")
    for x, y, length in [(112, 85, 140), (30, 98, 156), (430, 160, 190), (272, 180, 115)]:
        p.shape("ffb487", (x,y), (x+25,y-6), (x+length-30,y-3), (x+length,y+2), (x,y+3))
    p.shape("916782", (0,185), (97,198), (215,256), (280,262), (379,294),
            (544,238), (676,252), (820,174), (960,146), (960,306), (0,306))
    p.shape("4c5279", (0,215), (87,227), (168,276), (290,299), (292,306), (0,306))
    p.shape("253958", (0,267), (110,280), (202,306), (0,306))
    for i in range(550):
        x, y = rng.randrange(W), rng.randrange(307,H)
        ink = rng.choice(["599ca8", "37768b", "275c78"])
        if abs(x-325) < 18 + .34*(y-306):
            ink = rng.choice(["ffbd70", "f98967", "ffe19c"])
        p.box(x, y, rng.randint(4,46), rng.randint(1,3), ink)
    # Lighthouse lens at (762, 135). All stonework stays above the water mask.
    p.shape("f8dbb6", (745,147), (779,147), (793,284), (730,284))
    p.shape("cb5260", (741,183), (783,183), (786,213), (738,213))
    p.shape("a8415b", (736,242), (789,242), (792,268), (733,268))
    p.shape("7e465e", (772,147), (779,147), (793,284), (778,284))
    p.box(739,116,46,34,"233555")
    p.box(743,122,38,24,"ffbd5d")
    p.box(753,122,18,24,"fff6bb")
    p.box(731,148,62,7,"1d2947")
    p.shape("192a46",(730,117),(762,94),(794,117))
    p.box(760,84,4,17,"20304d")
    p.box(752,220,9,15,"213554")
    p.box(807,245,66,36,"f7c7a1")
    p.shape("8d374c",(796,246),(814,224),(858,224),(880,246))
    for x in [817,838,855]:
        p.box(x,254,8,12,"ffe693")
    for x in range(873,960,12):
        h = rng.randint(38,86)
        p.shape("17394d",(x-16,268),(x,265-h),(x+16,268))
    p.shape("1b344b",(570,308),(642,291),(676,272),(733,257),(809,274),
            (872,255),(960,240),(960,327),(795,332),(740,320))
    p.shape("12283f",(684,317),(734,286),(854,315),(902,275),(960,263),(960,335))
    return p.png()


def cutter():
    p = Print()
    p.box(478,195,4,116,"42283b")
    p.shape("fc6a46",(481,196),(511,201),(481,207))
    p.shape("fff2cb",(475,206),(475,295),(419,295))
    p.shape("ffc477",(486,227),(534,294),(486,294))
    p.shape("ec5c47",(404,300),(554,300),(528,323),(428,323))
    p.shape("192943",(416,312),(541,312),(528,323),(428,323))
    return p.png()


def beam():
    p = Print()
    for j in range(-50, 51):
        p.line(270+j, 0, 480-9.6*abs(j), bytes.fromhex("ffdd83ff"))
    return p.png()


def uid(name):
    return str(uuid.uuid5(uuid.NAMESPACE_URL, "flux-community/home-light/" + name)).upper()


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
            elif isinstance(value, bytes):
                node["asset"] = base64.b64encode(value).decode("ascii")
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


def build(background):
    s = Scene()

    def dial(name, initial):
        fader = s.add(0, "Interpolation", name, A=0, B=1, Mix=initial)
        s.publish(name, fader, "Mix")
        return fader, "Value"

    sea = dial("Swell", .8)
    light = dial("Beacon", .85)
    visible = dial("Boat", 1)
    drive = dial("Auto sail", 1)
    knob = dial("Position", .25)

    # Only the open water gets displaced. Keep the coast on the original layer.
    plate = s.add(1, "Image Loader", "Harbor", file=background)
    phase = s.expr(1, "Long waves", "5+4.9*sin(.72*tick)", tick=s.clock)
    wave = s.add(2, "Ripple", "Surface", Image=(plate, "Image"), X=.35, Y=.58,
                 Phase=phase, Amount=.007, Rings=14)
    mask = s.add(2, "Rectangle", "Open water", Width=1, Height=.35,
                 X=.5, Y=.825, Softness=.012, Color="ffffff")
    moving = s.blend(3, "Mask water", wave, mask, mode=3)
    coast = s.blend(4, "Keep the cliffs", plate, moving, sea)

    # The beam starts at its own image center. Offsets are relative to the viewer.
    ray = s.add(1, "Image Loader", "Beam", file=beam())
    angle = s.expr(2, "Sweep", "-6+12*cos(.92*tick)", tick=s.clock)
    sweep = s.add(3, "Transform", "Lens pivot", Image=(ray, "Image"),
                  X=762/W-.5, Y=135/H-.5, Angle=angle, Scale=1.8)
    soft = s.add(4, "Blur", "Haze", Image=(sweep, "Image"), Radius=9)
    alpha = s.expr(4, "Beacon power", "lamp*(.14+.23*pow(.5+.5*cos(.92*tick),3))",
                   lamp=light, tick=s.clock)
    view = s.blend(5, "Light on air", coast, soft, alpha, mode=1)

    # One travel value owns position and scale. Pitch and heave share the water dial.
    hull = s.add(1, "Image Loader", "Cutter", file=cutter())
    trip = s.expr(2, "Course", "auto*smoothstep(.5,9.5,tick)+(1-auto)*hand",
                  auto=drive, hand=knob, tick=s.clock)
    x = s.expr(3, "Across", "-.32+.48*leg", leg=trip)
    y = s.expr(3, "Waterline", ".25-.112*leg+.012*sea*sin(3*tick)",
               leg=trip, sea=sea, tick=s.clock)
    scale = s.expr(3, "Perspective", "1-.44*leg", leg=trip)
    pitch = s.expr(3, "Roll", "3.3*sea*cos(3*tick)", sea=sea, tick=s.clock)
    sailing = s.add(4, "Transform", "Sailing", Image=(hull, "Image"),
                    X=x, Y=y, Scale=scale, Angle=pitch)
    shot = s.blend(6, "Home Light", view, sailing, visible)
    s.add(7, "Render", "Picture", Image=(shot, "Image"), Glow=0)
    return s.doc


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("output", type=Path, help="A new .flux file or .png for the original still")
    parser.add_argument("--image", type=Path, help="Use a clean 16:9 PNG background")
    args = parser.parse_args()
    try:
        if args.output.suffix == ".png" and not args.image:
            data = harbor()
        elif args.output.suffix == ".flux":
            if args.image:
                if args.image.stat().st_size > 32 * 1024**2:
                    parser.error("Choose a PNG up to 32 MiB")
                plate = args.image.read_bytes()
                if not plate.startswith(b"\x89PNG\r\n\x1a\n") or len(plate) < 33:
                    parser.error("Choose a PNG file")
                w, h = struct.unpack(">II", plate[16:24])
                if not w or w*9 != h*16:
                    parser.error("Use a 16:9 background")
            else:
                plate = harbor()
            data = json.dumps(build(plate), indent=2).encode()
        else:
            parser.error("Choose a .flux output, or .png without --image")
        with args.output.open("xb") as out:
            out.write(data)
    except OSError as error:
        parser.error(str(error))


if __name__ == "__main__":
    main()
