# Fork geometry (06-sprint30b/Native-rate-Fork-geometry-and-pivot.md, lines 337 to 415): port separation forces height
import random as _r
_r.seed(5)
lag = all((lambda p, q: (p[0] * q[0] + p[1] * q[1])**2 + (p[0] * q[1] - p[1] * q[0])**2 == (p[0]**2 + p[1]**2) * (q[0]**2 + q[1]**2))(
          (Fr(_r.randint(-9, 9), _r.randint(1, 9)), Fr(_r.randint(-9, 9), _r.randint(1, 9))), (Fr(_r.randint(-9, 9), _r.randint(1, 9)), Fr(_r.randint(-9, 9), _r.randint(1, 9))))
          for _ in range(2000))
heights = {15: "0.0341", 30: "0.1340", 45: "0.2929", 60: "0.5000", 75: "0.7412"}
report("Fork geometry, lines 357 to 415: from 2(1-h) = p.q and 2r = |p||q|, the identity (p.q)^2 + [p,q]^2 = |p|^2|q|^2 gives 4(r^2 - (1-h)^2) = [p,q]^2 (2,000 exact rational cases), and h >= 1 - |cos theta| gives 0.0341, 0.1340, 0.2929, 0.5000, 0.7412 at 15 to 75 degrees",
       lag and all(f"{1 - abs(math.cos(math.radians(a))):.4f}" == v for a, v in heights.items()))
