"""Independent bit arithmetic for guards, rank-four blocks and address actions."""
from collections import Counter
from fractions import Fraction as Q
from pathlib import Path
from hashlib import sha256
import csv
import json

if not __debug__:
    raise RuntimeError("enable assertions")
study = Path(__file__).resolve().parents[2]
samples = ('RankFour','Packet')

def bit(x): return x.bit_count() & 1
def B(x,y): return bit((((x&21)<<1)^((x&42)>>1))&y)
def turn(a,x): return x ^ (B(a,x)*a)
def col(a,S): return [B(a,x) for x in S]

def examples():
    e,f,h,t=1,2,4,8
    X=range(1,16)
    small=[e,t]
    once=[turn(h,x) for x in small]
    again=[turn(h,x) for x in once]
    assert again==small
    table=dict(x=col(e,X),y=col(f,X),z=col(h,X),k=col(t,X),ghit=col(e^h,X),
        initial=col(e,small),checkhit=col(h,small),after=col(e,once),
        first=col(t,once),second=col(t,again))
    assert table['initial']==table['after']==[0,0] and table['checkhit']==[0,1]
    table.update(peerx=col(e,[1,5]),peerguard=col(t,[1,5]),peerafter=col(e,[turn(t,x) for x in (1,5)]))
    assert table["peerguard"]==[0,1] and table["peerx"]==table["peerafter"]==[0,0]
    names=dict(g=e^h,p=e^f,s=f^h,r=e^t,v=f^t,w=h^t)
    c,a,b,l,d,k=[1<<i for i in range(6)]
    S=[c^(a*(i&1))^(b*(i>>1&1))^(d*(i>>2)) for i in range(8)]
    names2=dict(zip('pqrwxyz',S[1:]),u=c^l,cc=c^d,ll=l^d,uu=c^l^d)
    raw=dict(addr=col(k,S),sbit=col(c,S),bbit=col(l,S),jbit=col(c^l,S),zero=[0]*8)
    for ch,v in zip('sbj',[c,l,c^l]):
        states=[turn(v^d,turn(v,x)) for x in S]
        assert sorted(S)==sorted(states)
        for prefix,z in zip('zyx',[k,c,l]):
            raw[prefix+ch]=col(z,states)
    return dict(RankFour=(table,names),Packet=(raw,names2))

def graph():
    X=range(1,16)
    def span(U,a):return U|{x^a for x in U}
    planes={frozenset([0]):()}
    for a in X:
        for U,H in list(planes.items()):
            if a not in U:planes.setdefault(span(U,a),H+(a,))
    assert Counter(map(len,planes.values()))=={0:1,1:15,2:35,3:15,4:1}
    totals=Counter()
    for U,H in planes.items():
        d=len(H)
        def label(x):return sum(B(x,h)<<j for j,h in enumerate(H))
        for a in X:
            shift=label(a)
            counts=Counter((label(x),label(turn(a,x))) for x in X)
            stable=all(len({j for i,j in counts if i==k})==1 for k in set(map(label,X)))
            guarded=all(len({B(x,a) for x in X if label(x)==k})==1 for k in set(map(label,X)))
            assert stable==(a in U or shift==0)
            assert guarded==(a in U)
            if stable and not guarded:totals[(d,'guard only')]+=1
            if stable:continue
            totals[(d,'unstable')]+=1
            m=1<<(3-d)
            assert len(counts)==1<<(d+1) or (m==1 and len(counts)+1==1<<(d+1))
            assert all(j^i in (0,shift) for i,j in counts)
            assert all(counts[(i,i)]==m-(i==0) and counts[(i,i^shift)]==m for i in range(1<<d))
            vals=Counter()
            for i in range(1<<d):
                j=i^shift
                if j<i:continue
                # Two-state stochastic compression has second eigenvalue 1-p-q.
                p=Q(counts[(i,j)],counts[(i,i)]+counts[(i,j)])
                q=Q(counts[(j,i)],counts[(j,j)]+counts[(j,i)])
                vals[0]+=1
                vals[1-(1-p-q)**2]+=1
            r=1<<(d-1)
            assert vals==Counter({0:r,1:r-1,1-Q(1,4*(2*m-1)**2):1})
    print('67 spans x 15 actors, exact total and guarded checks',dict(sorted(totals.items())))
    U=frozenset([0,1])
    levels=[]
    for _ in range(4):
        levels.append(len(U))
        live=[a for a in (2,5,8) if any(B(x,a) for x in U)]
        for a in live:U=span(U,a)
    assert levels==[2,4,8,16]
    def word(actions):
        ys=list(X)
        D=set(X)
        for a in actions:
            D={x for x in D if B(a,ys[x-1])}
            ys=[turn(a,y) for y in ys]
        return ys,sorted(D)
    assert word([1,1])[0]==word([4,4])[0]==list(X)
    assert word([1,1])[1]!=word([4,4])[1]
    assert word([1,4])==word([4,1]) and word([1,4])[1]==[10,11,14,15]
    print('Rank four closure sizes',levels,'guarded 11,44,14',*(word(w)[1] for w in [[1,1],[4,4],[1,4]]))

n=266
leaves=(1<<n)-1
c,h,t=[1<<(2*n+i) for i in range(3)]
def dual(x):
    return (((x&leaves)<<n)^((x>>n)&leaves)^(4095 if x&c else 0)^
            (c*bit(x&4095))^(t if x&h else 0)^(h if x&t else 0))
def raw(q,A):
    w=((q>>1)&63)^((q>>7)<<10)
    w|=((A^w^(w>>3))&7)<<6
    return c|w|((bit(w)^(q&1))<<9)
def mask(u):return (c*(u&1))^((((u>>1)&63)^((u>>7)<<10))<<n)

def packet():
    src=study/'signed/atlas/partition1.csv'
    assert sha256(src.read_bytes()).hexdigest()=='b69e3d999544d48bc18b202231842afa1ebbffd2150b0ee0c89b5ee078fea5bb'
    with src.open() as f:rows=[tuple(map(int,r[:4])) for r in list(csv.reader(f))[1:]]
    assert len(rows)==4382 and sum(x[-1] for x in rows)==150528
    assert rows[:286]==[(i,0,1 if i<269 else -1,512) for i in range(286)]
    words=[raw(q,A) for A in range(8) for q in range(512)]
    assert len(set(words))==4096
    for i,x in enumerate(words):
        A,q=divmod(i,512)
        assert rows[286+i]==(286+A,q,(-1)**bit(dual(c)&x),1)
        assert ((x^(x>>3)^(x>>6))&7)==A
    block=[c,512,512^1024,1<<(10+n),512^64,1<<(6+n)]
    assert all(bit(dual(x)&y)==B(1<<i,1<<j)
               for i,x in enumerate(block) for j,y in enumerate(block))
    assert [words[A*512+q] for A in range(2) for q in (0,1,128,129)]==[
        c^(block[1]*(i&1))^(block[2]*(i>>1&1))^(block[4]*(i>>2)) for i in range(8)]
    offsets=[]
    for name in ['install','design']:
        label=json.loads((study/'prepare'/(name+'.json')).read_text())
        assert sorted(label['phase'])==list(range(512))
        for v in label['private']:
            x=int(v,16)
            assert 0<=x<1<<255
            offsets.append(t^((x&((1<<254)-1))<<12)^(h*(x>>254)))
    assert len(offsets)==1024
    for j in range(3):
        d=(1<<(6+j))^512
        assert all(bit(dual(d)&x)==0 for x in words)
        for u in range(1,512):
            a=mask(u)
            b=a^d
            A,B_=dual(a),dual(b)
            assert bit(A&d)==0
            # Inactive flats have active summand zero. Both calls miss.
            assert 0^(a*bit(0&A))^(b*bit(0&B_))==0
            assert all(bit(A&x)==bit(B_&x)==0 for x in offsets)
            targets=[]
            for q in range(512):
                hit=bit(q&u)
                step=hit<<(9+j)
                targets.append(step)
                assert bit(A&words[q])==hit
            assert targets.count(0)==256
            for i,x in enumerate(words):
                mid=x^(bit(A&x)*a)
                final=mid^(bit(B_&mid)*b)
                assert final==words[i^targets[i&511]]
    print('4382 words | 286 flats fixed | 3 x 511 commands |',4096*3*511,'active executions')
    print('All 1024 private offsets silent on both steps of every command')
    print('Packet sign, raw bit seven and XOR actions checked on the embedded eight-word section')

def replay(native=None):
    if native is not None:
        for name,(cols,states) in examples().items():
            val=native[name]
            assert {k:v for k,v in val.items() if isinstance(v,list)}==cols
            assert {k:v['coord'] for k,v in val.items() if isinstance(v,dict) and 'coord' in v}==states
        print('Every native read and named profile agrees with independent bit arithmetic')
    else: examples()
    graph()
    packet()
    print('PASS')
if __name__=='__main__':replay()
