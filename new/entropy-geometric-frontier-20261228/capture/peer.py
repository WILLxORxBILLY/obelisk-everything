"""Independent register-level site experiment and endpoint-cycle audit."""
from collections import Counter
from fractions import Fraction as Q
from hashlib import sha256
from itertools import product
from pathlib import Path
import csv, json

if not __debug__:
    raise RuntimeError("assertions required")
study=Path(__file__).resolve().parents[1]
def load(name, digest):
    data=(study/name).read_bytes()
    assert sha256(data).hexdigest()==digest
    return data.decode().strip()
data=load("signed/atlas/partition1.csv","b69e3d999544d48bc18b202231842afa1ebbffd2150b0ee0c89b5ee078fea5bb")
rows=[tuple(map(int,row[:4])) for row in list(csv.reader(data.splitlines()))[1:]]
assert len(rows)==4382 and sum(r[3] for r in rows)==150528
init=json.loads(load('prepare/install.json','2502d8e3937b9d3de67f0abf11ef7667f1ba3dbb3cc9dce2b2ce36c77ceeae79'))
s=list(map(int,load('cycle/winner.txt','940fa34b84d2bba77faed1aad98008f34def1240d54e73c8dfa8d3f15422b65c')))
words=init['phase']
assert words==[sum(s[(i+k)%512]<<k for k in range(9))for i in range(512)]
assert sorted(words)==list(range(512))
seq=[sum(s[(i+k)%512] for k in (0,4,6,10))%2 for i in range(512)]
def bit(i):return i.bit_count()%2
def listener(i):return 1<<(266+i)
hub,H,T=(1<<j for j in range(532,535))
F=sum(listener(i) for i in (1,3,5,11,13))
def state(i,k):
    q=words[i];v=int(init['private'][i],16)
    w=((q>>1)&63)^((q>>7)<<10)
    w^=((k^w^(w>>3))&7)<<6
    w^=(bit(w)^(q&1))<<9
    return (hub|w|T|((v&((1<<254)-1))<<12)|(H*(v>>254)))<<8
def dual(x):
    y=x>>8;L=(1<<266)-1
    a=((y&L)<<266)^((y>>266)&L)^(hub*bit(y&4095))^(4095*bit(y&hub))^(H*bit(y&T))^(T*bit(y&H))
    return (a<<8)^((x&85)<<1)^((x&170)>>1)
def turn(p,y):return y^(p*bit(dual(p)&y))
def registers(coin=False,full=False):
    # Slots hold profiles. Commands refer only to installed slot addresses.
    base={'x':0,'one':1,'two':2,'e':64,'f':128,'h':192,'t0':26,'t1':27}
    if coin:base['coin']=0
    ops=[];sold=[]
    def gate(a,r,t=0):
        assert a!=r and a in base and r in base
        ops.append((t,a,r))
    def blank(j):
        assert j not in base
        sold.append(j);base[j]=0
    def add(j,a,b):
        blank(j);gate(a,j);gate(b,j)
    def mul(j,a,b):
        blank(j)
        gate("h",b,1);gate(b,j);gate(a,b,1);gate(b,j);gate(a,b,1);gate("h",b,1)
    for i,r in enumerate([hub]+[listener(j) for j in range(6)]+[F,1<<9]):
        y='w'+str(i)
        blank(y)
        for l in [0,1]:
            p='p'+str(2*i+l);base[p]=(r<<8)^(l<<6)
            gate(p,'x',1);gate('x',y);gate(p,'x',1)
    add('n5','e','w5');add('n6','e','w6');add('n3','e','w3')
    mul('b1','w0','w1');mul('b2','w2','w3');mul('b3','b1','b2')
    add('b4','n3','b3')
    mul('b5','b4','w4');mul('b6','n5','n6');mul('mask','b5','b6')
    C='coin' if coin else 'mask'
    add('Z','w7',C);add('u','one',C);add('v','u','f');add('left','w8','Z')
    for j,m in [('g0','left'),('g1','Z')]:
        blank(j);gate(m,j)
        for p in ['v','h']:
            gate(p,m,1);gate(m,j);gate(p,m,1)
    n=len(ops)
    assert len(sold)==25 and n==120
    if not full:blank('tap')
    for i in range(2):
        t='t'+str(i);g='g'+str(i);r='r'+str(i);blank(r)
        for _ in range(2):
            if full:gate(t,r)
            else:
                gate(t,'tap');gate('tap',r);gate('two','tap',1);gate('tap',r)
                gate('two','tap',1);gate(t,'tap')
            gate(g,t,1)
    ops+=ops[:n][::-1]
    expected=(140,108) if full else (148,120)
    assert (sum(t for t,a,b in ops),sum(1-t for t,a,b in ops))==expected
    return base,ops,n
def execute(program,x,coin=0,tags=0,skip=False,undo=False):
    base,ops,n=program
    R=base.copy();R['x']=x
    if 'coin' in R:R['coin']=coin<<6
    R['t0']^=(tags&1)<<6;R['t1']^=(tags>>1)<<6
    initial=R.copy()
    fired=[]
    for j,(t,a,r) in enumerate(ops):
        if j==n:ctl=[R[p]for p in ('w7','w8','mask','Z','u','g0','g1')]
        y=R[r]
        if r in ['t0','t1'] and skip:continue
        R[r]=turn(R[a],y) if t else y^R[a]
        if r in ['t0','t1'] and y!=R[r]:fired.append((r,R[a]))
    pair=R['r0'],R['r1']
    assert all(R[k]==v for k,v in initial.items()if k not in ('r0','r1'))
    if undo:
        for t,a,r in ops[::-1]:
            R[r]=turn(R[a],R[r]) if t else R[r]^R[a]
        assert R==initial
    return pair,ctl,fired
coarse=registers();full=registers(full=True);coins=registers(coin=True)
ct=[Counter() for _ in range(8)]
for n,(label,q,sign,units) in enumerate(rows):
    if n<286:
        assert (label,q,sign,units)==(n,0,1-2*int(n>=269),512)
        # Flat identity and answer remain on the untouched orthogonal summand.
        (r0,r1),ctl,fired=execute(coarse,0)
        assert r0==r1==0 and not fired
        continue
    k=label-286;i=words.index(q)
    assert n==286+512*k+q and sign==1-2*s[i] and units==1
    x=state(i,k);c=int((q%128^23)<9);b=seq[i];z=b^c;u=1+64*c
    R,ctl,fired=execute(coarse,x,tags=k%4)
    assert R==(2*(1-z),2*z) and fired==[('t'+str(z),u)]*2
    assert ctl==[64*b,64,64*c,64*z,u,(1-z)*u,z*u]
    assert turn(R[z],1)==3 and turn(R[1-z],1)==1
    ct[k][b,z]+=1
    if k==0:
        for c1 in [0,1]:
            Qr,_,_=execute(coins,x,c1)
            assert Qr==(2*(1-(b^c1)),2*(b^c1))
        rr,_,_=execute(full,x)
        assert rr==((1-z)*u,z*u)
        assert (z^(max(rr)>>6))==b
assert all([ct[k][x,y]for x,y in product(range(2),repeat=2)]==[238,18,18,238]for k in range(8))
for c,b,t in product(range(2),range(2),range(4)):
    i=next(i for i,w in enumerate(words)if int((w%128^23)<9)==c and seq[i]==b)
    x=state(i,0);z=b^c;u=1+64*c;y=26+z+64*(t>>z&1)
    R,_,_=execute(coarse,x,tags=t,undo=True)
    rr,_,_=execute(full,x,tags=t,undo=True)
    absent,_,hits=execute(coarse,x,tags=t,skip=True)
    assert R[z]==2 and rr[z]==u and absent==(0,0) and not hits
    assert bit(dual(2)&y)==bit(dual(turn(u,2))&turn(u,y))
    assert bit(dual(2)&y)!=bit(dual(2)&turn(u,y))
    assert turn(u,turn(u,y))==y
print('Original 4382 rows. Coarse site 148 turns + 120 sums. Actor-site 140 turns + 108 sums.')
print('Eight 238/18/18/238 tables. All 512 paired coin alternatives. Both private tags. Skip, undo and carried controls.')


# Endpoint centering and balanced replication. The permanent calculation uses
# genuine distinct-column quadratic matchings of the centered signed table.
def audit(table):
    cols=sorted({j for _,j in table})
    N=sum(table.values());P=Q(sum(v for (b,j),v in table.items()if not b),N)
    m=2*P-1
    masses=[];delta=[];G=Q(0);U=Q(0)
    for j in cols:
        a=table.get((0,j),0);b=table.get((1,j),0);n=a+b
        p=Q(n,N);u=Q(a-b,n)
        masses.append(p);delta.append(Q(a,N)-p*P)
        G+=p*(u-m)**2;U+=p*(1-u*u)
    assert sum(delta)==0 and G==1-m*m-U
    assert G==4*sum(v*v/p for v,p in zip(delta,masses))
    # Replicate to N equal pieces. For each minor per = -2*d_i*d_j.
    S=Q(0);total=Q(0)
    for a,p in zip(delta,masses):
        n=int(N*p);v=a/n
        S-=2*total*v*n+n*(n-1)*v*v
        total+=a
    assert 4*N*S==G
    if len(cols)==2:
        per=delta[0]**2+delta[1]**2
        assert G==2*per/(masses[0]*masses[1])
    return delta,G
d,G=audit(ct[0])
assert d==[Q(55,256),-Q(55,256)] and G==Q(3025,4096)
assert 2*d[0]**2==Q(3025,32768)
print('Masked sign. Oriented cycle',d[0],'bigon coefficient',2*d[0]**2,'variance acquired',G,'packet drop',G*Q(4,147))
for j in range(512):
    # Audit actual four-slide lag j, and its join with the retained site.
    lag=[seq[(i+j)%512] for i in range(512)]
    Z=[seq[i]^int((words[i]%128^23)<9) for i in range(512)]
    d,G=audit(Counter(zip(seq,lag)))
    assert G==Q(sum(1 if x==y else -1 for x,y in zip(seq,lag)),512)**2
    _,joint=audit(Counter(zip(seq,[2*v+z for v,z in zip(lag,Z)])))
    assert joint>=G and joint>=Q(3025,4096)
def cover(a,b):
    return audit({(0,0):a,(1,0):b,(0,1):256-a,(1,1):256-b})
assert cover(192,64)==([Q(1,8),-Q(1,8)],Q(1,4))
assert cover(128,0)==([Q(1,8),-Q(1,8)],Q(1,3))
print('512 one-lag and joined panels. Same centered cycle 1/8, acquired 1/4 vs 1/3.')
