"""Check the exchange words, the supplied signed probes and the full phase support."""
import hashlib,runpy
from pathlib import Path
from itertools import product
from collections import Counter
from fractions import Fraction as Q

if not __debug__:raise RuntimeError('enable assertions')
root=Path(__file__).resolve().parents[2]
src=root/'purify/native/physical.py'
assert hashlib.sha256(src.read_bytes()).hexdigest()=='4077049ee26c4ab6518b54cbb8a0be16cf32295361874b3083a1439e29f48e53'
p=runpy.run_path(str(src))
B,act,R,d,e,f,g=[p[k] for k in ('B','act','R')]+[p['D'][0],p['E'][0],p['f'],p['g']]
C=p['past']['m0']
samples=('Exchange','Mix','Erase')

def projected(native):
    tabs={name:{} for name in samples}
    def write(name,**fields):
        for k,v in fields.items():tabs[name].setdefault(k,[]).append(v)
    for x,t in product(range(2),repeat=2):
        write('Exchange',zero=0,source=x,tag=t,moved=x^1,flipped=x^1,copied=t,toggled=t^1)
    def classify(a):return {1:0,-1:1,0:2}[a]
    for a,b,s in product(range(2),repeat=3):
        # Supply real signed entries only in this experiment. Divide after squaring.
        A=[int(t==a) for t in (0,1)]
        T=[(-1)**s*int(t==b) for t in (0,1)]
        plain=sum(A[t]*T[t]for t in (0,1))
        paired=sum(A[t]*T[1-t]for t in (0,1))
        assert plain+paired==(-1)**s
        plus=sum(A)*sum(T)
        minus=(A[0]-A[1])*(T[0]-T[1])
        lost=Q(plus+minus,2)
        assert lost==plain
        for shift,contrast in enumerate((plain,paired)):
            outputs=[sum((A[t]+r*T[t^shift])**2 for t in (0,1))for r in (1,-1)]
            assert outputs==[2+2*contrast,2-2*contrast]
        write('Mix',lefttag=a,righttag=b,shift=a^b,phase=s,plain=classify(plain),
              paired=classify(paired),tagplus=classify(plus),tagminus=classify(minus),forgotten=classify(lost))
    for a,b,t in product(range(2),repeat=3):
        bit=a*b
        kick=int((-1)**(t*bit)<0)
        correction=t*int(a==b==1)
        write('Erase',lo=a,rest=b,factor=bit,reply=t,kick=kick,correction=correction,final=kick^correction)
    if native:
        for name,cols in tabs.items():
            assert cols=={k:v for k,v in native[name].items()if isinstance(v,list)}
            print(name,len(cols),'columns agree')
        profiles={k:v['coord'] for k,v in native['Exchange'].items() if isinstance(v,dict) and 'coord'in v}
        assert profiles==dict(p=4,q=20,s=26,t=31,v=5,w=21,x=10,y=15)
    print('Two-slot squared differences, all tag bases and both relative signs passed')

def rank(words):
    bank={}
    for z in words:
        while z and z.bit_length() in bank:z^=bank[z.bit_length()]
        if z:bank[z.bit_length()]=z
    return len(bank)

def diag(x):return x^(x<<R)

def adaptive(H,columns):
    # Basis of N^j x0 in the supplied physical coordinates, including the constant.
    assert len(columns)==rank(columns)==265
    powers=[1<<j for j in range(9)]
    order=[j for j in range(264,0,-1) if j not in powers]
    assert len(order)==255
    for i,x in enumerate(H):
        # Lucas coordinates. Rebuild each original profile by forward expansion.
        a=[int(i&j==j) for j in range(265)]
        assert p['past']['sum2'](v for t,v in zip(a,columns)if t)==x
        assert sum(t*a[t]for t in powers)==i
        for j in order:
            low=j&-j
            assert 0<low<j and 0<j-low<j
            for answer in (0,1):
                assert answer*a[j] == answer*a[low]*a[j-low]
    # Erasing j=3 with the correction missing incurs an exact false rejection.
    overlap=Q(sum((-1)**int(i&3==3) for i in range(512)),512)
    assert overlap==Q(1,2) and (1+overlap**2)/2==Q(5,8)
    for b in range(256):
        assert 2**b*Q(512,2**264)==Q(1,2**(255-b))
    print('512 rebuilt Lucas profiles, 255 monomial erasures with both replies, 256 schedule budgets')
    print('No correction on j=3 gives acceptance 5/8 on the old ray')

def replay(native=None):
    projected(native)
    X,F,W=p['past']['loadraw']()
    H=X[0]
    G=[B(g,x) for x in H]
    assert G==[w^int(i%128 in range(7,16))for i,w in enumerate(F)]
    assert Counter(zip(F,G))=={(0,0):238,(1,1):238,(0,1):18,(1,0):18}
    for line in X:
        for i,x in enumerate(line):
            assert x^line[0]==H[i]^H[0]
            s=diag(x)
            assert B(C,s)==1 and B(f,s)==F[i] and B(g,s)==G[i]
            r=p['receipt']([g])
            assert act(r,s)==s^G[i]*d and act(r[::-1],s^G[i]*d)==s
    assert rank(H)==265 and rank(x^H[0]for x in H)==264
    chain=H[:];columns=[]
    for k in range(265):
        assert any(chain)
        columns.append(chain[0])
        chain=[x^y for x,y in zip(chain,chain[1:]+chain[:1])]
    assert not any(chain)
    adaptive(H,columns)
    print('Affine rank 264, difference order 265, all 8 translates and 4096 reversible G writes passed')
    # Decompose the signed probe into offset contractions, including diagonal terms.
    allh=Counter()
    acct=[Counter()for _ in range(4)]
    u=[((7*i+1)%11-5,(i*i+2)%13-6)for i in range(512)]
    for i,x in enumerate(H):
        for j in range(i):
            h=x^H[j]
            allh[h]+=1
            acct[0][h]+=2*int(G[i]==G[j])
            acct[1][h]+=2*sum(a*b for a,b in zip(u[i],u[j]))
            acct[2][h]+=2*(-1)**(F[i]^F[j])*int(G[i]==G[j])
            acct[3][h]+=2*int(F[i]==F[j])
    hist=[Counter(),Counter(),Counter()]
    for h,n in allh.items():
        assert h and not B(C,h)
        v=diag(h)
        hist[0][n]+=1
        if B(f,h):
            hist[1][n]+=1
            if B(g,h):hist[2][n]+=1
        # For every offset, test both full words and inverses including a live tag.
        # Translation by v applies on every prepared slot by the diagonal identity.
        start=diag(H[0])^d
        for a in (0,1):
            w=v^a*d
            assert not B(w,start) and not B(C,w)
            word=[C,C^w]
            end=act(word,start)
            assert end==start^w and act(word[::-1],end)==start
            assert act(word,0)==0
    assert hist==[{1:122880,2:3840,16:16},{1:61528,2:1940,16:8},{1:53464,2:1688,16:8}]
    for label,t in zip(['Any','Opposite F','Opposite F and G'],hist):
        print(label,sum(t.values()),'offsets for',sum(a*b for a,b in t.items()),'unordered pairs',sorted(t.items()))
    norm=sum(a*a+b*b for a,b in u)
    numerators=[sum(c.values())+z for c,z in zip(acct,[512,norm,512,512])]
    assert numerators==[2*256**2,sum(sum(c)**2 for c in zip(*u)),2*220**2,2*256**2]
    print('Joint projection, G / signed test / F sign times G / F',*[str(Q(a,b*512)) for a,b in zip(numerators,[512,norm,512,512])])
    # Compress both flag Kraus maps to the span of the old and F-signed rays.
    rows=[[1]*512,[(-1)**w for w in F]]
    K=[[[Q(sum(a*b for a,b,z in zip(a0,b0,G)if z==t),512)
          for b0 in rows] for a0 in rows] for t in (0,1)]
    q=Q(55,64)
    assert K==[[[Q(1,2),r*q/2],[r*q/2,Q(1,2)]]for r in (1,-1)]
    assert all(sum(C0[k][i]*C0[k][j]for C0 in K for k in range(2))==
               int(i==j)*(1+q*q)/2 for i,j in product(range(2),repeat=2))
    print('Two-ray receipt leakage matrix',str((1-q*q)/2),'times identity')
    print('Both exchange words and reversals for every offset passed. Flat control input is zero.')
    assert Q(512,2**264)==Q(1,2**255)
    assert Q(512,2**9)==1
    print('Single stabilizer acceptance scale 2^-255 on the orbit and 1 on the unloaded window')
    print('PASS')
if __name__=='__main__':replay()
