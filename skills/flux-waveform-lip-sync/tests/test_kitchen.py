"""Run with python3 tests/test_kitchen.py from the skill folder."""
import base64
import json
from pathlib import Path
import struct
import subprocess
import sys
import tempfile
import unittest
import wave


BUILDER = Path(__file__).resolve().parents[1] / "examples" / "kitchen.py"


class KitchenWavTests(unittest.TestCase):
    def setUp(self):
        folder = tempfile.TemporaryDirectory()
        self.addCleanup(folder.cleanup)
        self.folder = Path(folder.name)
        self.output = self.folder / "scene.flux"

    def write_take(self, name, samples):
        path = self.folder / name
        with wave.open(str(path), "wb") as take:
            take.setparams((1, 2, 48000, 0, "NONE", "NONE"))
            take.writeframes(samples)
        return path

    def build(self, *args):
        return subprocess.run([sys.executable, BUILDER, self.output, *args],
                              text=True, capture_output=True)

    def test_too_short_creates_no_scene(self):
        for frames in (0, 1):
            with self.subTest(frames=frames):
                take = self.write_take("short.wav", b"\x01\x00" * frames)
                result = self.build("--lamp", take)
                self.assertNotEqual(result.returncode, 0)
                self.assertIn("at least 2", result.stderr)
                self.assertFalse(self.output.exists())

    def test_minimum_take_and_silent_partner(self):
        lamp = self.write_take("lamp.wav", struct.pack("<hh", 16384, -8192))
        kettle = self.write_take("kettle.wav", bytes(2 * 48000))
        result = self.build("--lamp", lamp, "--kettle", kettle)
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertIn("kettle.wav is silent", result.stderr)
        scene = json.loads(self.output.read_text(encoding="utf-8"))
        assets = {p["title"]: base64.b64decode(p["asset"]) for p in scene["patches"]
                  if p["kind"] == "Sample Player"}
        self.assertEqual(assets["Lamp take"], b"FluxPCM1" + struct.pack("<ff", .5, -.25) * 2)
        self.assertEqual(assets["Kettle take"], b"FluxPCM1" + bytes(48000 * 2 * 4))

    def test_truncated_silence_is_invalid(self):
        take = self.write_take("truncated.wav", bytes(8))
        take.write_bytes(take.read_bytes()[:-2])
        result = self.build("--kettle", take)
        self.assertNotEqual(result.returncode, 0)
        self.assertIn("Truncated", result.stderr)
        self.assertFalse(self.output.exists())


if __name__ == "__main__":
    unittest.main()
