"""Check the active and flat event masks directly on the original 4,382 inputs."""
from pathlib import Path
from collections import Counter
from fractions import Fraction as Q
from itertools import product
import hashlib,csv

if not __debug__: raise RuntimeError("assertions required")
study=Path(__file__).resolve().parents[2]
samples=("Receipt",)
def load(name,digest):
    raw=(study/name).read_bytes()
    assert hashlib.sha256(raw).hexdigest()==digest
    return raw.decode().strip()
def rows():
    raw=load("signed/atlas/partition1.csv","b69e3d999544d48bc18b202231842afa1ebbffd2150b0ee0c89b5ee078fea5bb")
    data=[tuple(map(int,x[:4]))for x in list(csv.reader(raw.splitlines()))[1:]]
    s=list(map(int,load("cycle/winner.txt","940fa34b84d2bba77faed1aad98008f34def1240d54e73c8dfa8d3f15422b65c")))
    assert len(s)==512 and set(s)=={0,1}
    phases=[sum(s[(i+j)%512]<<j for j in range(9)) for i in range(512)]
    assert sorted(phases)==list(range(512))
    assert len(data)==4382 and sum(r[3]for r in data)==150528
    assert data[:286]==[(i,0,1 if i<269 else -1,512) for i in range(286)]
    for a in range(8):
        for j,t in enumerate(phases):
            assert data[286+512*a+t]==(286+a,t,1-2*s[j],1)
    h=[sum(s[(i+j)%512] for j in (0,4,6,10))%2 for i in range(512)]
    assert sum(h)==256 and all(h!=h[t:]+h[:t] for t in range(1,512))
    return data,phases,h

def replay(native=None):
    data,phases,h=rows()
    chart={}
    def add(labels,items):
        for k,row in zip(labels.split(),zip(*items),strict=True):
            chart[k]=list(map(int,row))

    def B(a,b): return (a&1)*(b>>1)^(a>>1)*(b&1)
    def T(a,b): return b^(a*B(a,b))
    turns=[]
    for actor in (1,2):
        new=T(actor,3)
        back=T(actor,new)
        reader=T(actor,1)
        assert back==3 and B(reader,new)==1
        turns.append((B(1,actor),B(3,actor),B(1,3),B(1,new),B(reader,new),
                      B(1,reader),B(1,back),B(2,back),0))
    add("selected accepted initial fixed carried basis backa backb zero",turns)
    print("Both turns effective, back exact. Carried and fixed",chart['carried'],chart['fixed'])

    # Read the installed chronological trace in raw CSV order.
    clock={raw:i for i,raw in enumerate(phases)}
    def minus(r,j):
        return int(r[2]<0) if r[0]<286 else h[(clock[r[1]]+j)%512]
    active=data[286:]
    cube=Counter(((r[0]-286)&1,minus(r,0),minus(r,2)) for r in active)
    assert len(cube)==8 and set(cube.values())=={512}
    add("secret pad spare linked soloreply tworeads none",
        [(x,u,v,x^u,x^v,x,0) for x,u,v in sorted(cube)])
    def residual(m):
        # Expected remaining sign variance given the key.
        z=Counter(key for key,y in m)
        c=Counter(m)
        return sum(Q(4*c[k,0]*c[k,1],n*len(m)) for k,n in z.items())
    readings=[]
    for j in range(512):
        mismatch=sum(h[i]!=h[(i+j)%512] for i in range(512))
        obs=[((minus(r,0),((r[0]-286)&1)^minus(r,j)),(r[0]-286)&1) for r in active]
        e=Q(mismatch,512)
        assert residual(obs)==4*e*(1-e)
        readings.append(mismatch)
    assert readings[:3]==[0,248,256]
    assert readings.count(256)==159 and [j for j,n in enumerate(readings) if n==298]==[133,379]
    print("All active reply pairs. Eight counts",sorted(cube.values()),"independent offsets",readings.count(256))

    a0=[r for r in active if r[0]==286]
    joint=Counter((minus(r,0),minus(r,1)) for r in a0)
    assert [joint[k] for k in sorted(joint)]==[132,124,124,132]
    panel=[data[0],data[269]]+[next(r for r in a0 if (minus(r,0),minus(r,1))==k) for k in sorted(joint)]
    add("active prior later changed common",
        [(r[0]>=286,minus(r,0),minus(r,1),minus(r,0)^minus(r,1),0) for r in panel])
    print("Representative (name, raw) and counts", [r[:2] for r in panel],[512,512]+[joint[k] for k in sorted(joint)])

    # Original name crossing survives both positive invariant laws.
    ids={(r[0],r[1]):k for k,r in enumerate(data)}
    perms=[list(range(286))+[ids[286+((r[0]-286)^(d*minus(r,0))),phases[(clock[r[1]]+int(d==0))%512]]
                             for r in active] for d in (0,1,2,4)]
    # A+B as a single block (all active addresses) and all outside flats singleton.
    cell=lambda k: -1 if k>=286 or k in (0,269) else k
    for perm in perms:
        assert sorted(perm)==list(range(len(data))) and all(cell(k)==cell(p) for k,p in enumerate(perm))
    for drift in (0,1):
        w=[Q(r[3],150528) for r in data]
        w[0]+=Q(drift,150528)
        w[1]-=Q(drift,150528)
        assert min(w)>0 and sum(w)==1 and all(all(w[i]==w[p] for i,p in enumerate(perm)) for perm in perms)
        b=sum(w[i]*data[i][2] for i in range(286))
        a=sum(w[286:])
        assert b==Q(6,7) and a==Q(4,147) and 3*(a+b*b)**2==64*a
        s=w[0]+w[269]
        beta=(w[0]-w[269])/s
        losses=[s*t/(s+t)*beta**2 for t in (a/8,a)]
        assert all((l>0)==bool(drift) for l in losses)
        print("Invariant law shift",drift,"beta",beta,"one address / all active losses",*losses)
    # Direct residual differences using separate vs united cells, conditioned on the first reply.
    table=[data[0]]*512+[data[269]]*512+a0
    gaps=[]
    for j,d in enumerate(readings):
        united=[(minus(r,0),minus(r,j)) for r in table]
        split=[((minus(r,0),r[0]>=286),minus(r,j)) for r in table]
        gap=residual(united)-residual(split)
        assert gap==Q(2,9)*Q(d,256)**2 and (gap==0)==(j==0)
        gaps.append(gap)
    print("Within B+A0. Lag 1, 2, max, mean, Jensen bound",gaps[1],gaps[2],max(gaps),sum(gaps)/512,Q(2,9)*Q(512,511))
    # All four-reply separators on each constant-answer branch, first delay translated to 0.
    expected=[(j,256,j+256) for j in range(2,256,4)]
    for y in (0,1):
        match=[sum((h[(i+j)%512]==y)<<i for i in range(512)) for j in range(512)]
        fail=[sum((h[(i+j)%512]!=y)<<j for j in range(512)) for i in range(512)]
        covers=[]
        minimum=512
        for j in range(1,511):
            for k in range(j+1,512):
                d=match[0]&match[j]&match[k]
                minimum=min(minimum,d.bit_count())
                possible=(1<<512)-(1<<(k+1))
                while d and possible:
                    bit=d&-d
                    possible&=fail[bit.bit_length()-1]
                    d^=bit
                while possible:
                    bit=possible&-possible
                    covers.append((j,k,bit.bit_length()-1))
                    possible^=bit
        assert minimum==38 and covers==expected
        print("Constant branch",y,"triple survivors >=",minimum,"anchored quadruples",len(covers))
    odd={u:64 for u in product(range(2),repeat=4) if sum(u)%2}
    for triple in expected:
        assert Counter(tuple(minus(r,j) for j in (0,)+triple) for r in a0)==odd
    controls=[(0,)*4,(1,)*4]+sorted(odd)
    add("rowtype lagzero lagtwo opposite lastbit parity empty",
        [(i>=2,*u,sum(u)%2,0) for i,u in enumerate(controls)])
    branch=[(tuple(minus(r,j) for j in (0,2,256)),minus(r,258)) for r in table]
    assert residual(branch)==Q(8,27)
    print("64 odd-parity panels each have eight active counts of 64. Last conditional gap",residual(branch))
    def maskrow(r):
        w=r[1]
        bits=[(w>>j)&1 for j in range(7)]
        l,b,c,d,e,f,g=bits
        prefix=e*(1-f)*(1-g)
        mark=prefix*((1-d)^(d*c*b*l))
        target=int(16<=w%128<=23 or w%128==31)
        assert mark==target
        answer=minus(r,0)
        return (*bits,1,target,answer,prefix,prefix*(1-d),mark,answer^mark,0)
    add("w0 w1 w2 w3 w4 w5 w6 unit target four prefix shortcase mark keptbit nothing",
        [maskrow(r) for r in a0[:128]])
    for address in range(8):
        t=[maskrow(r) for r in active if r[0]==286+address]
        assert Counter((r[9],r[13]) for r in t)=={(0,0):238,(1,1):238,(0,1):18,(1,0):18}
        assert sum(r[11]!=r[12] for r in t)==4
    assert Q(238-18,256)==Q(55,64)
    print("All eight addresses. Four-slide x retained counts 238 18 / 18 238. Absolute bias 55/64")
    if native is not None:
        values=native["Receipt"]
        assert chart=={k:v for k,v in values.items() if isinstance(v,list)}
        print("Native columns matched",len(chart))
    print("PASS")
if __name__=="__main__":replay()
