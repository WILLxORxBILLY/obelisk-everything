# SPDX-License-Identifier: MIT
"""ERA: current. Implements what the approved text states today: the State Law over one window,
theory/CURRENT-POSITION.md section 4, the State Law (lines 166 to 189, as of main 5b0c7141). Agent-written
2026-11-14 (tracker #231); it adopts and retires nothing. Citations below to theory/THEORY.md are to it as it
stood when the module was written; the approved text is theory/CURRENT-POSITION.md. The current model is
stated in theory/CURRENT-POSITION.md (theory/current.md opens with it in plain words); this module's group and
evidence are in package/ERAS.json.

Explicit-window calculations on supplied Obelisk observations.

The package validates one invocation and one window, then applies the State
Law in theory/THEORY.md. It does not measure a domain or select an axiom,
drawing rule, normalization, or coordinate reader.
"""
from importlib.metadata import version

from obelisk.window import InputError, assess

__all__ = ["InputError", "assess", "__version__"]
__version__ = version("obelisk")
