"""Display coordinates in mm. Z up in the CAD frame."""
from math import sqrt
points={96:(0,-60,0),67:(-30*sqrt(3),30,0),99:(30*sqrt(3),30,0),36:(0,0,68),100:(0,0,-68)}
def radius(k):
    return 3.9 if k in (3,35,4,68) else 2.25
