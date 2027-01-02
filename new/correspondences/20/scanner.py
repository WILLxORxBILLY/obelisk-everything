"""No program tape on this specialization. The same F18 transfer moves a head over 15 D sites."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from engine import *
from necklace import build,bind,rot
from contour import bit
def load(v):
    return [H[v&1]]+[D[4+(v>>i&1)]for i in range(1,15)]
def scan():
    labels,_=build();A=bind(labels);hist=collections.Counter();bits=0;examples=[]
    assert [B(43,u)for u in H[:2]+D[4:6]]==[0,1,0,0]
    for v in labels:
        X=load(v);head=v;seq=[];observed=0;cost=0
        for j in range(15):
            # Only a fixed whole-ring parity at the declared service cut.
            s=sum(B(43,x)for x in X)%2
            assert s==bit(A[head])
            observed|=s<<j;bits+=1
            for h in range(3):
                p,a=act(X,0)
                Y=X[:];assert act(Y,1)==(p,a)
                cost+=T[0][Y[p]][0]+1
                if len(examples)<1:seq.append([Y,p,a,s])
            head=rot(head)
            assert X[(j+1)%15:]+X[:(j+1)%15]==load(head)
        assert X==load(v)and observed==v
        hist[cost]+=1
        if not examples:examples.append(seq)
    # Simpler specialization of the retained labels to four assignments
    print('PASS',bits,'output bits,',3*bits,'unique turns with single-cut inverse checks')
    print('sum of maximum foreign comparisons by reached owner, per rotation',dict(hist))
    print('15 readouts x 15 charged probes + 210 XOR gates or one addressed bit per boundary')
    return examples[0]
if __name__=='__main__':scan()
