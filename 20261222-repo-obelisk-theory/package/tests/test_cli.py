# SPDX-License-Identifier: MIT
"""Command-line window calculation from explicit JSON inputs."""
import contextlib
import io
import json
import tempfile
import unittest
from pathlib import Path

from obelisk.cli import main

FIXTURE = Path(__file__).resolve().parents[1] / "src" / "obelisk" / "examples" / "synthetic-window.json"


class WindowCommandTests(unittest.TestCase):
    def test_no_arguments_still_show_help(self):
        output = io.StringIO()
        with contextlib.redirect_stdout(output):
            status = main([])
        self.assertEqual(status, 0)
        self.assertIn("window", output.getvalue())

    def test_help_states_that_the_command_does_not_measure_text(self):
        for argv in (["--help"], ["window", "--help"]):
            output = io.StringIO()
            with contextlib.redirect_stdout(output), self.assertRaises(SystemExit) as caught:
                main(argv)
            self.assertEqual(caught.exception.code, 0)
            text = " ".join(output.getvalue().split())
            self.assertIn("only from the values you supply", text, argv)
            self.assertIn("does not read or measure text", text, argv)

    def test_prose_input_is_rejected_without_a_result_file(self):
        data = json.loads(FIXTURE.read_text(encoding="utf-8"))
        data["text"] = "A paragraph of prose is not an observation."
        with tempfile.TemporaryDirectory() as directory:
            source = Path(directory) / "window.json"
            source.write_text(json.dumps(data), encoding="utf-8")
            destination = Path(directory) / "result.json"
            errors = io.StringIO()
            with contextlib.redirect_stderr(errors):
                status = main(["window", "--input", str(source), "--output", str(destination)])
            self.assertEqual(status, 1)
            self.assertFalse(destination.exists())
        self.assertIn("Unknown field 'text'", errors.getvalue())

    def test_fixture_file_writes_a_reading(self):
        with tempfile.TemporaryDirectory() as directory:
            destination = Path(directory) / "result.json"
            output = io.StringIO()
            with contextlib.redirect_stdout(output):
                status = main(["window", "--input", str(FIXTURE), "--output", str(destination)])
            self.assertEqual(status, 0, output.getvalue())
            result = json.loads(destination.read_text(encoding="utf-8"))
        self.assertEqual(result["status"], "reading")
        self.assertTrue(result["synthetic"])
        self.assertIsInstance(result["v"], float)
        self.assertGreater(result["v"], 0)

    def test_contradictory_input_writes_no_verdict(self):
        observation = json.loads(FIXTURE.read_text(encoding="utf-8"))
        observation["l2"] = 0
        with tempfile.TemporaryDirectory() as directory:
            source = Path(directory) / "input.json"
            destination = Path(directory) / "result.json"
            source.write_text(json.dumps(observation), encoding="utf-8")
            status = main(["window", "--input", str(source), "--output", str(destination)])
            result = json.loads(destination.read_text(encoding="utf-8"))
        self.assertEqual(status, 0)
        self.assertEqual(result["status"], "contradictory")
        self.assertIsNone(result["verdict"])
        self.assertIsNone(result["v"])

    def test_invalid_input_exits_without_a_result_file(self):
        observation = json.loads(FIXTURE.read_text(encoding="utf-8"))
        observation["l2"] = 2
        with tempfile.TemporaryDirectory() as directory:
            source = Path(directory) / "input.json"
            destination = Path(directory) / "result.json"
            source.write_text(json.dumps(observation), encoding="utf-8")
            error = io.StringIO()
            with contextlib.redirect_stderr(error):
                status = main(["window", "--input", str(source), "--output", str(destination)])
            self.assertEqual(status, 1)
            self.assertFalse(destination.exists())
            payload = json.loads(error.getvalue())
        self.assertEqual(payload["status"], "invalid")
        self.assertGreater(len(payload["errors"]), 0)

    def test_unknown_command_is_still_rejected(self):
        error = io.StringIO()
        with contextlib.redirect_stderr(error):
            with self.assertRaises(SystemExit) as caught:
                main(["fed"])
        self.assertEqual(caught.exception.code, 2)


if __name__ == "__main__":
    unittest.main()
