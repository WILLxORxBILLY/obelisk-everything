"""Integer witness, pooled comparisons and original site statistics."""
import json,sys,hashlib,os
from pathlib import Path
from itertools import product,combinations
from fractions import Fraction as Q
from math import sqrt,atan2,cos,sin,asin
from collections import Counter
os.chdir(Path(__file__).resolve().parent)
if not __debug__:raise RuntimeError('enable assertions')
def save(f,data):
    p=Path(f)
    if '--build' in sys.argv:p.write_text(data)
    assert p.read_text()==data,p
def dot(a,b):return sum(x*y for x,y in zip(a,b))
def tp(A):return list(map(list,zip(*A)))
def outer(a,b):return [[x*y for y in b]for x in a]
def kron(A,B):return [[c*d for c in a for d in b] for a in A for b in B]
def mul(A,B):return [[dot(x,y)for y in tp(B)]for x in A]
def add(A,B):return [[x+y for x,y in zip(a,b)]for a,b in zip(A,B)]
def scale(a,A):return [[x*a for x in row]for row in A]
def eye(n):return [[int(i==j)for i in range(n)]for j in range(n)]
def pair(A,B):return sum(dot(a,b)for a,b in zip(A,B))
def quad(A,z):return sum(u.conjugate()*dot(r,z)for u,r in zip(z,A))
def integer(x): # Gaussian integers, magnitudes strictly below 2^53 in every operation.
    assert x.imag==0 and abs(x.real)<2**45 and x.real==int(x.real)
    return int(x.real)
I=eye(2);Z=[[1,0],[0,-1]];X=[[0,1],[1,0]];J=mul(X,Z);K=kron(J,J);Y=scale(1j,J)
def witness():
    words=[kron(A,B) for A,B in product([I,X,Y,Z],repeat=2)][1:]
    ans={}
    for P,R in combinations(words,2):
        if mul(P,R)!=mul(R,P):continue
        for h,k in product([-1,1],repeat=2):
            M=mul(add(eye(4),scale(h,P)),add(eye(4),scale(k,R)))
            assert mul(M,M)==scale(4,M) and pair(M,eye(4))==4
            ans[tuple(sum(M,[]))]=M
    assert len(ans)==60
    old=[17,0,0,10];free=389**2-2*170**2+2*170*26
    tests=[]
    for i,j,k,l in product(range(-3,4),repeat=4):assert quad(K,[i*k,i*l,j*k,j*l])==0
    for sign in [1,-1]:
        z=[15,8*sign,8*sign,6]
        w=[a*b for a in (1,sign*1j)for b in (8+6j,sign*(-15-8j))]
        assert dot(z,w)==0 and quad(K,w)==-104
        A=outer(z,z)
        cuts=[(integer(pair(A,P)),integer(pair(K,P))) for P in ans.values()]
        cap=min(Q(u,-v) for u,v in cuts if v<0)
        assert cap==Q(49,4)
        for m in [0,1,9,10,12,13]:
            W=add(A,scale(m,K));money=[u+m*v for u,v in cuts]
            assert pair(W,eye(4))==389 and (min(money)>=0)==(m<=12)
            assert pair(W,kron(X,I))==sign*336 and pair(W,kron(Z,I))==189
            assert pair(W,kron(I,Z))==189 and pair(W,kron(I,X))==sign*336
            assert quad(W,old)==315**2+340*m and quad(W,w)==-104*m
            assert (quad(W,old)>free)==(m>=10)
            assert pair(W,K)==52+4*m
            tests.append(dict(m=m,sign=sign,menu=min(money),score=quad(W,old),
              over=int(m>0),overfree=int(quad(W,old)>free),cross=integer(quad(W,w)),
              jj=pair(W,K),local=[quad(W,[i*k,i*l,j*k,j*l])for (i,j),(k,l) in product([(1,0),(0,1),(1,1)],repeat=2)]))
        if sign==1:upper=cuts
    print('60 answers, positive shift stops at',cap,'numerators',315**2,free,tests[4]['score'],'on',389**2)
    lines=['# Regenerated from Pauli products by audit.py. Dense ordinal encodings.',
      '# m=0 is a pool. Positive m are deliberately relaxed records.',
      'model Audit { case 12 }']
    def read(n,L):
        L=list(L);keys=sorted(set(L));lines.append('read '+n+' = '+str([keys.index(x)for x in L]))
    for j in range(9):read('p'+str(j),(r['local'][j]for r in tests))
    for n in ['jj','score','over','overfree','cross']:read(n,(r[n] for r in tests))
    read('passMenu',(int(r['menu']>=0)for r in tests))
    read('positive',(int(r['cross']>=0)for r in tests))
    p=', '.join('p'+str(i)for i in range(9))
    lines += ['refute covers(['+p+', passMenu], score)','refute covers(['+p+', passMenu], overfree)',
     'refute covers(['+p+', passMenu], jj)','prove covers(['+p+', jj], score)',
     'prove covers([cross], score)','prove force(positive,1,over,0)','prove force(positive,1,overfree,0)',
     'refute covers([passMenu],positive)']
    save('probes/Audit.obl','\n'.join(lines)+'\n')
    return dict(tests=tests,cuts=upper,free=free)
def wedge(r,s):
    return [r[i]*s[j]-r[j]*s[i]for i,j in combinations(range(len(r)),2)]
def norm(x):return dot(x,x)
def wedges():
    n=0
    for k in [2,3,5]:
        for cnt in range(300):
            z=[(i*cnt+37*i*i+11*i+cnt**3+3*cnt*i**3)%23-11 for i in range(4*k)]
            r,s,u,w=[z[i:i+k] for i in range(0,4*k,k)]
            A,B=norm(r)+norm(s),norm(u)+norm(w)
            L,H=wedge(r,s),wedge(u,w)
            U,V=wedge(r,u),wedge(s,w)
            ab=(norm(r)-norm(s))*(norm(u)-norm(w))+4*dot(r,s)*dot(u,w)
            assert 2*((dot(r,u)+dot(s,w))**2+norm([a+b for a,b in zip(U,V)]))==A*B+ab+4*dot(L,H)
            assert 4*norm(L)==A**2-(norm(r)-norm(s))**2-4*dot(r,s)**2
            n+=1
    print('Exterior-square identity on',n,'integer pairs')
def bounds(b,c):
    p=(1+b)/2;q=1-p;g=sqrt(p*q)
    t=asin(min(1,c/(2*g)))
    h=atan2(q*sin(t),p+q*cos(t));a0=atan2(sqrt(q)*sin(t),sqrt(p)+sqrt(q)*cos(t))
    x=c*c/(4*(1+sqrt(max(0,4*p*q-c*c))))
    def curve(a):
        X=p*sin(a)**2;Y=q*sin(t-a)**2
        F=(p*cos(a)+q*cos(t-a))**2
        return [Y-X,F,X,Y]
    assert abs(curve(a0)[2]-x)<2e-13
    assert abs(curve(h)[1]-(1-2*p*q*(1-cos(t))))<1e-12
    return [curve(a0+(h-a0)*k/100) for k in range(101)]
def packet():
    R=json.loads(Path('../capture/rig.json').read_bytes())
    N=json.loads(Path('../prepare/install.json').read_bytes())
    s=list(map(int,json.loads(Path('../cycle/native/words.json').read_bytes())['trace']))
    F=[s[i]^s[(i+4)%512]^s[(i+6)%512]^s[(i+10)%512] for i in range(512)]
    assert F==R['sign'] and sorted(N['phase'])==list(range(512))
    curves=[]
    for n in range(129):
        m=Q(128-n,128)
        G=R['series'][n]['bits'];T=Counter(zip(F,G))
        assert T==Counter({(0,0):256-n,(1,1):256-n,(0,1):n,(1,0):n})
        U=Q(4,147)*(1-m*m)
        curves.append([n,str(m),str(U),str(Q(36,49)+U),float(1-m/2),.5+.5*sqrt(1-float(m*m))])
    print('Profiles',len(curves),'site',curves[18])
    return dict(words=N['phase'],sign=F,G=[v['bits'] for v in R['series']],curves=curves)
if __name__=='__main__':
    wedges();w=witness();pack=packet()
    curve=bounds(6/7,sqrt(4/147))
    print('Chart from',curve[0],'to',curve[-1])
    save('audit.json',json.dumps(dict(**w,**pack,curve=curve),separators=(',',':'))+'\n')
    print('PASS')
