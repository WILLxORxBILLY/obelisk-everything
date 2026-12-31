"""Independent replay from full 535-bit F18 words, with exact original weights."""
from pathlib import Path
from hashlib import sha256,sha1
from collections import Counter,defaultdict
from fractions import Fraction as Q
from itertools import combinations
from codec import encode
import os,json,csv,io
os.chdir(Path(__file__).resolve().parent)
if not __debug__:raise RuntimeError('Enable assertions')
for line in Path('pins.tsv').read_text().splitlines()[1:]:
    file,h,b,rev,path=line.split('\t')
    raw=Path(file).read_bytes()
    assert sha256(raw).hexdigest()==h
    assert sha1(b'blob '+str(len(raw)).encode()+b'\0'+raw).hexdigest()==b
    assert rev=='2b2d9ef66a8a87ebc51878d7e3932691e4f7b202'
print('Three inputs from',rev)
def bit(x):return x.bit_count()%2
def rows(path):
    with open(path,newline='')as f:return list(csv.reader(f))[1:]
info=json.loads(Path('input/words.json').read_bytes())
w,=[v for v in info['words'] if v['mode']=='alternating']
d=w['d']
assert d==266 and len(w['actors'])==527 and len(w['initial'])==8
# 266 leaves and dual listeners. Centre plus private hyperbolic pair.
def dual(x):
    low=(1<<d)-1
    high=x>>(2*d)
    return ((x&low)<<d) ^ ((x>>d)&low) ^ ((high&1)*4095) ^ ((bit(x&4095) | ((high&2)<<1) | ((high&4)>>1))<<(2*d))
word=[(z,dual(z)) for z in map(lambda s:int(s,16),w['actors'])]
assert all(bit(z&r)==0 for z,r in word)
def advance(x,actors):
    for a,m in actors:
        if bit(x&m):x^=a
    return x
back=word[::-1]
starts=[int(n,16) for n in w['initial']]
t=[];leaves=[];hits=[]
for j,x in enumerate(starts):
    states=[]
    for i in range(512):
        states.append(x)
        x=advance(x,word)
    assert x==states[0] and len(set(states))==512
    # Explicitly replay 511 reverse steps, starting at the last tap.
    x=states[-1]
    for b in reversed(states[:-1]):
        x=advance(x,back)
        assert x==b
    public=[a&4095 for a in states]
    assert all(((p^(p>>3)^(p>>6))&7)==j for p in public)
    assert all((a>>d)&((1<<d)-1)==0 and (a>>(2*d))&1 for a in states)
    bits=list(map(bit,public))
    if j==0:t=bits
    assert bits==t and ''.join(map(str,bits))==info['trace']
    leaves.append(public)
assert len({p for a in leaves for p in a})==4096
print('Eight full 535-bit address orbits with 512 distinct states each. Final forward and backward states match.')
print('Per address, cyclic sweep',527*512,'explicit chronological undo',527*1022,'reset at every start',527*512*20,'turns')
def tap(i,offsets):
    return sum(t[(i+j)%512]<<k for k,j in enumerate(offsets))
window=[tap(i,range(9))for i in range(512)]
assert sorted(window)==list(range(512))
table=[]
for i in range(512):
    y=tap(i,[0,4,2,8,6,10,1,3]);x=y&63
    u=sum(bit(x&m)<<k for k,m in enumerate([3,4,8,48]))
    h=bit(x&51)
    assert h==bit(u&9)==(t[i]^t[(i+4)%512]^t[(i+6)%512]^t[(i+10)%512])
    assert bit(x&15)^bit(x&60)==h
    table.append((i,x,y,u,h,t[i],int(u==0)))
f=io.StringIO()
writer=csv.writer(f,lineterminator='\n')
writer.writerow('i x6 x8 tag h s pass6'.split());writer.writerows(table)
assert f.getvalue()==Path('phases.csv').read_text()
old=rows('input/partition1.csv'); marked=rows('input/packet.csv')
expect=[]
for n in range(286):
    s=1 if n<269 else -1
    expect.append([n,0,512,s,'','',s,'','','','',''])
for j in range(8):
    for i,x,y,u,h,s,passed in table:
        p=leaves[j][i]
        assert bit(p)+2*(p&63)+128*(p>>10)==window[i]
        expect.append([286+j,window[i],1,1-2*s,p,i,1-2*h,x,y,u,bit(x&15),bit(x&60)])
assert [[str(a) for a in row] for row in expect]==marked
assert sorted((n,k,s,c)for n,k,c,s,*z in expect)==sorted(tuple(map(int,z[:4])) for z in old)
mass=sum(r[2] for r in expect)
assert mass==150528 and all(Q(sum(r[2]*r[j]for r in expect),mass)==Q(6,7)for j in [3,6])
assert len(expect)==4382
print('All 4382 original words exact. Mass 150528. Either signed mean 6/7. No flat contacts.')
X=[r[1]for r in table];Y=[r[2]for r in table];tags=[r[3]for r in table];h=[r[4]for r in table]
assert (len(set(X)),len(set(Y)),len(set(tags)))==(64,195,16)
assert Counter(zip(h,t))==Counter({(a,b):128 for a in range(2)for b in range(2)})
for n,A in [(6,X),(8,Y)]:
    for v in [1,15,51,60]:
        cells=Counter((bit(x&v),b) for x,b in zip(A,h))
        print(n,'reader',v,'(scalar,h)=00,01,10,11',*(cells[i,j] for i in [0,1]for j in [0,1]))
for m in [14,61]:
    cells=Counter((bit(x&m),b) for x,b in zip(X,h))
    print('Middle E6 mask',m,'(hit,h)=00,01,10,11',*(cells[i,j]for i in [0,1]for j in [0,1]))
damage=Counter((r[6],r[4])for r in table)
assert damage=={(1,0):28,(0,0):228,(0,1):256}
loss=1-sum(Q((damage[p,0]-damage[p,1])**2,(damage[p,0]+damage[p,1])*512)for p in (0,1))
assert loss==Q(114,121)
print('Zero-reader damage isolated trials (pass+,pass-,fail+,fail-) = 28,0,228,256. Normalized area',loss)
assert [r[-1]for r in table[:1]]==[0]
print('Chronological damage from start 0 ends in a first-call refusal. 512 separate trials use 512 independent starts.')
def signed(group,k):
    return sum(1-2*h[(i+k)%512]for i,a in enumerate(tags)if a in group)
def support(m):return tuple(j for j in range(16)if m>>j&1)
def partitions(left,subsets):
    if not left:yield ();return
    for u in subsets:
        if (u&left)==u and u&(left&-left):
            for p in partitions(left^u,subsets):yield (u,)+p
def private(m):return 4*m.bit_count()
def label(q):
    c,b,*z=encode(q)
    return c+2*b
assert len({tuple(encode(x))for x in X})==64
cells=tuple(sum(1<<a for a in set(tags[i]for i,x in enumerate(X)if label(x)==k))for k in range(4))
print('Two-lag optimal cells, counts and signed excess by lag')
for c in cells:
    print(support(c),sum(a in support(c)for a in tags),[signed(support(c),j)for j in range(5)])
legal=list(range(1,65536))
for k in range(5):
    vectors=[signed([i],k)for i in range(16)]
    totals=[0]*65536
    for j in range(1,len(totals)):totals[j]=totals[j&(j-1)]+vectors[(j&-j).bit_length()-1]
    legal=[u for u in legal if totals[u]==0]
    assert len(legal)==[1057,77,3,3,1][k]
    if k<=1:
        assert min(m.bit_count()for m in legal)==[2,4][k]
        assert not any((m&1) and m.bit_count()<4 for m in legal)
        assert all(c in legal for c in cells)
        if k==1:
            sols=list(partitions(65535,[u for u in legal if u.bit_count()<=4]))
            assert len(sols)==1 and set(sols[0])==set(cells)
            assert not any(sum(1<<a for a in range(16)if bit(a&m))in legal for m in range(1,16))
        size=16
    else:
        q=list(partitions(65535,legal))
        size=min(max(map(private,p))for p in q)
        assert size==(48 if k<4 else 64)
    print('tests',k+1,'nonempty balanced tag subsets',len(legal),'minimum private X states',size,'bits',(size-1).bit_length())
print('Expiry and two-change partition certificates checked.')
