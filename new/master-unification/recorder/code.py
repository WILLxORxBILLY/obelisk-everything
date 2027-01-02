"""Apply the native comparison table to the canonical protected-code question."""
from pathlib import Path
from itertools import combinations,product
from collections import Counter
import numpy as np, json,sys,re,subprocess as sp
assert __debug__
M=json.loads(Path('data/machine.json').read_text())
G=M['grades']
def b(x,y):return sum((r&y).bit_count() for i,r in enumerate(M['B']) if x>>i&1)%2
def bm(x,y):return (x&y).bit_count()%2
E,F=zip((6,33),(9,18),(105,106),(151,255))
def proj(x,K):return sum(b(x,v)<<j for j,v in enumerate(K))
def chart(x):return proj(x,F),proj(x,E)
for x in range(256):
    u,v=chart(x)
    assert bm(u,v)==(x in G)
    for y in range(256):
        z,t=chart(y)
        assert bm(u,t)^bm(z,v)==b(x,y)
# Ask which paired silent extensions admit all singleton probes on the actors.
triple=next((1,7,c) for c in G if c not in (1,7) and b(1,c)==b(7,c)==0)
four=triple+(triple[0]^triple[1]^triple[2],)
assert all(x in G for x in four)
print('first obstruction',four)
def ids(K):
    return {tuple(b(w,z) for z in K) for w in range(256)}
assert len(ids(four))==8 and all(len(ids(p))==8 for p in combinations(four,3))
K=[1,7]
for x in G:
    if not any(b(x,y) for y in K) and len(ids(K+[x]))==2**(len(K)+1):K.append(x)
assert len(K)==4
print('maximum roster',K)
# Native rows ask for singletons on the dependent and independent rosters.
src=Path('data/Joint.obl').read_text().split('case grades')[0]
for ix,L in enumerate([four,K]):
    src+='case set%d = [%s]\n'%(ix,','.join('p'+str(a) for a in G))
    # A positive witness on the produced subset suffices for independence.
    # The failed singleton on the dependent set follows for every grade by linearity.
    for j,g in enumerate(L):
        src+='read f%dv%d = compare(p%d,set%d)\n'%(ix,j,g,ix)
    for j in range(4):
        rest=','.join('f%dv%d'%(ix,i) for i in range(4) if i!=j)
        src+=('prove' if not ix else 'refute')+' covers(['+rest+'],f%dv%d)\n'%(ix,j)
dest=Path(sys.argv[2]);dest.mkdir(exist_ok=True)
for inv in (False,True):
    f=dest/('Negative.obl' if inv else 'Dual.obl')
    f.write_text(re.sub('(?m)^(prove|refute) ',lambda m:'refute ' if m[1]=='prove' else 'prove ',src) if inv else src)
    def run():
        r=sp.run([sys.argv[1],'run',str(f)],capture_output=True)
        assert r.returncode==2*inv,r.stderr
        return r.stdout
    raw=run();assert raw==run()
    j=json.loads(raw)['payload']['result']['judgments']
    assert len(j)==8 and all(q['satisfied']!=inv for q in j)
    if not inv: native=j
    print(f.name,'judgments',len(j),'exit',2*inv)
I=np.eye(16,dtype=np.int64)
def P(x,z):return np.stack([(-1)**bm(i,z)*I[i^x] for i in range(16)],axis=1)
def H(a):
    x,z=chart(a)
    return P(x,0)+P(0,z)
def sign(A,B):
    v=A@B
    w=B@A
    return 1 if np.array_equal(v,w) else -1 if np.array_equal(v,-w) else 0
A,C=H(1),H(7)
assert np.array_equal(A@C@A@C,4*P(1,0))
X=P(0,1)@A
Y=P(5,5)@C
assert sign(X,Y)==-1 and sign(X,P(0,5)@C)==1
for x,R in [(1,X),(7,Y)]:
    assert np.array_equal(R@R,2*I)
    for g in range(256):
        M1=R@P(*chart(g))@R.T
        assert any(np.array_equal(M1,sg*2*P(*chart(g^(x*b(x,g))))) for sg in (-1,1))
print('canonical square, corrected involutions and 512 conjugations passed')
Vs=[]
for A in [H(1),H(7)]:
    L=[]
    for u,z in product(range(16),repeat=2):
        R=P(u,z)@A
        if np.array_equal(R@R,2*I):L.append((u,z,R))
    Vs.append(L)
ct=Counter((int(bool(u or z))+int(bool(v or w)),sign(R,S)) for u,z,R in Vs[0] for v,w,S in Vs[1])
assert ct[2,-1] and not ct[0,-1] and not ct[1,-1]
print('real involutions grouped by paid corrections and sign',sorted(ct.items()))
# Minimize leaked grade comparison bits among a maximal mutually silent bank.
extension=sorted(x for x in G if not any(b(x,y) for y in K))
assert len(extension)==8
print('saturated silent actors',extension)

# Recover the dual to the independent triple from actual collision differences
# on the independent four-column control, then insert the single missing tag.
def collision(j):
    i,k=j['evidence']['collision']
    return G[i]^G[k]
av=[(a,0,int(i==3)) for i,a in enumerate(four)]
dual=[(collision(j),1,0) for j in native[4:7]]+[(0,1,0)]
def B(v,w):return b(v[0],w[0])^v[1]*w[2]^v[2]*w[1]
def q(v):return int(v[0] in G)^(v[1]*v[2])
def add(v,w):return tuple(x^y for x,y in zip(v,w))
assert all(B(x,y)==int(i==k) for i,x in enumerate(av) for k,y in enumerate(dual))
print('native triple dual plus reference',dual)
# Every dual flips the reference. Restore real squares and select only sign 1,7.
for bits in product(range(2),repeat=12):
    c=dual.copy()
    for bit,(i,k) in zip(bits,((i,k) for i in range(4) for k in range(4) if i!=k)):
        if bit:c[i]=add(c[i],av[k])
    if any(map(q,c)):continue
    if all(B(c[i],c[k])==int((i,k)==(0,1)) for i,k in combinations(range(4),2)):break
else:raise AssertionError
print('real dual after sign repair',c)
def pauli(v):
    g,s,t=v
    return np.kron(np.array([[1,0],[0,(-1)**t]],dtype=np.int64)[::1-2*s],P(*chart(g)))
I5=np.eye(32,dtype=np.int64)
operators=[pauli(v)@(I5+pauli(a)) for a,v in zip(av,c)]
for i,U in enumerate(operators):
    assert np.array_equal(U@U,2*I5)
    assert np.array_equal(U@U.T,2*I5)
    for k,V in enumerate(operators[:i]):assert sign(U,V)==(-1 if (i,k)==(1,0) else 1)
    for t in range(2):
        assert not U[16*t:16*t+16,16*t:16*t+16].any()
        R=U[16*(1-t):16*(1-t)+16,16*t:16*t+16]
        for g in range(256):
            actual=R@P(*chart(g))@R.T
            expected=2*P(*chart(g^(four[i]*b(four[i],g))))
            assert np.array_equal(actual,expected) or np.array_equal(actual,-expected)
print('four real lifts, six signs, 2048 conditional Pauli images PASS')
# Close all synchronous word images. Test the order parity against the actual
# presence of a return-bit split on a signed edge, rather than a parity label.
start=(tuple(range(304)),0)
queue=[start];seen=set(queue)
for p,t in queue:
    leaked=any((p[i]==i)!=(p[j]==j) for k in 'AC' for i,j in enumerate(M['actions'][k]))
    assert leaked==bool(t)
    for k in 'ACK':
        nextstate=tuple(M['actions'][k][i] for i in p),t^(k!='K')
        if nextstate not in seen:
            seen.add(nextstate);queue.append(nextstate)
assert len(seen)==32
print('reference flip equals public refusal on all 32 issued transformations')
