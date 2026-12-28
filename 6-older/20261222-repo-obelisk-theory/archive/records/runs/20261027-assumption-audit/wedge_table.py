# SPDX-License-Identifier: MIT
"""Assumption audit (tracker #52): the azimuth within which an equal neighbour interacts with a cell
under the declared law (package regions.components: wedges of half-width arccos(1/R), R = r/(1-h)),
on the reader's height grid h = s/10 and departure in steps of 0.1 or 0.25 cone units (two
conversions, neither declared by anyone). Arithmetic only."""
import math
print("interaction angle 2*arccos(1/R) in degrees with an equal cell (the scope's 'not lone' rule uses ~30)")
for step in (0.1, 0.25):
    print("departure step %.2f:  rows h = 0.0..0.9, columns departure levels 1..4" % step)
    for s in range(10):
        h = s / 10
        t = 1 - h
        row = []
        for lvl in (1, 2, 3, 4):
            d = lvl * step
            R = (t + d) / t
            row.append("%6.1f" % (2 * math.degrees(math.acos(1 / R))))
        print("  h %.1f %s" % (h, " ".join(row)))
