"""Every top-level directory must be classified.

`operating_state.py` decides which paths it will open by checking the first
component against AREAS. A directory that exists in the tree but appears in
none of AREAS, STRUCTURAL or BLOCKED is therefore invisible: the tool cannot
address it, yet nothing complains.

That happened when `origin/` was added — 515 files, including the founding
conjecture and 74 Lean sources, sat outside the workspace the tool believes
exists, while `check` and `render` still exited 0.

This test makes the next omission fail loudly instead of silently passing.
"""

import os
import re

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
STATE = os.path.join(ROOT, "tools", "operating_state.py")

# Version control and tooling state, not workspace content.
IGNORED = {".git", ".claude", ".github", ".pytest_cache", "__pycache__"}


def _declared(name):
    """Parse a module-level set literal of strings out of operating_state.py."""
    source = open(STATE, encoding="utf-8").read()
    match = re.search(
        r"^" + name + r"\s*=\s*\{([^}]*)\}", source, re.S | re.M)
    assert match, "could not find %s in tools/operating_state.py" % name
    return set(re.findall(r"['\"]([^'\"]+)['\"]", match.group(1)))


def _top_level_directories():
    return sorted(
        entry for entry in os.listdir(ROOT)
        if os.path.isdir(os.path.join(ROOT, entry))
        and entry not in IGNORED
        and not entry.startswith(".")
    )


def test_every_top_level_directory_is_classified():
    """A directory in the tree must be a workspace area, structural, or blocked."""
    classified = _declared("AREAS") | _declared("STRUCTURAL") | _declared("BLOCKED")
    unclassified = [d for d in _top_level_directories() if d not in classified]
    assert not unclassified, (
        "top-level directories exist but are classified nowhere, so they are "
        "invisible to operating_state verification: " + ", ".join(unclassified)
    )


def test_origin_is_a_workspace_area():
    """The September origin is evidence the tool must be able to open."""
    areas = _declared("AREAS")
    assert os.path.isdir(os.path.join(ROOT, "origin")), "origin/ should exist"
    assert "origin" in areas, (
        "origin/ holds the founding conjecture and the September proof bundle; "
        "if it is not in AREAS, path_parts refuses every file in it"
    )


def test_workspace_areas_exist_on_disk():
    """Every declared area should be a real directory, unless explicitly blocked."""
    blocked = _declared("BLOCKED")
    absent = [
        area for area in _declared("AREAS")
        if area not in blocked and not os.path.isdir(os.path.join(ROOT, area))
    ]
    assert not absent, "AREAS names directories that do not exist: " + ", ".join(absent)
