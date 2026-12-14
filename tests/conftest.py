"""Load the published analysis helpers without running their main program."""
import importlib
from pathlib import Path

import pytest


@pytest.fixture
def peak_helpers(monkeypatch):
    path = Path(__file__).resolve().parents[1] / 'scripts' / 'kris_apobec_20200121' / 'scripts'
    monkeypatch.syspath_prepend(str(path))
    return importlib.import_module('calculate_editc_near_peaks')
