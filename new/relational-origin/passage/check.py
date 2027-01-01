"""Independently join two positive histories at a full ordered bank.
The causal question counts time-respecting working-input paths inside this interval.
No path mask, grade table or sign oracle is read by a live implementation."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'succession'))
import contextlib
with contextlib.chdir(sys.path[0]):
    from gates import *
X,A,W,D=7,6,9,8
direct=[(A,X)]
relay=[(D,X),(A,D),(D,X),(A,D)]
swap1=[(X,W),(W,X),(X,W),(A,W)]
swap2=[(W,X),(X,W),(W,X),(A,W)]
late=[(W,A),(X,W),(W,X),(A,W),(W,A)]
def medi(a,b):return [(b,X),(a,b),(b,X),(a,b)]
def start(t,ten=True):
    V=list(zip(ROSTER[t],SIG))
    V.append(mul(V[0],V[1]))
    V[8]=mul(V[8],V[6])
    for i,j in pin(t)[1]:V[j]=mul(V[j],V[i])
    if ten:V.append(mul(V[X],V[A]))
    assert [x for x,s in V]==pin(t)[0]+([164]if ten else [])
    return V
def trace(V,w,back=0):
    U=V[:]
    for k,(i,j) in enumerate(w):
        assert i!=j and B[U[i][0]][U[j][0]]
        U[j]=mul(U[j],U[i],(back>>k)&1)
    return U
def incoming(w,a=A):
    y=p=1<<a
    for i,j in w:
        y|=((y>>i)&1)<<j
        p^=((p>>i)&1)<<j
    return bool((y>>X)&1),bool((p>>X)&1)
def spectrum(v):
    # Lift every grade. Enumerate the exact kernel by coefficient masks.
    s=[0]
    for x,h in v:
        p=x|((1^C[x][x])<<8)
        s += [z^p for z in s]
    return [k for k,x in enumerate(s) if k and not x]
def positive1(g):
    for i,a in enumerate(g):
        for j,x in enumerate(g):
            if B[a][x]:yield g[:j]+(x^a,)+g[j+1:],(i,j)
def half(g):
    return [(g,[])]+[(h,[e])for h,e in positive1(g)]+[(k,[e,f])for h,e in positive1(g)for k,f in positive1(h)]
def census(t,ten):
    v=start(t,ten);u=trace(v,direct)
    L=half(tuple(x for x,s in v));R=half(tuple(x for x,s in u))
    pairs=defaultdict(list)
    for g,w in L:pairs[g].append(w)
    total=Counter();avoid=Counter();absent=[];signsOK=[]
    for g,s in R:
        for h in pairs[g]:
            w=h+s[::-1]
            if len(h)!=len(w)//2:continue
            n=len(w);total[n]+=1
            assert any(i==A for i,j in w)
            if not any((i,j)==(A,X) for i,j in w):avoid[n]+=1
            if not incoming(w)[0]:
                absent.append(w)
                for b in range(1<<n):
                    if trace(v,w,b)==u:signsOK.append((w,b))
    assert not signsOK and sorted(absent)==(sorted([swap1,swap2])if ten else [])
    assert min(avoid)==4
    assert trace(v,relay)==u and incoming(relay)==(True,True)
    if ten:
        assert trace(v,late)==u==trace(v,direct*5) and incoming(late)==(False,False)
        # Separate a late sign flip of A, after the attachment W=XA.
        v[A]=(36,v[A][1]^ALL)
        assert trace(v,direct)[X]!=trace(v,late)[X]==u[X]
        assert trace(v,direct)==trace(v,relay)
    print(t,len(u),'all grade paths',sorted(total.items()),'avoiding A to X',sorted(avoid.items()),
          'no path from A',len(absent),'signed no path incl. inverses',len(signsOK))
def allhits():
    loads=Counter();steps=0
    for t,w,ten in product(ROSTER,WIDE,range(2)):
        v=start(t,ten)
        actors=[pin(t)[0].index(g)for g in H]
        k=(1<<A)|(1<<X)|(1<<W)if ten else 0
        for k1,h in enumerate(w):
            assert spectrum(v)==([k]if ten else [])
            if k1==4:assert not B[v[X][0]][v[actors[4]][0]]
            i=actors[h];x=v[X][0]
            assert (k==0 or (k>>X)&1)
            adjacent=[j for j in actors if B[x][v[j][0]] and B[H[h]][v[j][0]]]
            dest=trace(v,[(i,X)])
            for j in adjacent:
                path=medi(i,j)
                assert trace(v,path)==dest and incoming(path,i)==(True,True)
                assert all({r,s}!={i,X}for r,s in path)
                steps+=1
            loads[len(adjacent)]+=1
            if ten:k^=1<<i
            assert spectrum(dest)==([k]if ten else [])
            v=dest
    assert loads=={1:704,3:704}
    print('All 44 histories per bank per menu, single or triple eligible relay',sorted(loads.items()))
    print('Exact signed replacements',steps,'times 256 initial representatives =',steps*256)
def exchange():
    # Verify symmetry bottleneck directly. Use interleaved elementary symplectic pairs.
    for r in (2,4,6,8):
        def b(x,y):
            return ((((x&85)<<1)^((x&170)>>1))&y).bit_count()%2
        V=range(1<<r);a=1;cases=[x for x in V if b(x,a)]
        for x in cases:
            orth=[p for p in V if not b(p,x) and not b(p,a)]
            hot=[j for j in V if j!=a and b(j,x) and all(not b(j,p) for p in orth)]
            assert hot==[x^a] and b(hot[0]^a,a)
        print('Rank',r,'equivariant starts forced through one grade',len(cases))
if __name__=='__main__':
    for t,ten in product(ROSTER,[0,1]):census(t,ten)
    allhits();exchange()
