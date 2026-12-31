"""Report 36. All labels are attained. Exact finite calculations, no sampler."""
from pathlib import Path
from collections import Counter,defaultdict
import json, csv, sys, itertools
from fractions import Fraction as Q
from functools import reduce
from operator import xor
if not __debug__:raise RuntimeError('use assertions')
def bit(a,b):return (a&b).bit_count()%2
def lin(A,x):return reduce(xor,(v for i,v in enumerate(A)if x>>i&1),0)
def span(A):return {lin(A,i)for i in range(1<<len(A))}
def dot(A,x,y):return bit(lin(A,x),y)
def walk(B,x,A):
    flags=[]
    for a in A:
        t=dot(B,a,x);flags.append(t);x^=a*t
    return x,flags
def stamp(path,rows):
    buf=__import__('io').StringIO()
    csv.writer(buf,lineterminator='\n').writerows(rows)
    if '--build' in sys.argv:Path(path).write_text(buf.getvalue())
    assert Path(path).read_text()==buf.getvalue()
B=[36,20,11,4,2,1];D=[32,16,8,52,10,9];F=[1,1,2,4,8,8];J=[2,1,8,4]
G=B+[a<<6 for a in J];L=[512,832,192,73,125,948,3,515,26,164,1,236,97]
H=[22,41,73,134,97,146,148,104];A=[23,142,178,212];A2=[43,77,113,232]
t=list(map(int,json.loads(Path('../cycle/native/words.json').read_text())['trace']))
N=512
def phases(I):return [sum(t[(i+j)%N]<<k for k,j in enumerate(I))for i in range(N)]
raw=phases(range(9));slots=[0,4,2,8,6,10];X=phases(slots);X8=phases(slots+[1,3])
a=json.loads(Path('../capture/rig.json').read_text());h=a['sign']
assert raw==a['phase'] and sorted(raw)==list(range(N))
assert [bit(51,x) for x in X]==h and sum(h)==sum(t)==256
assert [bit(1,x)for x in X]==t and [bit(4,X[i-2])for i in range(N)]==t
assert [x&63 for x in X8]==X
R=range(64);tags=[lin(F,x) for x in R];counts=Counter(X)
assert len(counts)==64 and len(set(tags))==16
d=Q(6,7);w=Q(4,147);assert d*d+w==Q(16,21) and 64*w==3*(d*d+w)**2
rows=[['name','raw_rank','weight','original','leaves','phase','four_slide','X6','X8','Fx','Dwire_c','lift_c']]
lookup=list(csv.DictReader(open('../signed/atlas/partition1.csv')))
assert len(lookup)==4382 and sum(int(i['count']) for i in lookup)==150528
sites={(int(o['name']),int(o['rank'])):(int(o['count']),int(o['sign']))for o in lookup}
for j in range(286):
    sign=1 if j<269 else -1
    assert sites[j,0]==(512,sign)
    rows.append([j,0,512,sign,'','',sign]+['']*5)
used=set()
for j in range(8):
    for i,k in enumerate(raw):
        x=X[i];p=(k>>1&63)|((k>>7)<<10)
        p|=((j^p^(p>>3))&7)<<6
        p|=((p.bit_count()^k)&1)<<9
        assert (p^p>>3^p>>6)&7==j and (p.bit_count()&1)+2*(p&63)+128*(p>>10)==k
        used.add(p)
        sign=(-1)**t[i]
        assert sites[286+j,k]==(1,sign)
        rows.append([286+j,k,1,sign,p,i,(-1)**h[i],x,X8[i],tags[x],bit(15,x),bit(60,x)])
assert len(used)==4096
for j in (3,6):assert Q(sum(z[2]*z[j]for z in rows[1:]),150528)==d
stamp('packet.csv',rows)
print('Raw signs, counts, addresses and chronological inversion agree on all 4382 words. Total 150528.')
assert [lin(B,1<<i)^lin(D,1<<i)for i in range(6)]==[4,4,3,48,8,8]
for x in R:
    dx=lin(D,x);f=tags[x];gx=walk(G,x,L)[0]
    assert gx==dx+(f<<6) and walk(G,gx,L[::-1])[0]==x
    for y in R:
        z=walk(G,y,L)[0]
        assert dot(G,gx,z)==dot(B,x,y)==dot(B,dx,z&63)^dot(J,f,tags[y])
        assert dot(B,dx,y)==bit(x,y)
assert lin(D,63)==15 and lin(B,63)==60
for r,C,turns,S in [(6,G,L,X),(8,H,A,X8)]:
    b=B if r==6 else H;u=(1<<r)-1;E=[1<<i for i in range(r)]
    assert walk(C,u,turns)[0]&u==lin(D if r==6 else H,u)
    for name,V in [('E',E),('U',[14,13,11,7]+E[4:])]:
        assert all(bit(v,w)==(v==w) for v in V for w in V) and reduce(xor,V)==u
        log=[]
        for x in range(1<<r):
            xx=walk(C,x,turns)[0];yy=walk(C,u,turns)[0];paths=[]
            for form,q,p in [(b,xx&u,yy&u),(C,xx,yy)]:
                total=0;middle=[];c=dot(form,q,p)
                for v in V:
                    end,flags=walk(form,p,[v,q,v])
                    assert walk(form,end,[v,q,v])[0]==p
                    m=c^bit(x,v);middle.append(m)
                    assert flags==[1,m,1^m*bit(x,v)]
                    total^=v*flags[2]
                product=total^u^x*c
                assert product==x
                for z in [1,15,51,60]:
                    reader=walk(C,z,turns)[0]
                    assert dot(form,reader if form==C else reader&u,product)==bit(x,z)
                paths.append((middle,c))
            assert paths[0][1]^paths[1][1]==(bit(51,x) if r==6 else 0)
            log.append(paths)
        for mode in (0,1):assert len({tuple(p[mode][0])for p in log})==1<<r
print('All unit products, 4 readers, each contact, injective middle transcripts and returns at both ranks.')
assert Counter((bit(15,x),bit(60,x)) for x in X)=={p:128 for p in itertools.product(range(2),repeat=2)}
def walsh(A,sz):return [sum(1-2*bit(x,m)for x in A)for m in range(sz)]
M=walsh(X,64);supp={i for i in R if M[i]}
assert supp=={0}|{i for i in R if i&33==33 and i!=51}
print('Signed sums across compressed X',M)
for z in (1,15,51,60):
    print('reader',z,'plus minus by slot',[[sum(bit(x,z)==v and bit(x,51)==b for x in X)for b in (0,1)]for v in (0,1)])
def moments(mask):
    w0=Q(0)
    for e in (0,1):
        p=sum(bit(x,mask)==e for x in X)
        if p:w0+=Q(sum((-1)**bit(x,51) for x in X if bit(x,mask)==e)**2,p*512)
    return 1-w0
for mask in [0,1,15,60,51,61,14,5,41,18]:
    print('mask',mask,'active U',moments(mask),'packet U',w*moments(mask))
W=[sum((1-2*dot(J,tags[x],y))*counts[x] for x in R)for y in range(16)]
nt=[sum(counts[x]for x in R if tags[x]==y)for y in range(16)]
assert sum(m*m for m in W)==16*sum(n*n for n in nt)
print('tag counts',nt,'sums',W,'mean all-character loss',1-Q(sum(n*n for n in nt),512**2))
subs={frozenset([0])}
for b in range(1,64):
    subs.update([v.union({j^b for j in v})for v in subs if b not in v])
assert len(subs)==2825
tag=span([3,4,8,48]);assert tag=={lin(B,y)^lin(D,y)for y in R}
def basis(v):
    ans=[]
    for z in sorted(v):
        if z not in span(ans):ans.append(z)
    return ans
def groups(v):
    bs=basis(v);return [sum(bit(b,x)<<i for i,b in enumerate(bs)) for x in R]
def partition(lbl,target):
    cells=defaultdict(lambda:[0,0])
    for x in R:cells[lbl[x]][bit(x,target)]+=counts[x]
    return list(cells.values())
def dim(v):return len(v).bit_length()-1
infos=[['basis','rank','keeps_raw','keeps_four','keeps_joint','intersection_tag_rank','private_X','private_phases','U_four_over_w','phase_return_512']]
collect=Counter();mins={};safe=[]
for v in sorted(subs,key=lambda v:(len(v),sorted(v))):
    r=dim(v);b=dim(v&tag);lbl=groups(v)
    fr=[]
    for target in (1,51,50):
        cells=partition(lbl,target)
        fair=all(a==b for a,b in cells);fr.append(fair)
        assert fair==all(M[y^target]==0 for y in v)
    if fr[1]:
        safe.append(sorted(v));assert r<=2
        assert len(set(zip(lbl,tags)))==2**(4+r-b)
    cells=partition(lbl,51)
    peak=max(a+b for a,b in cells)
    rec=all(a==b or a*b==0 for a,b in cells)
    m2=sum(Q((a-b)**2,512*(a+b))for a,b in cells)
    infos.append([' '.join(map(str,basis(v))),r,int(fr[0]),int(fr[1]),int(all(fr)),b,64>>r,peak,1-m2,int(rec)])
    assert fr[1]==(v.isdisjoint({51}) and {i for i in v if not(i&33)}=={0})
    for label,ok in zip(('raw','four','each','joint'),(fr[0],fr[1],fr[0]and fr[1],all(fr))):
        if ok:
            collect[label,r]+=1
            key=(label,r)
            mins[key]=min(mins.get(key,(513,[])),(peak,sorted(v)))
    if fr[1] and r==2:collect['overlap',b]+=1
stamp('spaces.csv',infos)
for label in ['raw','four','each','joint','overlap']:
    vals=[collect[label,r]for r in range(7)]
    print(label,vals,'sharp phase return',mins.get((label,max(i for i,n in enumerate(vals)if n))))
assert [collect['overlap',j]for j in range(3)]==[96,132,12]
assert mins['four',2][0]==130 and sorted(Counter(groups([0,1,40,41])[x] for x in X).values())==[126,126,130,130]
assert len(set(zip(tags,groups([0,1,40,41]))))==64
assert [sum(1 for v in safe if len(v)==2**r)for r in range(3)]==[1,47,240]
types=[(-9,9),(-13,13),(-15,15),(1,-1),(-7,3,4),(-13,3,10),(-15,14,1),(-15,14,1),(15,-12,-3),(-12,14,-2),(7,-6,-1),(4,-2,-2)]
book=[None]*64;bins=defaultdict(list)
for x in R:bins[counts[x]*(-1)**bit(51,x)].append(x)
for j,row in enumerate(types*2):
    assert sum(row)==0
    for a in row:book[bins[a].pop()]=j
assert None not in book and max(Counter(book).values())==3
assert max(map(sum,partition(book,51)))==30 and all(a==b for a,b in partition(book,51))
assert -14 not in bins and max(counts.values())==15
print('Nonlinear X-only code achieves minimum 3 inputs and 30 phases per worst balanced cell.')
for target in [1,51]:
    cells=partition(tags,target)
    print('tag sign',target,'active U',sum(Q(4*a*b,512*(a+b)) for a,b in cells),cells)
assert all(not walk(G,x,L)[1][0] for x in R)
assert walk(H,255,A)[1]==[0]*4
prefix=set()
for acts in (A,A2):
    for order in itertools.permutations(acts):
        for k in range(5):prefix.add(order[:k])
        hit=[]
        for x in range(256):
            y,q=walk(H,x,order);assert y==lin(H,x) and all(q)==(x^y==255)
            if all(q):hit.append(x)
        assert len(hit)==16 and 15 in hit
assert len(prefix)==129
print('Rank 8. 48 schedules, 129 prefixes. All-hit domain',hit)
for k in (1,15):print('X',k,'total',walk(H,k,A),walk(H,k,A2))
# A fixed order's accepted prefixes, or full recording of first refusal and recovery.
# Unreturned signal if tag omitted. Echo composition requires full inverse.
bad=[x for x in X if walk(G,lin(D,x),L[::-1])[0]!=x]
print('Deleting aux before inverse fails on',len(bad),'phases. Refusal counts by four-slide sign',Counter(bit(51,x)for x in bad))
print('Rank-eight ingress support',len(set(X8)),'of 256, all-hit first ingress',sum(x in hit for x in X8),'of 512.')
def rankbits(t):
    h=0
    while any(t):h+=1;t=[a^b for a,b in zip(t,t[1:]+t[:1])]
    return h
assert rankbits(t)==265 and rankbits(h)==259
def orders(s):
    out=[]
    for k in range(9):
        m=1<<k
        vals=[sum(1-2*b for b in s[i::m*2])for i in range(m*2)]
        if vals[:m]!=vals[m:]:out.append(m*2)
    return out
assert len(orders(h))==9
print('All nonconstant real shift orders',orders(h),'binary ranks',rankbits(t),rankbits(h))
def cycle(lab):
    losses=[]
    for offset in range(512):
        c=defaultdict(lambda:[0,0])
        for i,x in enumerate(X):c[lab[x]][h[(i+offset)%512]]+=1
        losses.append(str(sum(Q(4*a*b,512*(a+b))for a,b in c.values())))
    return losses
delays={str(k):cycle(groups([0,k])) for k in [1,14,15,51,60,61]}
delays['pair']=cycle(groups([0,1,40,41]));delays['book']=cycle(book)
for k,v in delays.items():
    print('Register',k,'first failed lag',next(i for i,a in enumerate(v)if a!='1'),'balanced lags',v.count('1'))
out=dict(X=X,X8=X8,t=t,h=h,raw=raw,counts=[counts[i]for i in R],M=M,tags=tags,nt=nt,W=W,safe=safe,
    book=book,lag=delays,word=L,B=B,G=G,H=H,A=A,A2=A2,D=D)
data=json.dumps(out,separators=(',',':'))+'\n'
if '--build' in sys.argv:Path('data.json').write_text(data)
assert Path('data.json').read_text()==data
