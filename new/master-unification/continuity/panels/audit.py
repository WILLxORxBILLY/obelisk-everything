"""Exact Gram feasibility and independent signed-sector checks. No random samples."""
from fractions import Fraction as F
from itertools import product
import json, subprocess as sp, sys
from pathlib import Path
import numpy as np
assert __debug__
exe=Path(sys.argv[1]).resolve()
dest=Path(sys.argv[2])
dest.mkdir(exist_ok=True,parents=True)
def run(path,expected):
    def execute():return sp.run([exe,'run',path],capture_output=True)
    a=execute();b=execute()
    assert (a.stdout,a.stderr,a.returncode)==(b.stdout,b.stderr,b.returncode)
    assert a.returncode==expected,(path,a.returncode,a.stderr[:350])
    return json.loads(a.stdout)['payload']['result']
for t in 'EU':
    root=Path('../../reference/data/Advance'+t+'.obl')
    v=run(root,0)['values']
    assert [v[k]['coord'] for k in ['made3','s96','s99']]==[3,99,96]
    print(t,'native quarter',v['s96']['coord'],v['s99']['coord'])
def dot(x,y):return sum(a*b for a,b in zip(x,y))
def add(x,y):return [a+b for a,b in zip(x,y)]
def mul(c,x):return [c*a for a in x]
def point(n,i):return [F(j==i) for j in range(n)]
def gram(N,p,q,k):
    # Positive sector Gram blocks for a common channel at u=+1.
    assert sum(p)==sum(q)==1 and all(min(a,b)>=0 and a*b>=z*z for a,b,z in zip(p,q,k))
    d=mul(F(1,2),add(p,mul(-1,q)))
    return (N*dot(p,p),sum(k),N*(dot(d,d)+dot(k,k)),N*dot(p,d),-N*dot(p,k))
def sat(N,row):
    S,c,L,K,H=row
    a=K/N;r=L/N-c*c-a*a
    return S==N and H==-N*c and 0<=a<=(1-c*c)/2 and a*a/(N-1)<=r<=a*a
def compositions(n,r):
    if n==1:yield [r];return
    for i in range(r+1):
        for z in compositions(n-1,r-i):yield [i]+z
for N in [4,16,64]:
    p=point(N,0);tally=0
    for z in compositions(4,8):
        q=[F(a,8) for a in z]+[F(0)]*(N-4)
        for i in range(-4,5):
            c=F(i,4)
            if c*c>q[0]:continue
            S,c,L,K,H=row=gram(N,p,q,mul(c,p))
            assert sat(N,row)
            assert N*c*c<=L<=N*(1+c**4)/2
            assert not sat(N,(N,c,L,K,H+1))
            tally+=1
    print(N,'sectors, saturated common tests',tally)
# Native search for a necessary additional setting.
# Output 0 occupies i, output 1 with the same gain occupies j, each obtained by
# dephasing the decoded qubit in a chosen sign sector. All standard Gram reads
# and the unturned cross-read agree. Quarter exchange gives H=-2 or zero.
rows=list(product(range(4),repeat=2))
def bracket(v):return '['+','.join(map(str,v))+']'
def rank(xs):return [sorted(set(xs)).index(v) for v in xs]
cells=[]
for i,j in rows:
    p,q=point(4,i),point(4,j)
    r=gram(4,p,p,mul(F(1,2),p));s=gram(4,q,q,mul(F(1,2),q))
    row=(r[0],s[1],s[2],0,-2*dot(p,q))
    assert sat(4,row)==(i==j)
    cells.append([1,1,r[0],s[1],s[2],0,row[-1]])
cols=list(map(rank,zip(*cells)))
src='model TurnedCross { case 16 }\n'+''.join(f'read m{i} = {bracket(r)}\n' for i,r in enumerate(cols))
src+=f'read goal = {bracket([int(i==j) for i,j in rows])}\n'
offers=[list(range(5)),list(range(6))]+[[i] for i in range(7)]
src+=''.join(f'prove covers({bracket("m"+str(i) for i in k)},goal)\n' for k in offers)
f=dest/'TurnedCross.obl';f.write_text(src)
attempt=run(f,2)['judgments']
survive=[k for k,v in zip(offers,attempt) if v['satisfied']]
assert survive==[[6]]
i,j=attempt[1]['evidence']['collision']
assert (rows[i][0]==rows[i][1])!=(rows[j][0]==rows[j][1])
print('native failed cross pair',rows[i],rows[j],'minimum',survive)
lines=src.splitlines()
for j,item in enumerate(attempt):
    if not item['satisfied']:
        lines[j-len(attempt)]=lines[j-len(attempt)].replace('prove','refute')
f.write_text('\n'.join(lines)+'\n')
assert all(v['satisfied'] for v in run(f,0)['judgments'])
g=dest/'TurnedCross-flip.obl'
g.write_text(f.read_text().replace('prove','TTT').replace('refute','prove').replace('TTT','refute'))
assert not any(v['satisfied'] for v in run(g,2)['judgments'])
# Verify the exact sector formula by multiplying real tensors on n=3,5.
A=np.diag([1,-1]);B=np.array([[0,1],[1,0]]);J=B@A;I=np.eye(2,dtype=np.int64)
def kron(ms):
    a=np.ones((1,1),dtype=np.int64)
    for m in ms:a=np.kron(a,m)
    return a
def ip(X,Y):return np.sum(X*Y)
for n in [3,5]:
    N=2**(n-1)
    W=[kron(t) for t in product([A,B],repeat=n)]
    X,Y=W[0],W[-1]
    eye=kron([I]*n);FJ=[kron([J if i==j else I for j in range(n)]) for i in range(n)]
    sectors=[]
    for signs in product((1,-1),repeat=n-1):
        P=eye.copy()
        for j,s in enumerate(signs,1):P=P@(eye-s*FJ[0]@FJ[j])
        assert np.array_equal(P@P,N*P) and P.trace()==2*N
        sectors.append(P)
    assert np.array_equal(sum(sectors),N*eye)
    Wmat=np.array([[ip(Wi,P@Z) for P in sectors for Z in (X,Y)] for Wi in W])
    assert not (Wmat%(2*N)).any()
    C=Wmat//(2*N)
    assert np.array_equal(C.T@C,N*eye)
    U=kron([I+J]*n)
    assert np.array_equal(U@X@U.T,2**n*Y) and np.array_equal(U@Y@U.T,-2**n*X)
    # Real densities with scaled denominator 4N. X in i, Y/2 in j.
    R=[2*P@(eye+X) for P in sectors];S=[P@(2*eye+Y) for P in sectors]
    assert all(z.trace()==4*N for z in R+S)
    columns=lambda seq:np.array([[ip(z,w) for w in W] for z in seq])
    M,L=columns(R),columns(S)
    assert np.array_equal(M@M.T,(4*N)**2*N*np.eye(N,dtype=np.int64))
    assert np.array_equal(L@L.T,(2*N)**2*N*np.eye(N,dtype=np.int64))
    assert not (M@L.T).any()
    assert np.array_equal(M@columns([U@z@U.T for z in S]).T,-2**n*8*N**3*np.eye(N,dtype=np.int64))
    print(n,'real tensor sector transform, all',N*N,'switched occupancy cases PASS')
# Gram interval checks, including resonances, endpoints and off-axis tensors.
def interval(N,T,R,S):
    D=T-R;E=T-2*R+S
    if D<0 or E<0 or D and not E:return None
    z=max(D/2,D*D/E if E else 0)
    if D==0:return (0,T) if S<=N*(1+T)/2 else None
    b=2*S/N-1-T+2*D
    return (z,min(T,D*D/b if b>0 else T))
def legal(N,T,z,R,S):
    D=T-R
    if not 0<=D<=2*z:return False
    d=T-2*D+(D*D/z if z else 0)
    return d<=S<=N*(1+d)/2
count=0
for T in [F(0),F(1,2),F(1)]:
    for R in [F(i,8) for i in range(-8,9)]:
        for S in [F(i,8) for i in range(33)]:
            bounds=interval(4,T,R,S)
            for i in range(17):
                z=T*F(i,16)
                assert legal(4,T,z,R,S)==(bounds is not None and bounds[0]<=z<=bounds[1])
                count+=1
print('independent feasibility',count)
# Support proof by exact arithmetic for non-collinear spectator amplitudes.
# Use norm-squared scaling by total squared amplitude. No square roots.
count=0
for i,j,k,l in product(range(-2,3),repeat=4):
    t=i*i+j*j+k*k+l*l
    if not t:continue
    u=i*i+j*j-k*k-l*l;v=2*(i*k+j*l)
    for a,b in product(range(-2,3),repeat=2):
        M=[2*a*r*s+b*(r-z)*(s+w) for r,z in [(i,k),(j,l)] for w,s in [(i,k),(j,l)]]
        assert dot(M,M)+2*abs(M[0]*M[3]-M[1]*M[2])==(a*v+b*u)**2+(t*t-u*u-v*v)*(a*a+b*b+2*max(0,a*b))
        count+=1
print('support identity',count)
