# SPDX-License-Identifier: MIT
"""Synthetic worlds for instrument qualification and hypothesis tests.

W1 (planted): known truth by construction; ``planted.generate_cells`` is the
cell world of theory/changes/TC-020 (pure Python), ``planted.generate`` the
pre-TC-020 fixed-ray world. W2 (sorting): self-sorting arrays, elements
placed as labelled cells by a declared mapping. Readings (``reading``) and
W2 need the optional extra ``worlds`` (numpy, scipy). Nothing here is a
theory claim; each world declares its own application mapping.
"""
