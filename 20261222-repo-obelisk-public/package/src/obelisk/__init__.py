# SPDX-License-Identifier: MIT
"""Explicit-window calculations on supplied Obelisk observations.

The package validates one invocation and one window, then applies the State
Law in theory/THEORY.md. It does not measure a domain or select an axiom,
drawing rule, normalization, or coordinate reader.
"""
from importlib.metadata import version

from obelisk.window import InputError, assess

__all__ = ["InputError", "assess", "__version__"]
__version__ = version("obelisk")
