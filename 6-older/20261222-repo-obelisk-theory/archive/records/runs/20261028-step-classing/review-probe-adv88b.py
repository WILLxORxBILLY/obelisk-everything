# tracker #88 review probe (starscream) part 2: wording when both bits fail; thresholds; W under completeness.
import sys, datetime, importlib.util
spec = importlib.util.spec_from_file_location('sc', sys.argv[1]); sc = importlib.util.module_from_spec(spec); spec.loader.exec_module(sc)
mk = lambda h, d: sc.StepClass('x', 'defender', (id(object()), h, d), h, d, None, None, True, None)
cls = [mk(-1, 0)] * 0
cls = [sc.StepClass('x', 'defender', (i,), h, d, None, None, True, None) for i, (h, d) in enumerate(
    [(-1, 0)] * 4 + [(0, -1)] * 3 + [(1, 1)] + [(0, 0)] * 2)]
v = sc.verdict(cls); b = sc.bits(cls)
print('both bits fail case:', v.name, v.counts(), b)
print(sc.wording(v.name, b, 'R1 synthetic'))
print('binom_sf(13,61,.1)=%.5f binom_sf(12,61,.1)=%.5f' % (sc.binom_sf(13, 61, .1), sc.binom_sf(12, 61, .1)))
print('WITH minima:', [(m, min(c for c in range(m + 1) if c / m >= .75 and sc.binom_sf(c, m, .5) <= .05)) for m in (8, 10, 20, 30, 61)])
