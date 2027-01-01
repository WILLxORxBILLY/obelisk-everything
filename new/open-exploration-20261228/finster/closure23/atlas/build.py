from fractions import Fraction
import csv
from pathlib import Path
import numpy as np, json,itertools,math
assert __debug__
nodes=[]; stream=iter(Path('../four/ledger').read_bytes())
def load():
    i=len(nodes);nodes.append(None);a=next(stream)
    nodes[i]=[a,load(),load()] if a<5 else [a,next(stream),0]
    return i
assert load()==0 and len(nodes)==42643 and next(stream,None)==None
cuts=[np.array(s)/math.sqrt(5) for s in itertools.product([1,-1],repeat=5) if math.prod(s)==1]
words=[s*v for v in np.eye(5) for s in (1,-1)]
for V,n,b in [(words,8,0),(cuts,10,.2)]:
    assert np.all(np.isclose(np.array(V)@np.array(V).T,b).sum(axis=1)==n)
P=np.linalg.qr(np.array([[6,3,-5,-8,1],[-2,8,-6,1,-5],[2,-5,2,-7,-6]],dtype=float).T)[0].T
assert np.allclose(P@P.T,np.eye(3))
d=dict(loss=[[float(Fraction(s)) for s in q[1:3]]for q in list(csv.reader(open("../envelope/loss.csv")))[1:]],tree=nodes,cuts=np.array(cuts).tolist(),words=np.array(words).tolist(),proj=P.tolist())
Path('Transition.html').write_text(Path('template.html').read_text().replace('/*DATA*/',json.dumps(d,separators=(',',':'))))
