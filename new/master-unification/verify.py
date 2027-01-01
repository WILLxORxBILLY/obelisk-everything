"""Independent exact controls. Python 3, SymPy 1.14.0. Run in this directory."""
from collections import Counter, defaultdict
from itertools import product, combinations
from fractions import Fraction as F
from math import isqrt
from pathlib import Path
import json, sys, subprocess, re
import sympy as S
from gadget import M, emit

if not __debug__: raise SystemExit("Assertions required")
print("Python",sys.version.split()[0],"SymPy",S.__version__)
def save(name, data):
    Path('data/'+name+'.json').write_text(json.dumps(data,indent=2,ensure_ascii=False)+'\n')

def compass():
    # Direct evaluation on the twenty basis tensors, with one Bianchi elimination.
    # This does not import the historical matrix or use its inverses.
    biv=[(0,1),(0,2),(0,3),(2,3),(3,1),(1,2)]
    free=[(i,j) for i in range(6) for j in range(i,6) if (i,j)!=(2,5)]
    frames=[]
    g=S.diag(-1,1,1,1)
    for k in range(5):
        A=S.eye(4)
        if k==4:
            A[0,0]=2
            for i in range(1,4):
                A[i,0]=A[0,i]=1
                for j in range(1,4): A[i,j]+=S.Rational(1,3)
        elif k:
            A[0,0]=A[k,k]=S.Rational(5,4)
            A[0,k]=A[k,0]=S.Rational(3,4)
        assert A.T*g*A==g
        frames.append(S.Matrix([[A[i,r]*A[j,0]-A[j,r]*A[i,0] for r in (1,2,3)] for i,j in biv]))
    cols=[]
    for i,j in free:
        R=S.zeros(6); R[i,j]=R[j,i]=1
        R[2,5]=R[5,2]=-R[0,3]-R[1,4]
        col=[]
        for w in frames:
            K=w.T*R*w
            col+=[-2*K[0,1],-2*K[0,2],-2*K[1,2],K[1,1]-K[0,0],K[2,2]-K[0,0]]
        cols.append(col+[sum(R[i,i] for i in range(3))])
    full=S.Matrix(cols).T
    ranks=[full[:n,:].rank() for n in [5,10,15,20,25,26]]
    assert ranks==[5,10,14,17,19,20]
    ids=[*range(13),14,15,16,17,20,21,25]
    D=full[ids,:]
    assert D.det()==-S.Rational(9685512225,4194304) and D.inv()*D==S.eye(20)
    embed=D.inv()[:,17:]
    assert full[:20,:]*embed==S.zeros(20,3) and full[:25,:]*embed[:,2]==S.zeros(25,1)
    readings=[list(D*embed*S.Matrix(x)) for x in product(range(2),repeat=3)]
    source=subprocess.check_output(['git','show','d92abba426b55635cc47e15e88d22c280556e9bf:3-studies/exchange-and-witnesses/gamma-growth-01a2913b/physics/compass_matched.obl'],text=True)
    for i in range(20):
        assert json.loads(re.search(rf'read q{i} = (\[.*\])',source)[1])==[x[i] for x in readings]
    save('compass',dict(ranks=ranks,det=str(D.det()),rows=ids,
        basis=free,readout=[[str(a) for a in row] for row in D.tolist()],
        inverse_columns=[[str(a) for a in row] for row in embed.tolist()]))
    print("Compass",ranks,D.det(),"160 historical bits matched")
    d=F(6,7); U=F(8,294); r2=d*d+U
    assert r2==F(16,21) and 3*r2*r2==64*U and F(1,2)!=r2
    assert (F(8,21)**2)*r2==F(1024,9261)
    print("Counted crossing",r2,"mean defect",U)

def algebra(N, mats):
    """Generate a rational matrix basis by multiplying generators.
    Nullspace of commutators -> center. Split regular representation by
    simultaneous central eigenspaces. No stabilizer/kernel formula used."""
    vec=lambda M:M.reshape(N*N,1)
    basis=[]; queue=[S.eye(N)]
    def push(x):
        if not x.is_zero_matrix and S.Matrix.hstack(*map(vec,basis+[x])).rank()>len(basis):
            basis.append(x); return True
        return False
    push(queue[0])
    for x in queue:
        for g in mats:
            z=g*x
            if push(z): queue.append(z)
    d=len(basis)
    eq=S.Matrix.vstack(*[S.Matrix.hstack(*[vec(a*g-g*a) for a in basis]) for g in mats])
    center=eq.nullspace()
    T=S.Matrix.hstack(*map(vec,basis))
    rows=list(T.T.rref()[1]); inv=T[rows,:].inv()
    parts=[S.eye(d)]
    for v in center:
        if len(parts)==len(center): break
        z=sum((v[i]*a for i,a in enumerate(basis)),S.zeros(N))
        reg=inv*S.Matrix.hstack(*[vec(z*a) for a in basis])[rows,:]
        new=[]
        for P in parts:
            ids=list(P.T.rref()[1])
            restricted=P[ids,:].inv()*(reg*P)[ids,:]
            for _,_,vs in restricted.eigenvects():
                new.append(P*S.Matrix.hstack(*vs))
        parts=new
    assert len(parts)==len(center)
    blocks=[]
    for P in parts:
        n=isqrt(P.cols); assert n*n==P.cols
        # Support rank of the entire simple ideal on the original space.
        support=S.Matrix.hstack(*[(T*P[:,j]).reshape(N,N) for j in range(P.cols)]).rank()
        assert support%n==0
        blocks.append((n,support//n))
    assert sum(a*b for a,b in blocks)==N and sum(a*a for a,b in blocks)==d
    return sorted(blocks)

def local(n, read, cmds):
    tab=[[read(i) for i in range(n)]]
    gs=[S.diag(*[(-1)**((v>>j)&1) for v in tab[0]]) for j in range(max(tab[0]).bit_length())]
    for flip,mask in cmds:
        U=S.zeros(n)
        for i in range(n): U[i^flip,i]=(-1)**((i&mask).bit_count())
        assert U.T==U and U*U==S.eye(n)
        gs.append(U)
    return algebra(n,gs)

def direct():
    f=lambda i:(i&1)^((i>>2)&(i>>1)&1)
    for cmd,d in [([],2),([(4,0)],6),([(4,0),(2,0)],8)]:
        b=local(8,f,cmd)
        assert sum(x for x,y in b)==d
        print('Compass shifts',cmd,b,'D',d)
    for c in range(2):
        # Alternate description, independent of the compiler's matrix table.
        def delta(y,u):
            if not c:
                for _ in range(y-1):
                    if u: u=u%3+1
                return u if y else 0
            return u if not y else (0 if u in (0,y) else y)
        for k in [1,2,3]:
            assert sorted(delta(y,k) for y in range(4))==list(range(4))
        for y,k in product(range(4),repeat=2): assert delta(y,k)==M(c,y,k)
        for twist in [0,1]:
            parts=[]
            # y is a measured central tag. Split on it before dense linear algebra.
            for y in range(4):
                b=local(16,lambda i:(i&3)^delta(y,i>>2),[(4,0),(8,4*twist)])
                parts+=b
            D=sum(a for a,m in parts)
            assert D==(28 if c or not twist else 20)
            assert all(a==m for a,m in parts) and sum(a*a for a,m in parts)==64
            print('Family',c,'signed',twist,sorted(Counter(parts).items()),'D',D)

def span(us):
    S={0}
    for u in us: S|={v^u for v in S}
    return tuple(sorted(S))

def all_spaces(dim):
    seen={(0,)}; todo=[(0,)]
    for H in todo:
        yield H
        for x in range(1,1<<dim):
            if x not in H:
                K=span(H+(x,))
                if K not in seen: todo.append(K); seen.add(K)

def flags():
    tested=0
    for m in [1,2,3]:
        mask=(1<<m)-1
        def q(v):return ((v&mask)&(v>>m)).bit_count()%2
        def B(v,w):return q(v)^q(w)^q(v^w)
        for H in all_spaces(2*m):
            h=len(H).bit_length()-1
            R=[u for u in H if not any(B(u,w) for w in H)]
            j=len(R).bit_length()-1
            basis=[]
            for x in H:
                if x not in span(basis):basis.append(x)
            profiles=Counter()
            for x,t in product(range(1<<(2*m)),[0,1]):
                z=t^q(x)
                u=sum(B(x,e)<<i for i,e in enumerate(basis))
                profiles[z+(u<<1)]+=1
            assert len(profiles)==2**(h+1) and set(profiles.values())=={2**(2*m-h)}
            # Rebuild actual orbit permutations from raw representatives.
            vals={tuple(t^q(x^k) for k in H) for x,t in product(range(1<<(2*m)),[0,1])}
            assert len(vals)==len(profiles)
            ix={u:i for i,u in enumerate(H)}
            orbits=[]
            while vals:
                p=next(iter(vals))
                acts={k:tuple(p[ix[k^l]] for l in H) for k in H}
                vals-=set(acts.values())
                orbits.append([k for k in H if acts[k]==p])
            assert len(orbits)==1+2**j
            for salt in [0,1,2]:
                def beta(x,y):
                    return 0 if not salt else (B(x,y) if salt==1 else
                        ((x&(y<<1)).bit_count()+(y&(x<<1)).bit_count())%2)
                def degree(K):
                    rad=sum(not any(beta(x,y) for y in K) for x in K)
                    v=isqrt(len(K)//rad); assert v*v*rad==len(K)
                    return v
                g=degree(R)
                D=sum(len(H)//degree(K) for K in orbits)
                assert D==len(H)*(len(R)//g+g)
                tested+=1
    print('Quadratic family, all subspaces m=1,2,3 times three forms:',tested)

def native():
    assert Path('Joint.obl').read_text()==emit()
    r=json.loads(Path('logs/Joint.log').read_text())['payload']['result']
    assert r['all_satisfied']
    print('Native Joint',len(r['judgments']),'judgments',Counter(x['verdict'] for x in r['judgments']))
    print('Witnesses',[x['evidence'].get('collision') for x in r['judgments'] if x['head']=='covers'])
if __name__=='__main__':
    compass(); native(); flags(); direct()
    print("PASS")
