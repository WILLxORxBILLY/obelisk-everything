import sys, importlib.util
import numpy as np
s = importlib.util.spec_from_file_location('p2', sys.argv[1]); p2 = importlib.util.module_from_spec(s); s.loader.exec_module(p2)
c = p2.Cone(12, 0.7, 6.0); y0 = c.lit(); n = 12
for name, cells in (('low end 6', list(range(6))), ('low end 8', list(range(8))), ('high end 2', [10, 11]), ('high end 3', [9, 10, 11])):
    att = np.zeros(n); att[cells] = 1e4
    y = c.go(c.go(y0, att, 3000.0), np.zeros(n), 8000.0)
    print(f'{name}: hold 3000 release 8000: max|y-y0| {np.abs(y-y0).max():.2e}, min share {y[c.np_:].min():.4f}')
