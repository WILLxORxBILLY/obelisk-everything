"""Audit the frozen calibration rectangles using only the standard library."""
from decimal import Decimal
import json
from pathlib import Path

REG = json.loads(Path(__file__).with_name("registration.json").read_text(), parse_float=Decimal)
width = REG["fit_half_width"]
tolerance = Decimal("1e-15")

for area, anchors in REG["anchors"].items():
    bands = REG["midpoint_bands"][area]
    for j in range(2):
        a, b, c = [anchors[str(angle)][j] for angle in (40,45,50)]
        assert a > b > c, (area,j)
        for angle, center in (("42.5",(a+b)/2),("47.5",(b+c)/2)):
            lo,hi = bands[angle][j]
            assert abs(lo-(center-width))<=tolerance
            assert abs(hi-(center+width))<=tolerance
        assert bands["47.5"][j][1] < bands["42.5"][j][0]
        for fixed in (a,b,c,(a+b+c)/3):
            assert all(fixed+width < rectangle[j][0] or fixed-width > rectangle[j][1]
                       for rectangle in bands.values())

print("Frozen midpoint rectangles reproduce and exclude the constant and fixed-angle bands.")
