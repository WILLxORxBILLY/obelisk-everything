"""Exact orthogonal-sector and occupancy checks for one coherent controlled query."""
from collections import Counter
from fractions import Fraction as F
from math import isqrt
import sys
from bank import V,axes,actors,here,q,B,eta
from occurrence import rpc

assert __debug__

def generate():
    src=(here/'native-bank.obl').read_text().split('case bank =')[0]
    src+='case bank = ['+', '.join(f'g{x}' for x in V)+']\n'
    for x in V:
        src+=f'read m{x} = compare(g{x}, bank)\n'
    src+='case pair = [g1, g2]\nread same = compare(g3, pair)\n'
    src+='read split = compare(g1, pair)\nrefute covers(same, split)\n'
    src+='prove covers([same, split], split)\n'
    acts=[a for a in actors if a in axes or a in (23,61,91,238,103,250,252,104)]
    word='['+', '.join(f'turn(g{a})' for a in acts)+']'
    return src+f'whole = compile(bank, m1, {word})\nprove reversible(bank, whole, m1, {word})\n'

def native(exe):
    p=here/'coherent.obl'
    assert p.read_text()==generate()
    data=rpc(exe,p)['values']
    assert data['same']==[1,1] and data['split']==[0,1]
    m=[data['m'+str(x)] for x in V]
    assert all(m[x][y]==B(x,y) for x in V for y in V)
    lookup={tuple(row):x for x,row in enumerate(m)}
    A=[lookup[tuple(eta(x,y) for x in V)] for y in V]
    assert all(A[A[x]]==A[x]^x for x in V)
    print('A on original axes',[A[a] for a in axes])
    t=data['whole']
    assert t['is_reversible'] and t['class_of']==list(V)
    moves=dict(zip(sorted(set(axes+[A[a] for a in axes])),t['transitions'],strict=True))
    rotations=[]
    for a in axes:
        T=[moves[a][moves[A[a]][x]] for x in V]
        assert all(eta(x,y)==eta(T[x],T[y]) for x in V for y in V)
        rotations.append(T)
    def orbit(x):
        todo=[x]
        seen={x}
        for u in todo:
            for T in rotations:
                if T[u] not in seen:
                    seen.add(T[u])
                    todo.append(T[u])
        return sorted(todo)
    Q,S=orbit(1),orbit(6)
    assert Q==actors and S==[x for x in V if x and not q(x)]
    print('native section-preserving paired turns, orbit lengths',len(Q),len(S))
    return Q,S

def spectrum(Q,S):
    # S is now lifted to the sum of the 135 section matrices.
    coef=Counter()
    for a in S:
        for b in S:
            coef[a^b]+=(-1)**eta(a,b)
    assert coef[0]==135 and all(coef[x]==6 for x in S) and all(coef[x]==0 for x in Q)
    # Jordan multiplication by S on the skew space.
    L=[[(-1)**eta(x^y,y) if x^y in S else 0 for y in Q] for x in Q]
    n=len(Q)
    assert all(sum(row)==-9 for row in L)
    assert L==[list(col) for col in zip(*L)]
    assert all(L[i][j]==(-(-1)**eta(x,y) if (x^y) in S else 0)
               for i,x in enumerate(Q) for j,y in enumerate(Q))
    def times(row):
        return [sum(x*y for x,y in zip(row,col)) for col in L]
    for i,row in enumerate(L):
        sq=times(row)
        cube=times(sq)
        # (L+9)(L-3)(L-15)=L^3-9L²-117L+405.
        assert all(w-9*v-117*u+405*(i==j)==0 for j,(u,v,w) in enumerate(zip(row,sq,cube)))
    tr=sum(L[i][i] for i in range(n))
    tr2=sum(x*x for r in L for x in r)
    assert [(a,n-a-c,c) for a in range(n+1) for c in range(n+1-a)
            if -9*a+3*(n-a-c)+15*c==tr and 81*a+9*(n-a-c)+225*c==tr2]==[(45,60,15)]
    print('S² = 6S + 135I, L spectrum (-9 × 45, 3 × 60, 15 × 15), row sum -9')

# Directed rational enclosures for the maximum of the concave root trace.
D=10**24
def sqrt_box(r):
    a=isqrt(r.numerator*D*D//r.denominator)
    return F(a,D),F(a+1,D)

def phi_box(h):
    assert F(0)<h<1
    lo,hi=F(0),h/9
    def spec(t):
        return [(1,120-119*h-9*t,-9),(44,h-9*t,-9),(60,h+3*t,3),(15,h+15*t,15)]
    for _ in range(54):
        s=(lo+hi)/2
        dmin=dmax=F(0)
        for count,r,u in spec(s):
            a,b=sqrt_box(r)
            terms=[count*u/a,count*u/b]
            dmin+=min(terms)
            dmax+=max(terms)
        if dmin>0:lo=s
        elif dmax<0:hi=s
        else:break
    # Every square-root argument is affine, hence extrema are at interval endpoints.
    low=high=F(0)
    for (k,x,_),(_,y,_) in zip(spec(lo),spec(hi),strict=True):
        low+=k*sqrt_box(min(x,y))[0]
        high+=k*sqrt_box(max(x,y))[1]
    return (low/120)**2,(high/120)**2

def check():
    for h in (F(1,10),F(1,2),F(9,10),F(99,100),F(999,1000)):
        a,b=phi_box(h)
        assert b-a<F(1,10**14) and h+(1-h)/120<a<b<1
        scale=10**10
        print('weight',h,'coherent success × 10^10 in',a*scale//1,'..',b*scale//1+1,
              'with private sign',h+(1-h)/120)
    assert F(14280*7-1080,7*480)==F(206,7)
    # A concrete unsigned example. At h=1/2 the uniform Bell program plus
    # a fixed imprecise read beats all classical erasure decompositions at h.
    assert F(1,240)+F(119*119+1,2*120**2)+F(119,120*11)>F(121,240)

if __name__=='__main__':
    spectrum(*native(sys.argv[1]))
    check()
