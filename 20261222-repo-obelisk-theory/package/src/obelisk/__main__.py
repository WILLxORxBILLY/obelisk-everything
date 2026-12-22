# SPDX-License-Identifier: MIT
"""ERA: current. Implements what the approved text states today: the command that runs the State Law,
theory/CURRENT-POSITION.md section 4, the State Law (lines 166 to 189, as of main 5b0c7141), through
obelisk.cli. Agent-written 2026-11-14 (tracker #231); it adopts and retires nothing. Citations below to
theory/THEORY.md are to it as it stood when the module was written; the approved text is
theory/CURRENT-POSITION.md. The current model is stated in theory/CURRENT-POSITION.md (theory/current.md opens
with it in plain words); this module's group and evidence are in package/ERAS.json.
"""
from .cli import main

raise SystemExit(main())
