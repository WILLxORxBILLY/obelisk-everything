"""Authenticate both historical F18 words and synthesize globally periodic lifts."""
import json,csv,sys
from pathlib import Path
from itertools import product
from collections import Counter
from hashlib import sha256
if not __debug__:raise RuntimeError("enable assertions")
study=Path(__file__).resolve().parents[2]
samples=('Lift','Lap')
def load(s,digest):
    b=(study/s).read_bytes()
    assert sha256(b).hexdigest()==digest
    return b.decode()
def add(xs):
    z=0
    for x in xs:z^=x
    return z
def bits(x):
    while x:
        yield (x&-x).bit_length()-1
        x&=x-1
def act(A,x):
    return add(A[i]for i in bits(x))
def compose(A,B):return [act(A,x)for x in B]
def bit(x):return x.bit_count()&1
def piv(rows):
    basis={}
    for j,p in enumerate(rows):
        y=1<<j
        while p:
            k=p.bit_length()
            if k not in basis:
                basis[k]=(p,y)
                break
            a,b=basis[k];p^=a;y^=b
    return basis
def solve(basis,x):
    v=0
    while x:
        a,c=basis[x.bit_length()];x^=a;v^=c
    return v
def shorten():
    # Deterministic certificate search in a preformed symplectic basis.
    # A is the displacement of diag(S,S^-transpose) in X,D coordinates.
    from random import Random
    size=268;mask=(1<<size)-1
    def row(x):return ((x&mask)<<size)^(x>>size)
    A=[(2<<j) if j<264 else 0 for j in range(size)]+[(((1<<j)-1)<<size) if j<=264 else 0 for j in range(size)]
    trial=Random(1)
    out=[]
    assert len(piv(A))==528
    for n in range(528):
        for j in range(32):
            x=trial.getrandbits(536)
            y=act(A,x)
            if bit(row(y)&x):break
        else:raise ValueError("no candidate")
        p=row(y)
        A=[r^((bit(p&r)^((p>>i)&1))*y) for i,r in enumerate(A)]
        out.append(y)
    assert not any(A)
    return out[::-1]
def table(native):
    tabs={}
    for name in samples:
        data={}
        if name=='Lift':
            for u,v,a,b in product(range(2),repeat=4):
                line={'zero':0}
                for frame,L in [('entry',[u,v,a,b]),('post',[u^b,v^a,a,b]),('undo',[u,v,a,b])]:
                    for tag,x in zip('uvab',L):line[frame+tag]=x
                for tag,x in line.items():data.setdefault(tag,[]).append(x)
        else:
            for h,c,j in product(range(2),repeat=3):
                line=dict(odd=j,signal=h,afterlap=h,silent=0,old=c,fixed=c^j*h,paid=j*h,
                          isolated=j,carriedf=j,carriedd=j,carried=c,zero=0)
                for p in 'fdab':line['restored'+p]=0
                for p,x in line.items():data.setdefault(p,[]).append(x)
        if native:
            assert data=={k:v for k,v in native[name].items()if isinstance(v,list)}
            print(name,'all',len(data),'columns agree')
            data=native[name]
        tabs[name]=data
    return tabs['Lift'],tabs['Lap']
def verify(word,S,labels,native):
    L,R=native
    d=word['d'];alt=int(d==266)
    assert d in [266,267] and word['r']==265
    n=2*d+3
    big=n+2*alt
    assert big==537
    mask=(1<<d)-1
    raw=[1<<i for i in range(big)]
    hub,H,T=raw[2*d:2*d+3]
    def form(x):
        return ((x&mask)<<d)^((x>>d)&mask)^((x&hub!=0)*4095)^(bit(x&4095)*hub)^((x&H!=0)*T)^((x&T!=0)*H)^((x&raw[535]!=0)*raw[536]*alt)^((x&raw[536]!=0)*raw[535]*alt)
    def B(x,y):return bit(form(x)&y)
    def turn(x,y):return x^(B(x,y)*y)
    def matrix(actors):
        ops=[(a,form(a))for a in actors]
        def run(x):
            for a,p in ops:
                if bit(x&p):x^=a
            return x
        return [run(x)for x in raw]
    def rank(xs):return len(piv(map(form,xs)))
    def view(A):
        ranks=[]
        for i in range(11):
            r=rank([x^y for x,y in zip(A,raw)])
            ranks.append(r)
            if i==9:lap=A
            if i<10:A=compose(A,A)
        assert A==raw
        return lap,ranks
    A=list(map(lambda x:int(x,16),word['actors']))
    assert len(A)==528-alt
    U=matrix(A)
    lap,ranks=view(U)
    assert ranks[9]==16 and ranks[8]==272
    delta=[x^y for x,y in zip(lap,raw)]
    assert rank(delta)==len(piv(delta))==16 and all(not B(x,t)for x,t in zip(raw,delta))
    N=[x^y for x,y in zip(U,raw)]
    pts=[]
    for j,w in enumerate(word['initial']):
        x=int(w,16)
        row=[]
        for i in range(512):
            q=sum(S[(i+k)%512]<<k for k in range(9))
            assert labels[286+j*512+q]==(286+j,q,1-2*S[i],1)
            assert B(x,hub)==S[i] and (x^(x>>3)^(x>>6))&7==j
            assert x==act(lap,x)
            row.append(x)
            x=act(U,x)
        assert x==row[0]
        pts.append(row)
    assert len(pts)==8 and rank(sum(pts,[]))==268
    Y=[pts[0][0]]
    for i in range(264):Y.append(act(N,Y[-1]))
    assert act(N,Y[-1])==0
    Y.extend(pts[1<<j][0]^Y[0] for j in range(3))
    assert all(act(N,y)==0 for y in Y[265:])
    assert rank(Y)==268 and rank(raw[:n])==n-1
    assert all(B(x,y)==(alt and {i,j}=={0,1})for i,x in enumerate(Y)for j,y in enumerate(Y))
    # Construct isotropic duals, using one extra orthogonal pair only in the alternating case.
    cols=piv(sum(B(x,y)<<j for j,y in enumerate(Y))for x in raw[:n])
    assert len(cols)==268
    D=[Y[1]^raw[535],Y[0]^raw[536]] if alt else []
    for i in range(len(D),268):
        x=solve(cols,1<<i)
        for j in range(2*alt,i):x^=Y[j]*B(D[j],x)
        D.append(x)
    X=Y.copy()
    if alt:
        X[0]^=D[1]^D[2];X[1]^=D[1];X[2]^=D[0]
    assert len(piv([form(x)for x in X+D]))==536
    assert all(B(x,y)==0 and B(D[i],D[j])==0 and B(x,D[j])==(i==j)
               for i,x in enumerate(X)for j,y in enumerate(X))
    # The actual fixed 792 slots. Verify the local native identity on every basis column.
    actors=[];current=raw.copy()
    for i in reversed(range(264)):
        u=X[i+1];v=D[i];a=D[i+1];b=X[i]
        actors.extend([u,v,u^v])
        for j,x in enumerate(current):
            slot=8*B(x,a)+4*B(x,b)+2*B(x,u)+B(x,v)
            pred=x^((L['entryu'][slot]^L['postu'][slot])*u)^((L['entryv'][slot]^L['postv'][slot])*v)
            assert pred==turn(turn(turn(x,u),v),u^v)
            current[j]=pred
    V=matrix(actors)
    assert V==current
    assert all(act(V,x)==act(U,x)for row in pts for x in row)
    assert all(act(V,x)==y for x,y in zip(X,[X[j]^X[j+1]for j in range(264)]+X[264:]))
    short=[act(X+D,t)for t in shorten()]
    assert len(short)==528 and matrix(short)==V
    ret,new=view(V)
    assert new==[2*max(265-2**i,0) for i in range(11)] and ret==raw
    assert rank(raw)==536
    print(word['mode'],'rank(U^(2^j)-I), j=0..10',ranks,'repair',new)
    # Explicitly check the four-slide residue and fresh direction at all starts.
    f=sum(raw[d+i]for i in (1,3,5,11,13))
    residue=f^act(lap,f)
    assert list(bits(residue))==[0,6,9,12,2*d+1]
    a,b=raw[13],raw[d]
    assert [[B(x,y)for x in [f,residue,a,b]]for y in [f,residue,a,b]]==[[0,0,1,0],[0,0,0,1],[1,0,0,0],[0,1,0,0]]
    observations=Counter()
    for row in pts:
        for i,x in enumerate(row):
            h=sum(S[(i+q)%512]for q in (0,4,6,10))%2
            assert not B(residue,x) and h==B(f,x)
            for j,reader in enumerate([f,f^residue]):
                slot=4*h+2*B(b,x)+j
                y=turn(x,reader)
                assert B(b,y)==R['fixed'][slot] and B(turn(b,reader),y)==R['carried'][slot]
                assert B(b,turn(a,reader))==R['isolated'][slot]
                assert turn(y,reader)==x
                observations[slot]+=1
    assert set(observations)==set(range(8))
    # Heights of actual dual readers and the two threshold examples.
    def height(x):
        j=0
        while form(x):
            x=act(N,x);j+=1
            assert j<=528
        return j
    def traceheight(x):
        return 1+max((i for i,y in enumerate(Y[:265])if B(y,x)),default=-1)
    readers=[]
    for name,x in [('chronological',hub),('four-slide',f),('lower',solve(cols,1<<248)),('upper',solve(cols,1<<249))]:
        r=traceheight(x);h=height(x)
        if alt:assert h==r+263
        readers.append(dict(name=name,actor=hex(x),rank=r,height=h,residue=hex(act(delta,x))))
        print(name,r,'height',h)
    assert [r['rank']for r in readers]==[265,259,249,250]
    assert height(hub)==528
    return dict(mode=word['mode'],d=d,ranks=ranks,repair=new,readers=readers,
                residue=list(bits(residue)),observations=[observations[i]for i in range(8)],actors=list(map(hex,actors)),shortest=list(map(hex,short)))
def replay(native=None):
    data=table(native)
    words=json.loads(load('cycle/native/words.json','d487c75e0bf21b5f06f79de00a30e6721fca28e353a77d16d557e998593ff0d8'))
    S=list(map(int,load('cycle/winner.txt','940fa34b84d2bba77faed1aad98008f34def1240d54e73c8dfa8d3f15422b65c').strip()))
    inp=load('signed/atlas/partition1.csv','b69e3d999544d48bc18b202231842afa1ebbffd2150b0ee0c89b5ee078fea5bb')
    labels=[tuple(map(int,r[:4]))for r in list(csv.reader(inp.splitlines()))[1:]]
    assert len(labels)==4382 and labels[:286]==[(i,0,1-2*int(i>=269),512)for i in range(286)]
    assert sum(x[-1]for x in labels)==150528
    out=[verify(w,S,labels,data)for w in words['words']]
    path=Path(__file__).with_name('words.json')
    text=json.dumps(out,separators=(',',':'))+'\n'
    if '--build'in sys.argv:path.write_text(text)
    assert path.read_text()==text
    print('Both original words tested, 4096 active starts each. 286 inert projections. Both 792-turn and 528-turn repairs pass.')
if __name__=='__main__':replay()
