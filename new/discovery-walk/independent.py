from roots import *
from bank import L
print(*(sum(b*B(a,b) for b in E) for a in E))
print(*sorted(int(v) for v,r in json.load(open('../discovery-37/routes.json')).items() if not r[1]))
cuts={tuple(sorted(x for x in g if B(x,y))) for g in L for y in V}
cuts.remove(())
assert len(cuts)==4050 and all(len(c)==8 for c in cuts)
for cut in sorted(cuts):print(*cut)
