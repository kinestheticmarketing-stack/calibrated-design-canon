"""CANON-INTAKE-SHARED-PHONE: tests for the optional intake pair
shared_tracking_phone_with / shared_tracking_phone_reason (schema keys plus
validate_genesis.py rule 9).

SYNTHETIC intakes only: every test edits a temp copy of the fictional
Exampleton FIXTURE (property_code EXT, siblings DCI/LGM/GCI), removed in
tearDown. No real property's file is read. Nothing on disk is modified.

Run (from canon root):
    PYTHONDONTWRITEBYTECODE=1 python3 -m unittest ops/genesis/test_shared_phone.py -v
"""

import importlib.util
import json
import os
import shutil
import sys
import tempfile
import unittest
from pathlib import Path

sys.dont_write_bytecode = True
os.environ["PYTHONDONTWRITEBYTECODE"] = "1"

GENESIS = Path(__file__).resolve().parent
FIXTURE = GENESIS / "fixtures" / "exampleton"

_spec = importlib.util.spec_from_file_location("sharedphone_validate_genesis", GENESIS / "validate_genesis.py")
VG = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(VG)

WITH = "shared_tracking_phone_with"
REASON = "shared_tracking_phone_reason"


class SharedPhoneTests(unittest.TestCase):
    def setUp(self):
        self.tmp = Path(tempfile.mkdtemp(prefix="shared_phone_genesis_"))
        self.root = self.tmp / "exampleton"
        shutil.copytree(FIXTURE, self.root)
        self.intake = self.root / "intake.json"
        self.mp = self.root / "market_pack.json"
        self.registry = self.root / "facts" / "registry.json"

    def tearDown(self):
        shutil.rmtree(self.tmp, ignore_errors=True)

    def errors_with(self, **keys):
        d = json.loads(self.intake.read_text(encoding="utf-8"))
        d.update(keys)
        self.intake.write_text(json.dumps(d, indent=2), encoding="utf-8")
        return VG.validate(self.intake, self.mp, self.registry)

    def assertOneErrorAbout(self, errors, field):
        self.assertEqual(len(errors), 1, errors)
        self.assertIn(field, errors[0])

    def test_neither_key_still_passes(self):
        self.assertEqual(self.errors_with(), [])

    def test_valid_pair_passes(self):
        self.assertEqual(self.errors_with(**{WITH: "GCI", REASON: "SYNTHETIC: shared by ruling"}), [])

    def test_with_alone_fails(self):
        errs = self.errors_with(**{WITH: "GCI"})
        self.assertOneErrorAbout(errs, "present without shared_tracking_phone_reason")

    def test_reason_alone_fails(self):
        errs = self.errors_with(**{REASON: "SYNTHETIC: shared by ruling"})
        self.assertOneErrorAbout(errs, "present without shared_tracking_phone_with")

    def test_with_not_in_siblings_fails(self):
        errs = self.errors_with(**{WITH: "ZZZ", REASON: "SYNTHETIC"})
        self.assertOneErrorAbout(errs, "is not in sibling_properties")

    def test_with_equal_to_own_code_fails(self):
        errs = self.errors_with(**{WITH: "EXT", REASON: "SYNTHETIC"})
        self.assertOneErrorAbout(errs, "names the property's own code")

    def test_empty_reason_fails(self):
        errs = self.errors_with(**{WITH: "GCI", REASON: ""})
        self.assertOneErrorAbout(errs, f"intake: $.{REASON}")

    def test_lowercase_code_fails(self):
        errs = self.errors_with(**{WITH: "gci", REASON: "SYNTHETIC"})
        self.assertOneErrorAbout(errs, f"intake: $.{WITH}")

    def test_invalid_sibling_element_does_not_cascade(self):
        errs = self.errors_with(sibling_properties=["gci"], **{WITH: "GCI", REASON: "SYNTHETIC"})
        self.assertOneErrorAbout(errs, "intake: $.sibling_properties[0]")

    def test_invalid_property_code_does_not_cascade(self):
        errs = self.errors_with(property_code="Ext", **{WITH: "EXT", REASON: "SYNTHETIC"})
        self.assertOneErrorAbout(errs, "intake: $.property_code")


if __name__ == "__main__":
    unittest.main()
