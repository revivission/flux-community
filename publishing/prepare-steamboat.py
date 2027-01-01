"""Recreate the reviewed release from a Community demo and the silent cast. Offline only."""
import argparse
import base64
from hashlib import sha256
import json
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


def originals(cast):
    film = json.loads(read(ROOT, "demos/steamboat/steamboat.flux"))
    scene = {p["title"]: p for p in film["patches"]}
    art = {p["title"]: p for p in scene["Willie at the Wheel"]["scene"]["patches"]}
    parts = {name: read(RECIPE, name) for name in ("README.md", "index.html")}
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


def prepare(cast, output):
    parts = originals(cast)
    bundle = json.loads(read(CATALOG, "collections/steamboat.json"))["bundle"]
    items = json.loads(read(CATALOG, "assets/steamboat.json"))["items"]
    files = [f for item in items for f in item["files"]]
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
        if "/" in name or "\\" in name or not name.startswith("steamboat-v1-"):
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
