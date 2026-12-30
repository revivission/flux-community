"""Exercise the PR check on small graphs without requiring Flux or media."""

import json
import os
import plistlib
import subprocess
import sys
import tempfile
import unittest
import zipfile
from pathlib import Path


CHECK = Path(__file__).with_name("check_audio_cues.py").resolve()


def link(source, output, target, name):
    return {"source": {"id": source, "name": output}, "target": {"id": target, "name": name}}


def scene(*cues, clock="tick"):
    patches = [{"id": "clock", "kind": "Time"}]
    links = []
    for i, (title, formula) in enumerate(cues):
        expr, gate, player = f"expr{i}", f"gate{i}", f"player{i}"
        patches.extend([
            {"id": expr, "kind": "Expression", "text": formula},
            {"id": gate, "kind": "Threshold", "numbers": {"Threshold": 0.5}},
            {"id": player, "kind": "Sample Player", "title": title, "numbers": {"Player": 0}},
        ])
        links.extend([
            link("clock", "Seconds", expr, clock),
            link(expr, "Value", gate, "Value"),
            link(gate, "Pulse", player, "Trigger"),
        ])
    return {"version": 10, "patches": patches, "links": links}


class CueChecks(unittest.TestCase):
    def setUp(self):
        folder = tempfile.TemporaryDirectory()
        self.addCleanup(folder.cleanup)
        self.root = Path(folder.name)
        self.demo = self.root / "demos" / "trial"
        self.demo.mkdir(parents=True)

    def write(self, graph, pack=False):
        if pack:
            data = {"version": 1, "name": "trial", "graph": graph, "items": {}}
            (self.demo / "trial.fluxpack").write_bytes(plistlib.dumps(data, fmt=plistlib.FMT_BINARY))
        else:
            (self.demo / "trial.flux").write_text(json.dumps(graph))

    def check(self, status, *messages):
        result = subprocess.run([sys.executable, "-I", str(CHECK)], cwd=self.root,
                                env={**os.environ, "GITHUB_ACTIONS": "true"},
                                capture_output=True, text=True, timeout=15)
        self.assertEqual(result.returncode, status, result.stdout + result.stderr)
        for message in messages:
            self.assertIn(message, result.stdout)
        return result.stdout

    def test_old_room_and_scissors_fail_even_with_a_good_pack(self):
        self.write(scene(
            ("Room", "if(abs(tick-0.10000)<.021,1,0)+if(abs(tick-12.10000)<.021,1,0)"
                     "+if(abs(tick-24.10000)<.021,1,0)"),
            ("Scissors", "if(abs(tick-12.20000)<.021,1,0)"),
        ))
        self.write(scene(("Room", "tick >= 0.1"), ("Scissors", "tick > 12.179")), pack=True)
        self.check(1, "trial.flux", "Room", "Scissors", "short high")

    def test_stale_pack_can_fire_during_paused_rewind(self):
        self.write(scene(("Stage sounds", "tick > 0")))
        self.write(scene(("Stage sounds", "min(1,max(0,tick*30-(-1)))")), pack=True)
        self.check(1, "trial.fluxpack", "Stage sounds", "time zero")

    def test_repaired_cues_in_both_formats(self):
        graph = scene(
            ("Room", "(tick > .079 && tick < 6) || (tick > 12.079 && tick < 18) || tick > 24.079"),
            ("Scissors", "tick > 12.179"),
            ("Stage sounds", "tick > 0, min(tick,0.1)/23"),
            ("Dialogue", "min(1,max(0,tick*30-42))"),
        )
        graph["links"].append(link("expr2", "Y", "player2", "Start"))
        self.write(graph)
        self.write(graph, pack=True)
        self.check(0, "8 trigger paths, 12 starts, 0 warnings")

    def test_short_rearm_inside_a_show_and_stage(self):
        inner = scene(("Bell", "(beat >= 1 && beat < 2) ||\nbeat >= 2.04"), clock="beat")
        stage = {"id": "stage", "kind": "Stage", "scene": inner}
        show = {"cues": [{"graph": {"patches": [stage], "links": []}}]}
        (self.demo / "trial.fluxshow").write_text(json.dumps(show))
        self.check(1, "trial.fluxshow", "Bell", "short low")

    def test_single_frame_equality_through_event_throttle(self):
        for fn in ("floor", "round", "ceil"):
            with self.subTest(fn=fn):
                graph = scene(("Beat", f"{fn}(tick * 30) == 9001"))
                graph["patches"].append({"id": "limit", "kind": "Event Throttle"})
                graph["links"][-1:] = [link("gate0", "Pulse", "limit", "Trigger"),
                                       link("limit", "Pulse", "player0", "Trigger")]
                self.write(graph)
                self.check(1, "Beat", "short high", "33.33 ms")

    def test_actions_annotation_uses_the_connected_output_and_escapes_titles(self):
        graph = scene(("Bed\n::notice::extra", "tick > 0, tick >= 0"))
        graph["links"][1] = link("expr0", "Y", "gate0", "Value")
        self.write(graph)
        self.check(1, "::error file=demos/trial/trial.flux::Bed%0A::notice::extra", "time zero")

    def test_chained_expression_uses_saved_threshold_and_cue_settings(self):
        graph = scene(("Note", "clamp(1 - abs(elapsed - cue), 0, 1)"))
        graph["patches"][1]["numbers"] = {"cue": 9}
        graph["patches"][2]["numbers"] = {"Threshold": 0.98}
        graph["patches"].append({"id": "ramp", "kind": "Expression", "text": "tick * 2"})
        graph["links"][0] = link("clock", "Seconds", "ramp", "tick")
        graph["links"].append(link("ramp", "Value", "expr0", "elapsed"))
        self.write(graph)
        self.check(1, "Note", "short high", "20.00 ms")

    def test_implicit_time_and_frame_gap_boundary(self):
        for formula, status in [("time == 4.12345", 1),
                                ("time >= 4 && time < 4.076", 1),
                                ("time >= 4 && time < 4.077", 0)]:
            with self.subTest(formula=formula):
                graph = scene(("Accent", formula))
                graph["links"].pop(0)  # Expression has its own time variable.
                self.write(graph)
                self.assertNotIn("manual review", self.check(status))

    def test_direct_seconds_threshold_must_be_positive(self):
        graph = scene(("Opening", "tick"))
        graph["patches"].pop(1)
        graph["links"][:2] = [link("clock", "Seconds", "gate0", "Value")]
        gate = graph["patches"][1]["numbers"]
        gate["Threshold"] = 0.008
        self.write(graph)
        self.assertNotIn("manual review", self.check(0))
        gate["Threshold"] = 0
        self.write(graph)
        self.check(1, "Opening", "time zero")

    def test_unrelated_expression_and_manual_trigger_are_not_scheduled_sound(self):
        graph = scene(("Live", "abs(tick - 1) < .01"))
        graph["patches"].append({"id": "press", "kind": "Button"})
        graph["links"][-1] = link("press", "Pulse", "player0", "Trigger")
        self.write(graph)
        self.check(0, "0 trigger paths", "0 warnings")

    def test_formula_is_data_even_when_it_needs_manual_review(self):
        self.write(scene(("Unusual", "__import__('pathlib').Path('executed').touch() or tick")))
        self.check(0, "Unusual", "manual review")
        self.assertFalse((self.root / "executed").exists())

    def test_dynamic_input_requires_manual_review(self):
        graph = scene(("Interactive", "tick > 0"))
        graph["patches"][0]["kind"] = "Sample & Hold"
        graph["links"][0] = link("clock", "Value", "expr0", "tick")
        self.write(graph)
        self.check(0, "::warning file=demos/trial/trial.flux::Interactive", "manual review")

    def test_zip_checks_actual_scene_independently_of_pack(self):
        self.write(scene(("Bell", "tick > 0")), pack=True)
        path = self.demo / "trial.flux.zip"
        with zipfile.ZipFile(path, "w", zipfile.ZIP_DEFLATED) as archive:
            archive.writestr("trial.flux", json.dumps(scene(("Bell", "tick >= 0"))))
        self.check(1, "trial.flux.zip", "time zero", "2 documents")
        self.assertFalse((self.demo / "trial.flux").exists())

    def test_zip_rejects_extra_files_wrong_paths_links_and_corruption(self):
        path = self.demo / "trial.flux.zip"
        link = zipfile.ZipInfo("trial.flux")
        link.external_attr = 0o120777 << 16
        for names in [["trial.flux", "extra"], ["../trial.flux"], [link]]:
            with zipfile.ZipFile(path, "w") as archive:
                for name in names:
                    archive.writestr(name, json.dumps(scene()))
            self.check(1, "Cannot check project")
        path.write_bytes(b"not an archive")
        self.check(1, "Cannot check project")

    def test_unreadable_files_fail(self):
        (self.demo / "trial.flux").write_text("{")
        (self.demo / "trial.fluxpack").write_bytes(b"not a plist")
        self.check(1, "trial.flux", "trial.fluxpack")


if __name__ == "__main__":
    unittest.main()
