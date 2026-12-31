"""Exact arithmetic controls for Report 34. No sampler or ambient factor oracle."""
from collections import Counter
from functools import reduce
from hashlib import sha256
from itertools import product
from operator import xor
from pathlib import Path
from fractions import Fraction as Q
import runpy
if not __debug__:raise RuntimeError("use assertions")
samples=('Six','Eight','Cache')
cases={'Six':[36,20,11,4,2,1],'Eight':[22,41,73,134,97,146,148,104]}

def audit(native,tag,cols,profiles):
    if native:
        src=native[tag]
        assert {k:v for k,v in src.items() if isinstance(v,list)}==cols
        assert {k:v['coord'] for k,v in src.items() if isinstance(v,dict) and 'coord' in v}==profiles
        print(tag,len(cols),'columns and',len(profiles),'profiles agree')

def twin(tag,A,native):
    n=len(A)
    sensor=1 if n==6 else 64
    N=1<<n
    E=[1<<i for i in range(n)]
    U=[14,13,11,7]+E[4:]
    B=[reduce(xor,(r for i,r in enumerate(A)if x>>i&1),0) for x in range(N)]
    assert sorted(B)==list(range(N))
    q=lambda v,x:(B[v]&x).bit_count()%2
    T=lambda v,x:x^(q(v,x)*v)
    profiles={'blank':0,**{'u'+str(i):v for i,v in enumerate(U[:4])}}
    close=[]
    for name,F,other in [('e',E,U),('u',U,E)]:
        bank=set(F)
        while True:
            new={x^y for x in bank for y in bank if q(x,y)}-bank
            if not new:break
            bank.update(new)
        close.append(bank)
        for i,v in enumerate(F):
            profiles['alias'+name+str(i)]=v
            profiles['pass'+name+str(i)]=T(16,T(v,32))
        echo=lambda x,y,last:reduce(xor,(y^T(w,T(x,T(v,y)))for v,w in zip(F,last)))
        joint=lambda x,y:reduce(xor,(v*q(x,v)*q(y,v) for v in F))
        for x in range(N):
            assert B[x]==reduce(xor,(T(v,x)^x for v in F))
            for y in range(N):
                assert joint(x,y)==echo(x,y,F)^x*q(B[x],y)^B[x]*q(x,y)
        # Direct check of reuse on aggregate coordinates. This exercises
        # the supplied same-lane product, not a table inserted as a result.
        for x in range(N):
            for y in E:
                z=joint(x,y)
                assert joint(x,B.index(z))==z
        profiles['joint'+name]=joint(16,32)
        profiles['live'+name]=profiles['copy'+name]=echo(16,32,F)
        profiles['cross'+name]=echo(16,32,other)
        assert all(T(v,T(16,T(v,T(v,T(16,T(v,32))))))==32 for v in F)
        profiles['undone'+name]=0
    assert close[0]==close[1] and len(close[0])==(36 if n==6 else 120)
    R=[profiles[key+f] for key in ('live','copy','cross','undone') for f in 'eu']
    assert R==([0,12,0,12,14,14,0,0] if n==6 else [97,109,97,109,97,97,0,0])
    # Contract the aggregate to a clean tag pair using two turns.
    tagbit,dual=N,2*N
    def act(v,t):
        b=q(v&(N-1),t&(N-1))^int(bool(v&tagbit and t&dual))^int(bool(v&dual and t&tagbit))
        return t^v*b
    amp=[[0,0],[0,0]]
    for i,r in enumerate(R):
        for z in range(2):
            u=r^(z*tagbit)
            out=act(sensor^tagbit,act(sensor,u))
            assert out==u^tagbit*q(sensor,r)
            assert act(sensor,act(sensor^tagbit,out))==u
            if i<2:amp[i][out//N]=2-z
    assert amp==[[2,1],[1,2]]
    bank=[0,1]*4
    result=[q(sensor,v) for v in R]
    assert [profiles['jointe'],profiles['jointu']]==[0,12] and q(sensor,12)==1
    cols=dict(bank=bank,expected=bank,genuine=[1,1]+[0]*6,direct=[1]*4+[0]*4,
             restored=[0]*6+[1,1],crossed=[0]*4+[1,1,0,0],result=result,
             mismatch=[i^j for i,j in zip(bank,result)])
    for i,v in enumerate(E):cols['end'+str(i)]=[q(v,x)for x in R]
    audit(native,tag,cols,profiles)
    print(tag,'common odd bank size',len(close[0]),'two frames x',N*N,'joint checks. Live, alias, crossed, restored',R)
    return result[:2]

def cache(native):
    profiles={'blank':0,'both':5,'hit':10,'seth':24,'sethit':26}
    cols={}
    turn=lambda a,x:x^a*(((((a&21)<<1)^((a&42)>>1))&x).bit_count()%2)
    for i,(x,v,z,t) in enumerate(product(range(2),repeat=4)):
        a=x*2^8^16*t
        c=v^4*z
        w=turn(c^16,turn(c,a))
        r=turn(c,turn(c^16,w))
        assert r==a and w==a^16*(z^x*v)
        profiles['write'+str(i)]=w
        profiles['undo'+str(i)]=r
        q=z^v*x
        for name,k in dict(signbit=x,enable=v,offset=z,flag=t,scaled=v*x,ans=q,after=t^q,
                           again=t,slope=v*x,landed=w>>4,sourcebit=w>>1&1,
                           recovered=r>>1&1,returned=r>>4,constone=1).items():
            cols.setdefault(name,[]).append(k)
    audit(native,'Cache',cols,profiles)
    print('Two-turn seed-controlled words, both initial target values and inverses, all 16 inputs passed.')

def packet():
    file=Path(__file__).resolve().parents[2]/'purify/native/physical.py'
    assert sha256(file.read_bytes()).hexdigest()=='4077049ee26c4ab6518b54cbb8a0be16cf32295361874b3083a1439e29f48e53'
    p=runpy.run_path(str(file))
    act,B=p['act'],p['B']
    m=p['past']['m0']
    X,F,W=p['past']['loadraw']()
    d,e=p['D'][0],p['E'][0]
    counts=Counter()
    for line in X:
        for i,x in enumerate(line):
            f=F[i];g=B(p['g'],x)
            assert B(m,x)==1 and B(p['f'],x)==f
            counts[f,g]+=1
            for actor,bit in ((p['f'],f),(p['g'],g)):
                for b,a in product(range(2),repeat=2):
                    c=actor*b ^ m*a
                    word=(c,c^d)
                    for flag in (0,1):
                        u=x^flag*d
                        out=act(word,u)
                        assert out==u^(a^bit*b)*d and act(word[::-1],out)==u
    assert counts==Counter({(0,0):1904,(1,1):1904,(0,1):144,(1,0):144})
    for modulus in [4,5]:
        # x=0 and x=1 branches have the two disjoint error slots 0 and 1.
        first=[(0,1),(0,0)]+[(1,0)]*(modulus-2)
        for x in (0,1):
            Y=[b*x^a for b,a in first]
            assert Y.count(1-x)==1
            assert sum(u!=v for u in Y for v in Y)==2*(modulus-1)
            # Cached transcript is supported on only 00 and 11.
            cached=Counter((u,u)for u in Y)
            assert cached=={(x,x):modulus-1,(1-x,1-x):1}
            assert sum(b==0 for b,a in first)==2
        sharp=(1-Q(55,64)**2)/2
        assert sharp==Q(1071,8192)
        classical=sharp*(1-Q(2,modulus))
        print('F-sectors, G receipt. Sharp',sharp,'permutation optimum at 1/'+str(modulus), classical)
    assert sharp*(1-Q(4,5))==Q(1071,40960)
    print('4096 active starts x two installed contacts x four words x both flags, exact restoration. 286 flat records unaltered.')

def replay(native=None):
    for key,M in cases.items():assert twin(key,M,native)==[0,1]
    cache(native)
    packet()
    print('PASS')
if __name__=='__main__':replay()
