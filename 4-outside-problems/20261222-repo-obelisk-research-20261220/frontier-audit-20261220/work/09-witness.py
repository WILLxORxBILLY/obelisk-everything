from functools import reduce
from operator import xor
q0 = lambda x: bin((x & 7) & (x >> 3)).count("1") % 2
b = lambda x, y: q0(x) ^ q0(y) ^ q0(x ^ y)
quadrics = [
    ({x for x in range(1, 64) if not q0(x) ^ b(e, x)}, q0(e))
    for e in range(64)
]
lines = [(x,y,x ^ y) for x in range(1,64) for y in range(x+1,64)
         if y < x ^ y and b(x,y)]
assert len(lines) == 336
for mask in [18379189241478420755, 18379189241478424083, 18379189241478424851,
             18374961580614063747, 18360324868937065999, 18373835461677524239,
             7407482481299944765, 7407501097667903037]:
    s = {x for x in range(1, 64) if (mask >> x) & 1}
    spectrum = [sum((1 if x in s or not x else -1)*(-1)**b(i,x)
                    for x in range(64)) for i in range(64)]
    print(mask, len(s), sum(all(x in s for x in l) for l in lines),
          min(len(z ^ s) for z, a in quadrics if a == 0),
          min(len(z - s) for z, a in quadrics if a == 1), min(spectrum),
          reduce(xor, s, 0))
