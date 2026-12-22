# SPDX-License-Identifier: MIT
"""Load package/src/obelisk without its __init__ (which asks importlib for an installed
version). Import this module first; then ``from obelisk.x import y`` works uninstalled."""
import os
import sys
import types

HERE = os.path.dirname(os.path.abspath(__file__))
SRC = os.path.abspath(os.path.join(HERE, "..", "..", "..", "package", "src"))
if "obelisk" not in sys.modules:
    pkg = types.ModuleType("obelisk")
    pkg.__path__ = [os.path.join(SRC, "obelisk")]
    sys.modules["obelisk"] = pkg
    sys.path.insert(0, SRC)
