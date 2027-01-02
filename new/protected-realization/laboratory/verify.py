import numpy as np, sys, math, copy, csv
from pathlib import Path
from pilot import score
from archive import debit,debit2,radius
out=Path(sys.argv[1])
I=np.eye(2)
X=np.array([[0,1],[1,0]])
Z=np.diag([1,-1])
Y=1j*X@Z
H=(X+Z)/np.sqrt(2)
k=np.kron
close=lambda a,b:np.testing.assert_allclose(a,b,atol=1e-12,rtol=0)
def R(p,t):return np.cos(t/2)*np.eye(len(p))-1j*np.sin(t/2)*p
t=math.pi/4
L=k(H,R(X,-2*t)@R(Z,-2*t))
A,B,C=k(I,Z),k(X,X),k(Z,Z)
for p,q in [(A,k(I,X)),(B,k(Z,Y)),(C,k(X,X))]:
    close(L.conj().T@p@L,q)
U=R(k(Z,Z),t)
plus=np.ones(4)/2
state=L@U@plus
target=np.array([np.cos(t/2),0,0,np.sin(t/2)])
rho=lambda v: np.outer(v,v.conj())
close(rho(state),rho(target))
def mean(m,p):return np.trace(m@p).real
def moments(m):return np.array([mean(m,o) for o in [A,B,C]])
mix=sum(rho(L@U@k(v,np.ones(2)/np.sqrt(2)))/2 for v in I)
close(moments(mix),[2**-.5,2**-.5,0])
close(moments(rho(state)),[2**-.5,2**-.5,1])
close(np.trace(mix@rho(state)),.5)
for j in range(1,13):
    T=R(k(Z,Z),math.pi*j/24)
    V=k(I,Z)@T
    for n in [1,2,4,8,16]:
        close(np.linalg.matrix_power(V,n),np.linalg.matrix_power(k(I,Z),n%2)@np.linalg.matrix_power(T,n))
    for v in I:
        u=k(v,np.ones(2)/np.sqrt(2))
        for n in (1,2):
            close([mean(rho(np.linalg.matrix_power(V,n)@u),o) for o in [k(I,X),k(Z,Y)]],
                (-1)**n*np.array([np.cos(n*math.pi*j/24),np.sin(n*math.pi*j/24)]))
print('coherent and dephased, phase sign and all twelve angles OK')
def fixture(n,m,idle='00'):
    return dict(format='S4-raw-v1',order='c3c2c1c0',batches=[
        dict(record=str(i),sequence=i,basis='ZX'[i%2],shots=[idle+('01' if i//2*128+j<(m if i%2 else n) else '00') for j in range(128)]) for i in range(16)])
for n in (0,391,392,400,401,1024):
    for a,b in [(0,n),(n,0)]:
        q=score(fixture(a,b,'11'))
        assert q['F']==q['G']==n and q['spectator_nonzero']==2048
        assert q['original_screen']==(n<=400) and q['additional_entanglement_screen']==(n<=391)
for bad in range(6):
    d=fixture(1,1)
    r=d['batches'][0]
    if bad==0:r['shots'].pop()
    if bad==1:r['record']='1'
    if bad==2:r['basis']='X'
    if bad==3:r['shots'][0]='01'
    if bad==4:d['batches'].pop()
    if bad==5:d['order']='c0c1c2c3'
    try:score(d)
    except ValueError:continue
    raise AssertionError(bad)
rows=list(csv.DictReader((out/'quarter.csv').open()))
for r in rows:
    assert int(r['S_milli'])==2000-sum(int(r['bad'+u]) for u in ['X0','Y0','X1','Y1'])
    assert int(r['D2_milli'])==1000-int(r['badDouble0'])-int(r['badDouble1'])
assert [(int(r['S_milli']),int(r['D2_milli'])) for r in rows if r['A']=='10']==[(-1341,959),(-1340,961)]
assert [sum(s*int(r['S_milli'])/1000>1.08+debit for r in rows) for s in (1,-1)]==[18,2]
print('S4 boundary, spectator and six rejection tests OK. No live acquisition.')
# A feasible target and the sharp minimum at the same Z populations and XX.
rng=np.random.default_rng(41)
for _ in range(1000):
    M=rng.normal(size=(4,4))+1j*rng.normal(size=(4,4))
    D=M@M.conj().T
    D/=np.trace(D)
    p=np.diag(D).real
    x=mean(D,B)
    e=max(-np.sqrt(p[0]*p[3]),x/2-np.sqrt(p[1]*p[2]))
    J=np.diag(p)
    J[0,3]=J[3,0]=e
    J[1,2]=J[2,1]=x/2-e
    assert min(np.linalg.eigvalsh(J))>=-1e-12 and mean(J,rho(target))<=mean(D,rho(target))+1e-12
    close(mean(J,B),x)
    close(mean(J,rho(target)),p[0]*target[0]**2+p[3]*target[3]**2+2*e*target[0]*target[3])
print('sharp fidelity construction verified on 1000 matrix fixtures')
