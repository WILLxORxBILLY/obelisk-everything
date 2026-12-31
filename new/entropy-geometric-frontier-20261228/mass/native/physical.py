"""Report 27. Raw word replay of the four-slide comparison and its active complement."""
from collections import Counter
from fractions import Fraction as Q
from pathlib import Path
import hashlib,csv,json
if not __debug__: raise RuntimeError('enable assertions')
study=Path(__file__).resolve().parents[2]
samples=('Contract',)

def source(path,checksum):
    b=(study/path).read_bytes()
    assert hashlib.sha256(b).hexdigest()==checksum
    return b.decode()

def bit(x): return x.bit_count()&1
def dual(x):
    l=(1<<266)-1
    return ((x&l)<<266)^((x>>266)&l)^(hub*bit(x&4095))^(4095*bit(x&hub))^(H*bit(x&T))^(T*bit(x&H))

def read(a,x):return bit(dual(a)&x)
def act(a,x):return x^(read(a,x)*a)
def pair(a,x):return act(a^d,act(a,x))
hub,H,T=[1<<j for j in (532,533,534)]
def listener(j):return 1<<(266+j)
f=sum(listener(j)for j in (1,3,5,11,13))
m=1<<9
d=(1<<6)^m
k=sum(listener(j) for j in (0,3,6))
axes=[f,1<<13,m,hub,d,k]
def projection(x):
    return sum(read(y,x)<<(j^1)for j,y in enumerate(axes))

def columns(native):
    # Project onto the original hyperbolic pairs (f,e13),(e9,hub),(d,k).
    assert all(read(x,y)==(i^j==1)for i,x in enumerate(axes)for j,y in enumerate(axes))
    X=[0,hub,hub^axes[1],hub^d,hub^d^axes[1]]
    X+=[x^m for x in X[1:]]
    col=lambda a,S:[read(a,x)for x in S]
    names=dict(z=0,p=10,r=24,s=26,u=12,v=14,t=28,h=30,g=5,ff=17,gg=21,dd=20)
    data=dict(active=col(m,X),addr=col(k,X),parity=col(f,X),opposite=col(f^m,X),old=col(hub,X),zero=[0]*9)
    for key,a in zip('xyw',[f,f^m,m]):
        out=[pair(a,x)for x in X]
        assert sorted(out)==sorted(X)
        data[key]=col(k,out)
        data[key+'cost']=col(m,out)
        data[key+'old']=col(hub,out)
        data[key+'bit']=col(f,out)
    data.update(onebit=[0,1,0,1],twobit=[0,0,1,1],tenbit=[0,0,0,1],nonebit=[0]*4)
    pairs=[(kind,sign)for kind in range(3)for sign in range(2)]
    for name,values in zip(('chosenflat','chosenedge','minusanswer','mixedcell','outsideminus','nullsix','edgeanswer','flatanswer'),
        zip(*[(a==1,a==2,b,a==1 or (a==2 and b),a==0 and b,0,a==2 and b,a==1 and b)for a,b in pairs])):
        data[name]=list(map(int,values))
    assert set(zip(data['mixedcell'],data['outsideminus']))=={(0,0),(1,0),(0,1)}
    if native is not None:
        vals=native['Contract']
        assert {k:v for k,v in vals.items()if isinstance(v,list)}==data
        assert {k:v['coord']for k,v in vals.items()if isinstance(v,dict)and 'coord'in v}==names
        print('All native values agree with embedded comparisons')
    return dict(zip(map(projection,X),zip(data['x'],data['y'],data['w'])))

def replay(native=None):
    table=columns(native)
    text=source('signed/atlas/partition1.csv','b69e3d999544d48bc18b202231842afa1ebbffd2150b0ee0c89b5ee078fea5bb')
    rows=[tuple(map(int,r[:4]))for r in list(csv.reader(text.splitlines()))[1:]]
    assert len(rows)==4382 and sum(r[-1]for r in rows)==150528
    assert rows[:286]==[(i,0,1 if i<269 else -1,512)for i in range(286)]
    init=json.loads(source('prepare/install.json','2502d8e3937b9d3de67f0abf11ef7667f1ba3dbb3cc9dce2b2ce36c77ceeae79'))
    prog=json.loads(source('cycle/native/words.json','d487c75e0bf21b5f06f79de00a30e6721fca28e353a77d16d557e998593ff0d8'))
    s=source('cycle/winner.txt','940fa34b84d2bba77faed1aad98008f34def1240d54e73c8dfa8d3f15422b65c').strip()
    assert prog['trace']==s and len(s)==512
    s=list(map(int,s))
    W=[int(x,16)for x in prog['words'][0]['actors']]
    assert len(W)==527
    seq=[(x,dual(x))for x in W]
    def advance(x):
        for a,b in seq:
            x^=bit(b&x)*a
        return x
    phases=init['phase']
    assert phases==[sum(s[(i+j)%512]<<j for j in range(9))for i in range(512)]
    assert sorted(phases)==list(range(512))
    private=[int(z,16)for z in init['private']]
    def state(i,A):
        q=phases[i];v=private[i]
        w=((q>>1)&63)^((q>>7)<<10)
        w^=((A^w^(w>>3))&7)<<6
        w^=(bit(w)^(q&1))<<9
        u=hub|w
        return u,u|T|((v&((1<<254)-1))<<12)|(H*(v>>254))
    raw=[];prepared=[]
    states=[[state(i,A)[1]for i in range(512)]for A in range(8)]
    F=[sum(s[(i+j)%512] for j in [0,4,6,10])%2 for i in range(512)]
    assert sum(F)==256
    assert sum(F[i]!=bit(phases[i]&340) for i in range(512))==96
    ix=[phases.index(j)for j in [0,2,4,6]]
    assert ix==[249,247,233,422]
    assert [s[(i+1)%512]for i in ix]==[0,1,0,1]
    assert [s[(i+2)%512]for i in ix]==[0,0,1,1]
    assert [s[(i+10)%512]for i in ix]==[F[i]for i in ix]==[0,0,0,1]
    assert all(not s[(i+j)%512]for i in ix for j in [0,4,6])
    for A in range(8):
        a,b,c,e=[state(i,A)[0]for i in ix]
        assert a^b^c^e==0
    print('Raw cancellation on phases',ix,'| dropping listener 13 misses 96 phases per address')
    # Every step of the original advance and every constituent sign slide.
    for A in range(8):
        for i,x in enumerate(states[A]):
            u,z=state(i,A)
            raw.append(u);prepared.append(z)
            assert rows[286+A*512+phases[i]]==(286+A,phases[i],(-1)**s[i],1)
            assert advance(x)==states[A][(i+1)%512]
            assert pair(hub,x)==states[A^s[i]][i]
            assert read(f,x)==F[i] and read(k,x)==A&1 and read(m,x)==1
            assert read(listener(13),x)==sum(s[(i+j)%512]for j in (0,2,8,10))%2
            assert table[projection(x)]==tuple((A^u)&1 for u in [F[i],1^F[i],1])
            for a,hit in [(f,F[i]),(f^m,F[i]^1),(m,1)]:
                y=pair(a,x)
                assert y==states[A^hit][i] and pair(a,y)==x
            assert pair(f,pair(f^m,x))==pair(m,x)
            # Composition with four slides, including restoration of phase.
            B=A
            for slot in [0,4,6,10]:
                j=(i+slot)%512
                B^=read(hub,states[B][j])
            assert states[B][i]==pair(f,x)
    assert advance(0)==0 and all(pair(a,0)==0 for a in [f,f^m,m,hub])
    print('4,382 rows checked | all 4,096 active advances, four-slide products and inverses | 286 inert')
    print('Projected multiplicities',sorted(Counter(projection(p)for p in prepared+[0]*286).items()))
    # Indexed passive tags are distinct in a disjoint summand. Certify the
    # additive separation proof by checking translations and active marker.
    for block in (raw,prepared):
        assert len(set(block))==4096 and all(read(m,x) for x in block)
        assert all(block[i]^(A<<6)^(bit(A)*m)==block[i^(A<<9)]for i in range(4096)for A in range(8))
    print('Raw and prescribed prepared packets | eight simultaneous address translations | marker separates')
    # Pushing the actual starting weights forward is separate from execution.
    for h in (9,11):
        a=Q(192,(h*h+3)**2);b=Q(8*h,h*h+3)
        weights=[(1-a+b*s0)/(2*(269 if s0>0 else 17))for _,_,s0,_ in rows[:286]]+[a/4096]*4096
        assert sum(weights)==1 and min(weights)>0
        if h==9:assert weights==[Q(x[3],150528)for x in rows]
        else:assert all(w!=Q(x[3],150528)for x,w in zip(rows,weights))
        assert all(sum(F[j:]+F[:j])==256 for j in range(512))
        pairs=[(s0,s0)for _,_,s0,_ in rows[:286]]+[((-1)**t,(-1)**(t^1))for t in F]*8
        assert sum(w*(x+y) for w,(x,y)in zip(weights,pairs))/2==b
        assert (1-sum(w*x*y for w,(x,y)in zip(weights,pairs)))/2==a
        assert 3*(b*b+a)**2==64*a
        print('Invariant on active permutations | active',a,'flat contribution',b,'residual 0 | masses',weights[0],weights[269],weights[-1])
    print('PASS')
if __name__=='__main__':replay()
