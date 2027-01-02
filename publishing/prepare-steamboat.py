"""Recreate the reviewed release from a Community demo and the silent cast. Offline only."""
import argparse
import base64
from hashlib import sha256
from html import escape
import json
import plistlib
from pathlib import Path
import struct
from tempfile import TemporaryDirectory
from zipfile import ZipFile, ZipInfo, ZIP_DEFLATED

ROOT = Path(__file__).resolve().parents[1]
CATALOG = ROOT / "catalog"
RECIPE = CATALOG / "recipes/steamboat"
ART = {
    "riverbank": "Far bank", "deck": "Planks", "wheel-support": "Pedestal and ring",
    "canopy": "Bell and canopy", "moorings": "Rope and bollards", "print-grain": "Silver",
}
SOUNDS = {
    "wheel-easy": "Easy steering", "wheel-tight": "Tight axle", "wheel-back": "Swing back",
    "wheel-stop": "Last turn", "cap-pop": "Off comes the cap", "valve-sputter": "First pull",
    "steam-intake": "Draw breath", "whistle-blast": "Full pressure", "whistle-peep": "A little more",
    "bones-scatter": "Seven pieces and the post", "bones-rejoin": "Feet to teeth",
}


def read(folder, name):
    for part in name.split("/"):
        if part in ("", ".", "..") or "\\" in part or folder.is_symlink():
            raise ValueError(name)
        folder = folder / part
    if folder.is_symlink() or not folder.is_file():
        raise ValueError(f"Expected a regular source file at {folder}")
    return folder.read_bytes()


def wav(data):
    # The approved FFmpeg export stores identical left/right samples once.
    count, remainder = divmod(len(data) - 8, 8)
    pcm = data[8:8+4*count]
    if data[:8] != b"FluxPCM1" or remainder or count <= 0 or pcm != data[8+4*count:]:
        raise ValueError("Expected dual mono FluxPCM1")
    return (b"RIFF" + struct.pack("<I", 84+len(pcm)) + b"WAVEfmt " +
            struct.pack("<IHHIIHHH", 18, 3, 1, 48000, 192000, 4, 32, 0) +
            b"fact" + struct.pack("<II", 4, count) +
            b"LIST\x1a\0\0\0INFOISFT\x0e\0\0\0Lavf62.12.100\0data" +
            struct.pack("<I", len(pcm)) + pcm)


def offline_guides(items):
    """Use the site instructions in both offline guides, with archive-relative filenames."""
    paths = {f["name"]: f["member"].removeprefix("steamboat/") for item in items for f in item["files"]}

    def local(text):
        for name, path in paths.items():
            text = text.replace(name, path)
        return text

    labels = {"stage": "Manual Stage · Flux Editor", "rehearsal": "Editable rehearsal · Flux Editor",
              "player": "Player loop · Flux Player", "original": "Flux Editor"}
    html = ['<section id="guides"><h2>Use in Flux</h2>']
    md = ["## Use in Flux", ""]
    for item in items:
        title = item["name"]
        html.append(f'<article id="guide-{escape(item["id"])}"><h3>{escape(title)}</h3>')
        md.extend(["### " + title, ""])
        for file in item["files"]:
            label = labels[file["role"]]
            path = paths[file["name"]]
            html.append(f'<h4>{label}</h4><a href="{escape(path)}">{escape(path)}</a><ol>')
            md.extend([f'#### {label}', "", f'[{path}]({path})', ""])
            for n, (heading, text) in enumerate(file.get("guide", item["steps"]), 1):
                line = local(text)
                html.append(f'<li><strong>{escape(heading)}</strong> · {escape(line)}</li>')
                md.append(f'{n}. **{heading}** · {line}')
            html.append("</ol>")
            md.append("")
            if "guide" not in file:
                html.append(f'<p>{escape(local(item["hint"]))}</p>')
                md.extend([local(item["hint"]), ""])
        html.append('<a href="#top">Back to collection ↑</a></article>')
    html.append("</section>")
    template = read(RECIPE, "index.html").decode()
    if template.count("<!-- GUIDES -->") != 1:
        raise ValueError("Missing offline guide location")
    return {"index.html": template.replace("<!-- GUIDES -->", "\n".join(html)).encode(),
            "README.md": read(RECIPE, "README.md") + b"\n" + "\n".join(md).encode()}


def originals(cast):
    film = json.loads(read(ROOT, "demos/steamboat/steamboat.flux"))
    scene = {p["title"]: p for p in film["patches"]}
    art = {p["title"]: p for p in scene["Willie at the Wheel"]["scene"]["patches"]}
    parts = offline_guides(json.loads(read(CATALOG, "assets/steamboat.json"))["items"])
    for role in ("bones", "bones-apart", "little-whistle", "willie"):
        for name in (role+".flux", role+"-practice.flux", role+"-practice.fluxpack", "preview.jpg"):
            parts[f"cast/{role}/{name}"] = read(cast, f"{role}/{name}")
    for name, title in ART.items():
        parts["glass/"+name+".png"] = base64.b64decode(art[title]["asset"], validate=True)
    for name, title in SOUNDS.items():
        parts["effects/"+name+".wav"] = wav(base64.b64decode(scene[title]["asset"], validate=True))
    graph = json.loads(read(RECIPE, "glass-deck.json"))
    for p in graph["patches"]:
        if p["kind"] == "Stage":
            p["scene"] = json.loads(parts[p["scene"]])
        elif p["kind"] == "Image Loader":
            p["asset"] = base64.b64encode(parts[p["asset"]]).decode()
    parts["glass/glass-deck.flux"] = json.dumps(graph, ensure_ascii=False, separators=(",", ":")).encode()
    parts["sha256.txt"] = "".join(f"{sha256(parts[k]).hexdigest()}  {k}\n" for k in sorted(parts)).encode()
    return parts


def check_embeds(parts, source):
    """Verify the declared edges, including the two original library downloads."""
    records = [(f"{r['id']}@{r['version']}/{f['role']}", f)
               for r in source["items"] for f in r["files"]]
    hashes = {f["sha256"]: pin for pin, f in records}
    # The Bones and Little Whistle rehearsal decks include painted ground shadows.
    for digest in ("f4cf2f2b0da698162d8167073831fb3923b91433a5c5028d47997467a45fb60b",
                   "01319ba4a5dfa37f9c61e80dfdcecfeca1ea5e4bd1b6a1fac00757fbf02146ca"):
        hashes[digest] = "steamboat-deck@1/original"

    def payload(patch):
        data = patch["asset"]
        return data if isinstance(data, bytes) else base64.b64decode(data, validate=True)

    def signature(graph):
        # Player packs round colors and store bytes directly. Identify a Stage
        # by its interface and ordered painted layers in either encoding.
        return (tuple((p["direction"], p["label"]) for p in graph["ports"]),
                tuple(sha256(payload(p)).digest() for p in graph["patches"] if p["kind"] == "Image Loader"))

    stages = {signature(json.loads(parts[f["member"].split("/", 1)[1]])): pin
              for pin, f in records if f["role"] == "stage"}

    def walk(graph):
        for p in graph["patches"]:
            if p["kind"] == "Stage":
                stage = stages.get(signature(p["scene"]))
                if stage:
                    yield stage
                else:
                    yield from walk(p["scene"])
            elif p["kind"] == "Image Loader":
                pin = hashes.get(sha256(payload(p)).hexdigest())
                if pin:
                    yield pin
            elif p["kind"] == "Sample Player" and p["title"] in SOUNDS.values():
                yield hashes[sha256(wav(payload(p))).hexdigest()]

    def verify(name, data, record):
        if sha256(data).hexdigest() != record["sha256"]:
            raise ValueError("Changed source " + name)
        graph = plistlib.loads(data)["graph"] if name.endswith(".fluxpack") else json.loads(data)
        actual = set(walk(graph))
        expected = set(record["embeds"])
        if actual != expected or len(expected) != len(record["embeds"]):
            raise ValueError(f"Check embedded assets in {name}: {sorted(actual ^ expected)}")

    for _, f in records:
        if f["format"] in ("FLUX", "FLUXPACK"):
            name = f["member"].split("/", 1)[1]
            verify(name, parts[name], f)
    demos = {d["path"]: d for d in source["demos"]}
    for ext in ("flux", "fluxpack"):
        name = "steamboat/steamboat." + ext
        verify(name, read(ROOT, "demos/"+name), demos["projects/"+name])


def prepare(cast, output):
    parts = originals(cast)
    collection = json.loads(read(CATALOG, "collections/steamboat.json"))
    bundle = collection["bundle"]
    edition = collection["edition"]
    if not edition.isdecimal() or bundle["name"] != f"steamboat-v{edition}-collection.zip":
        raise ValueError("Expected collection filename to match its edition")
    source = json.loads(read(CATALOG, "assets/steamboat.json"))
    check_embeds(parts, source)
    files = []
    for item in source["items"]:
        for f in item["files"]:
            if not f["name"].startswith(f"steamboat-v{item['version']}-"):
                raise ValueError("Expected individual filename to match its asset version")
            files.append(f)
    members = {"steamboat/"+k: sha256(v).hexdigest() for k, v in parts.items()}
    if members != bundle["members"]:
        raise ValueError("Check source revisions for " + str(
            sorted(k for k in set(members) | set(bundle["members"]) if members.get(k) != bundle["members"].get(k))))
    with TemporaryDirectory() as temp:
        archive = Path(temp) / "kit.zip"
        with ZipFile(archive, "x") as z:
            for name in sorted(parts, key=lambda k: (k == "sha256.txt", k)):
                info = ZipInfo("steamboat/"+name, (2027, 1, 1, 0, 0, 0))
                info.create_system = 3
                info.external_attr = 0o100644 << 16
                z.writestr(info, parts[name], compress_type=ZIP_DEFLATED, compresslevel=4)
        with ZipFile(archive) as z:
            if {k: sha256(z.read(k)).hexdigest() for k in z.namelist()} != members:
                raise ValueError("Archive readback failed")
        payloads = {f["name"]: parts[f["member"].removeprefix("steamboat/")] for f in files}
        payloads[bundle["name"]] = archive.read_bytes()
    receipt = []
    for f in files + [bundle]:
        name = f["name"]
        data = payloads[name]
        if "/" in name or "\\" in name:
            raise ValueError(name)
        if len(data) != f["bytes"] or sha256(data).hexdigest() != f["sha256"]:
            raise ValueError(f"Release mismatch for {name}. Check sources and zlib before continuing.")
        receipt.append(f"{f['sha256']}  {name}\n")
    if len(receipt) != len({key.lower() for key in payloads}):
        raise ValueError("Repeated release filename")
    output.mkdir()
    for name, data in payloads.items():
        (output / name).write_bytes(data)
    (output / "SHA256SUMS").write_text("".join(sorted(receipt)))
    print(f"Verified {len(members)} archive members and {len(payloads)} release files in {output}")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--cast", type=Path, required=True, help="Reviewed character-stages/cast directory")
    parser.add_argument("--output", type=Path, required=True, help="New directory outside the checkout")
    args = parser.parse_args()
    if args.output.resolve() == ROOT or ROOT in args.output.resolve().parents:
        parser.error("Keep release payloads outside Git")
    prepare(args.cast, args.output)
