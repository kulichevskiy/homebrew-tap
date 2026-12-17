import subprocess
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

import update


class FormulaTests(unittest.TestCase):
    def test_invalid_or_older_tag(self):
        for tag in ("v0.0.0", "v2.0.0-rc", "v1.0.0/other", "1.2.3"):
            with self.assertRaises(ValueError):
                update.update(tag)

    def test_all_targets_required_after_verification(self):
        with tempfile.TemporaryDirectory() as work:
            folder = Path(work)
            manifest = folder / "SHA256SUMS"
            lines = ["b" * 64 + "  ferry-v1.2.3-" + target + ".zip"
                     for target in ("linux-amd64", "linux-arm64", "darwin-amd64", "darwin-arm64")]
            manifest.write_text("\n".join(lines))
            with self.assertRaises(subprocess.CalledProcessError):
                update.render("v1.2.3", folder)
            with patch("update.subprocess.run"):
                self.assertEqual(update.render("v1.2.3", folder).count("sha256 "), 4)
                for bad in (lines[1:], lines + lines[:1]):
                    manifest.write_text("\n".join(bad))
                    with self.assertRaises(ValueError):
                        update.render("v1.2.3", folder)
