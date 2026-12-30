"""Check clock-driven Sample Player starts without loading Flux or running project code."""

import ast
import json
import operator
import os
import plistlib
import re
import stat
import sys
import zipfile
import zlib
from fractions import Fraction
from functools import lru_cache
from pathlib import Path

# At 13 fps each of the original 42 ms windows fell between frames.
FRAME_GAP = Fraction(1, 13)
GUIDE = "https://revivission.github.io/flux-community/cookbook/#schedule-audio-cues"
COMPARISONS = {ast.Gt: operator.gt, ast.GtE: operator.ge, ast.Lt: operator.lt,
               ast.LtE: operator.le, ast.Eq: operator.eq, ast.NotEq: operator.ne}


class ManualReview(Exception):
    """A real input or a formula outside the supported scalar subset."""


@lru_cache(maxsize=256)
def formula(text, port):
    # Use the parser only. Never compile or execute text from a project.
    if len(text) > 1024:
        raise ManualReview("expression too long")
    text = re.sub(r"\bif\s*\(", "choose(", " ".join(text.split()))
    text = text.replace("&&", " and ").replace("||", " or ")
    text = re.sub(r"!(?!=)", "~", text)
    try:
        node = ast.parse(text, mode="eval").body
        outputs = node.elts if isinstance(node, ast.Tuple) else [node]
        return outputs[("Value", "Y", "Z", "W").index(port)]
    except (SyntaxError, IndexError, ValueError) as error:
        raise ManualReview("unsupported expression or output") from error


def constant(value):
    if type(value) not in (int, float):
        raise ValueError("Expected a number")
    return Fraction(str(value)), 0


class Probe:
    """Follow a piecewise linear signal at an instant or immediately after it.

    Each scalar is (value at this time, slope per second). Between crossings
    every supported comparison stays fixed. Jump to the next crossing rather
    than sampling a grid that could itself skip a short pulse or an equality.
    """

    def __init__(self, patches, cables, time, after):
        self.patches = patches
        self.cables = cables
        self.time = time
        self.after = after
        self.next_time = None
        self.cache = {}

    def difference(self, a, b=(0, 0)):
        value, slope = a[0] - b[0], a[1] - b[1]
        if value * slope < 0:
            crossing = self.time - value / slope
            if self.next_time is None or crossing < self.next_time:
                self.next_time = crossing
        # At an exact tie the slope decides which side wins just after it.
        return slope if self.after and value == 0 else value

    def read(self, patch, port, default=0):
        source = self.cables.get((patch["id"], port))
        if not source:
            return constant(patch.get("numbers", {}).get(port, default))
        if source in self.cache:
            return self.cache[source]
        key, output = source
        upstream = self.patches[key]
        kind = upstream["kind"]
        if kind == "Time" and output == "Seconds":
            return self.time, 1
        if kind != "Expression" or (key, "Points") in self.cables or (key, "Numbers") in self.cables:
            raise ManualReview(f"input from {kind}.{output}")
        result = self.scalar(formula(upstream.get("text", ""), output), upstream)
        # Bound rational growth across a chain of contributor-supplied formulas.
        if any(max(n.numerator.bit_length(), n.denominator.bit_length()) > 2048 for n in result):
            raise ManualReview("expression exceeds numeric limits")
        self.cache[source] = result
        return result

    def scalar(self, node, patch):
        def visit(child):
            return self.scalar(child, patch)

        if isinstance(node, ast.Constant) and type(node.value) in (int, float):
            return constant(node.value)
        if isinstance(node, ast.Name):
            if node.id == "time":
                return self.time, 1
            if node.id in ("true", "false"):
                return constant(int(node.id == "true"))
            if node.id in ("x", "y", "size", "angle", "u", "index", "count", "seed",
                           "row", "column", "pi", "tau", "π", "τ", "e"):
                raise ManualReview(f"built-in {node.id}")
            return self.read(patch, node.id)
        if isinstance(node, ast.UnaryOp):
            a = visit(node.operand)
            if isinstance(node.op, ast.USub):
                return -a[0], -a[1]
            if isinstance(node.op, ast.UAdd):
                return a
            if isinstance(node.op, ast.Invert):
                return constant(int(self.difference(a) == 0))
        if isinstance(node, ast.BinOp):
            a, b = visit(node.left), visit(node.right)
            if isinstance(node.op, ast.Add):
                return a[0] + b[0], a[1] + b[1]
            if isinstance(node.op, ast.Sub):
                return a[0] - b[0], a[1] - b[1]
            if isinstance(node.op, ast.Mult) and not (a[1] and b[1]):
                return a[0] * b[0], a[0] * b[1] + a[1] * b[0]
            if isinstance(node.op, ast.Div) and not b[1] and b[0]:
                return a[0] / b[0], a[1] / b[0]
        if isinstance(node, ast.Compare) and len(node.ops) == 1:
            # A single rounded frame can be skipped too. Check its two
            # boundaries directly, even for a cue many minutes into a scene.
            left = node.left
            if (isinstance(node.ops[0], ast.Eq) and isinstance(left, ast.Call) and
                    isinstance(left.func, ast.Name) and left.func.id in ("floor", "ceil", "round")
                    and len(left.args) == 1 and not left.keywords):
                n, slope = visit(node.comparators[0])
                if slope or n.denominator != 1:
                    raise ManualReview("variable frame comparison")
                x = visit(left.args[0])
                if left.func.id == "floor":
                    match = self.difference(x, (n, 0)) >= 0 and self.difference(x, (n + 1, 0)) < 0
                elif left.func.id == "ceil":
                    match = self.difference(x, (n - 1, 0)) > 0 and self.difference(x, (n, 0)) <= 0
                else:
                    # Flux rounds ties away from zero.
                    lo = self.difference(x, (n - Fraction(1, 2), 0))
                    hi = self.difference(x, (n + Fraction(1, 2), 0))
                    match = (lo > 0 or lo == 0 and n > 0) and (hi < 0 or hi == 0 and n < 0)
                return constant(int(match))
            compare = COMPARISONS.get(type(node.ops[0]))
            if compare:
                delta = self.difference(visit(node.left), visit(node.comparators[0]))
                return constant(int(compare(delta, 0)))
        if isinstance(node, ast.BoolOp):
            combine = all if isinstance(node.op, ast.And) else any
            return constant(int(combine(self.difference(visit(v)) != 0 for v in node.values)))
        if isinstance(node, ast.Call) and isinstance(node.func, ast.Name) and not node.keywords:
            name = node.func.id
            args = [visit(v) for v in node.args]
            if name == "abs" and len(args) == 1:
                a = args[0]
                return a if self.difference(a) >= 0 else (-a[0], -a[1])
            if name == "choose" and len(args) == 3:
                return args[1] if self.difference(args[0]) else args[2]
            if name == "saturate" and len(args) == 1:
                name, args = "clamp", [args[0], constant(0), constant(1)]
            if name == "clamp" and len(args) == 3:
                a, low, high = args
                if self.difference(low, high) > 0:
                    low, high = high, low
                if self.difference(a, low) < 0:
                    return low
                return high if self.difference(a, high) > 0 else a
            if name in ("max", "min", "step") and len(args) == 2:
                a, b = args
                if name == "step":
                    return constant(int(self.difference(b, a) >= 0))
                return a if (self.difference(a, b) > 0) == (name == "max") else b
        raise ManualReview("unsupported scalar expression")


def check_threshold(patches, cables, threshold):
    """Return the number of rising edges and the first unsafe interval."""
    time = Fraction(0)
    since = None
    high = False
    starts = 0
    for _ in range(1024):
        for after in (False, True):
            probe = Probe(patches, cables, time, after)
            value = probe.read(threshold, "Value")
            level = probe.read(threshold, "Threshold", 0.1)
            active = probe.difference(value, level) >= 0
            if active == high:
                continue
            if time == 0 and not after:
                return starts, "fires at time zero during a paused rewind. Wait for positive time (tick > 0)."
            if since is not None and time - since <= FRAME_GAP:
                width = float((time - since) * 1000)
                state = "high" if high else "low"
                fix = "Hold the cue high across frames." if high else "Leave a longer low interval to rearm."
                return starts, (f"short {state} at {float(since):.4f} s ({width:.2f} ms). "
                                f"A frame at 13 fps can miss it. {fix}")
            since, high = time, active
            starts += int(active)
        if probe.next_time is None:
            return starts, None
        time = probe.next_time
    raise ManualReview("too many expression crossings")


def graphs(path):
    if path.suffix.lower() == ".fluxpack":
        with path.open("rb") as stream:
            yield plistlib.load(stream)["graph"]
    elif path.name.lower().endswith(".flux.zip"):
        # Read the one scene in memory. Never unpack contributor files on disk.
        with zipfile.ZipFile(path) as archive:
            if archive.namelist() != [path.stem]:
                raise ValueError(f"Expected only {path.stem}")
            member = archive.infolist()[0]
            if (member.orig_filename != path.stem or
                    stat.S_IFMT(member.external_attr >> 16) not in (0, stat.S_IFREG) or
                    member.compress_type not in (zipfile.ZIP_STORED, zipfile.ZIP_DEFLATED) or
                    member.flag_bits & 1 or member.file_size > 256 * 1024 * 1024):
                raise ValueError("Expected one regular, unencrypted Flux scene up to 256 MiB")
            yield json.loads(archive.read(member))
    elif path.suffix.lower() == ".fluxshow":
        for cue in json.loads(path.read_bytes())["cues"]:
            yield cue["graph"]
    else:
        yield json.loads(path.read_bytes())


def trigger_threshold(patches, cables, player):
    # These event patches can pass an initial pulse straight through.
    source = cables.get((player["id"], "Trigger"))
    visited = set()
    while source:
        if source in visited:
            raise ValueError("Cycle in trigger path")
        visited.add(source)
        patch = patches[source[0]]
        event = patch["kind"], source[1]
        if event == ("Threshold", "Pulse"):
            return patch
        if event not in (("Event Throttle", "Pulse"), ("Voice Trigger", "Press")):
            return None
        source = cables.get((patch["id"], "Trigger"))


def inspect(graph):
    patches = {p["id"]: p for p in graph["patches"]}
    cables = {(link["target"]["id"], link["target"]["name"]):
              (link["source"]["id"], link["source"]["name"]) for link in graph["links"]}
    for player in patches.values():
        if player.get("scene") is not None:
            yield from inspect(player["scene"])
        if player["kind"] != "Sample Player":
            continue
        threshold = trigger_threshold(patches, cables, player)
        if threshold is None:
            continue
        name = player.get("title") or player["id"]
        try:
            starts, problem = check_threshold(patches, cables, threshold)
            yield name, starts, problem, None
        except ManualReview as error:
            yield name, 0, None, str(error)


def report(level, path, message):
    # Keep filenames and titles from becoming extra Actions commands.
    def escape(text):
        return str(text).replace("%", "%25").replace("\r", "%0D").replace("\n", "%0A")

    if os.getenv("GITHUB_ACTIONS") == "true":
        filename = escape(path).replace(":", "%3A").replace(",", "%2C")
        print(f"::{level} file={filename}::{escape(message)}")
    else:
        print(f"{level} {path}: {message}")


def documents(root):
    if root.is_symlink():
        raise ValueError(f"Unexpected symlink: {root}")
    if root.is_dir():
        for child in sorted(root.iterdir()):
            yield from documents(child)
    elif root.name.lower().endswith((".flux", ".flux.zip", ".fluxpack", ".fluxshow")):
        if not root.is_file():
            raise ValueError(f"Expected regular file: {root}")
        yield root


def main():
    if not Path("demos").is_dir():
        report("error", "demos", "Missing demos directory. Run from the repository root.")
        return 1
    files = checked = starts = warnings = errors = 0
    for path in documents(Path("demos")):
        files += 1
        try:
            for graph in graphs(path):
                for title, count, problem, warning in inspect(graph):
                    if warning:
                        warnings += 1
                        report("warning", path, f"{title}: manual review needed ({warning}).")
                    else:
                        checked += 1
                        starts += count
                        if problem:
                            errors += 1
                            report("error", path, f"{title}: {problem} {GUIDE}")
        except (OSError, ValueError, TypeError, KeyError, IndexError, OverflowError,
                RecursionError, plistlib.InvalidFileException, zipfile.BadZipFile, zlib.error, EOFError) as error:
            errors += 1
            report("error", path, f"Cannot check project: {error}")
    print(f"Audio cue timing: {files} documents, {checked} trigger paths, {starts} starts, "
          f"{warnings} warnings, {errors} errors.")
    return int(errors > 0)


if __name__ == "__main__":
    sys.exit(main())
