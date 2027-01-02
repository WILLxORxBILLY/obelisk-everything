"""Independent transport of basis rows and incidence. No grade arithmetic from the compiler."""
from itertools import product
import json,re
def step(t):
    (x,y,z),(a,b,c)=t
    return ((z^(x*y),x,y),(b^(x*a),c,a))
def verify():
    records=json.load(open('ring.json'))['rows']
    t=((1,0,1),(1,2,4))
    seen=set()
    for k in range(48):
        i=11*k%16
        q,g=t
        row=records[i]
        assert q==tuple(row['internal'])
        assert tuple(v+4*(v>>2) for v in g)==tuple(row['grade'])
        assert [v%2 for v in g]==row['probe']
        seen.add((k%3,t))
        t=step(t)
    assert len(seen)==48 and t==((1,0,1),(1,2,4))
    cases={}
    for q in product(range(2),repeat=3):
        t=(q,(1,2,4))
        for n in range(1,17):
            t=step(step(step(t)))
            if t==(q,(1,2,4)):break
        assert t==(q,(1,2,4))
        cases[''.join(map(str,q))]=n
    w=json.load(open('cycle.json'))['state_words']
    code=open('Feedback.lean').read()
    for label,v in zip(['single','double','longWord'],w[1:]):
        s=re.search('def '+label+r'.*? := (\[.*?\])',code)
        assert json.loads(s[1])==['abcdefgh012'.index(c) for c in v]
    return dict(ports=len(seen),formal_lap_periods=cases)
if __name__=='__main__':print(json.dumps(verify(),indent=1))
