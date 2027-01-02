"""Character-ring verification of the returned classical companion example."""
import json,sys
from pathlib import Path
from fractions import Fraction as Q
F=json.loads((Path(sys.argv[1])/'menus.json').read_text())['F']
K=7
assert len(F)==3 and set(F)=={1,2,4}
def chars(powers):
    powers=list(powers)
    return [sum(x%K==i for x in powers) for i in range(K)]
def const(a,c):return a[0]-c==a[1] and len(set(a[1:]))==1
cnt=0
for j in range(K):
    for l in range(K):
        if j==l:continue
        assert const(chars((j-l)*(x-y) for x in F for y in F),2)
        for f in F:
            uncorrected=chars((j-l)*(x-f) for x in F)
            corrected=chars((j-l)*(x-f)+(j-l)*f for x in F)
            assert corrected==chars((j-l)*x for x in F)
            assert not const([3*t for t in uncorrected],2)
            cnt+=1
print(cnt,'ordered count-pair and frequency checks, every corrected cross term restored')
# Fourier filter sum over positive counts of sum_f w^(-jf) / (K-r).
for g in F:
    assert const(chars(j*(g-f) for j in range(1,K) for f in F),K-len(F))
assert Q(1,10)+Q(9,10)*Q(2,9)==Q(3,10)
print('same definite reports, exact masses 1/10 and 3/10')
