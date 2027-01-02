"""Exact quaternions. Each word uses A and B three times, common norm squared (NA NB)^3."""
import sys,pathlib,random
sys.path.insert(0,str(pathlib.Path(__file__).resolve().parent))
from rank import schedule
from itertools import product
from fractions import Fraction as Q
H=list(product((0,1),repeat=3))
O=(1,0,0,0)
Z=(0,0,0,0)
A,B=(1,2,0,0),(1,0,2,0)
def mul(q,r):
    a,b,c,d=q;e,f,g,h=r
    return (a*e-b*f-c*g-d*h,a*f+b*e+c*h-d*g,a*g-b*h+c*e+d*f,a*h+b*g-c*f+d*e)
def norm(q):return sum(a*a for a in q)
def sm(T):return tuple(map(sum,zip(*T)))
def scale(k,q):return tuple(k*v for v in q)
def dot(h,s):return sum(i*j for i,j in zip(h,s))%2
def words(a,b,order=range(6)):
    W=[]
    for h in H:
        v=O;t=schedule(*h)
        for j in order:v=mul((a,b)[t[j]],v)
        W.append(v)
    return W
def walsh(W,s):return sm(scale((-1)**dot(h,s),w) for h,w in zip(H,W))
def check(a,b):
    W=words(a,b)
    P=(norm(a)*norm(b))**3
    assert all(norm(w)==P for w in W)
    assert walsh(W,H[7])==Z
    dist=[Q(norm(walsh(W,s)),64*P) for s in H]
    assert sum(dist)==1
    C=sm([mul(b,a),scale(-1,mul(a,b))])
    assert walsh(W,H[5])==scale(8*a[0]*b[0],mul(C,C))
    total=tickets=0
    for m in range(1,8):
        l=H[m];s=H[7-m]
        c=2**sum(l[1:])
        tickets+=c
        # Direct post-projection amplitudes for even and odd XOR, sign from probes.
        parts=[sm(scale((-1)**dot(h,s),w) for h,w in zip(H,W) if dot(h,l)==j)for j in range(2)]
        assert parts[0]==parts[1] and scale(2,parts[0])==walsh(W,s)
        total+=Q(c,17)*Q(norm(parts[0]),16*P*c)
    assert tickets==17 and total==Q(1,17)
    return dist
def run():
    E=check(A,B)
    assert E[5]==Q(4096,15625)
    print('old obstruction: s=000..111 probabilities',*map(str,E))
    print('scalar branch',E[5],'unmatched allowed only with common sector action')
    for a,b in [(O,O),((0,1,0,0),(0,0,1,0)),(O,B),(A,A)]:check(a,b)
    for h in (0,1):
        bad=words(A,B,([0,2,1,3,4,5],[0,1,2,4,3,5])[h])
        print('wrong order',h,'forbidden mass',Q(norm(walsh(bad,H[7])),64*125**2))
        assert walsh(bad,H[7])!=Z
    cost=sum(2**(y+z)*(2+Q(2,2**y)+Q(2,2**(y+z))) for x,y,z in H[1:])
    assert cost==70
    print("expected raw calls with immediate mismatch stops",cost)
    R=random.Random(25)
    def draw():
        while not norm(q:=tuple(R.randint(-7,7) for _ in range(4))):pass
        return q
    for _ in range(2048):check(draw(),draw())
    print('2048 seeded integer pairs plus explicit controls, all seven selections, success exactly 1/17')
    # dimension three permutations: seek a nonzero alternating vector on |0>
    from itertools import permutations
    for a,b in product(permutations(range(3)),repeat=2):
        v=[0]*3
        for h in H:
            i=0;sg=1
            for e in schedule(*h):
                if e==0 and i==0:sg=-sg
                i=(a,b)[e][i]
            v[i]+=sg*(-1)**sum(h)
        if any(v):
            print('qutrit counterexample, negate column 0 of first permutation:',a,b,'8 K111 |0> =',v)
            return
    raise AssertionError('qutrit')
if __name__=='__main__':run()
