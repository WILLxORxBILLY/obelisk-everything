"""Rebuild the archived sign and the return contrast on every phase."""
from collections import Counter
from pathlib import Path
from fractions import Fraction as Q
from math import log2
import csv,json
assert __debug__
read=lambda path:json.loads(Path(path+'.json').read_text())
g=read('../gate/centre')
X=read('../marked/data')['X'];mask=lambda m:[(x&m).bit_count()%2 for x in X]
S=[1-2*x for x in mask(51)]
packet=list(csv.DictReader(open('../marked/packet.csv')))
assert len(packet)==4382 and len({r['name']for r in packet})==294
assert Counter((r['original'],r['weight'])for r in packet[:286])=={('1','512'):269,('-1','512'):17}
for k in range(8):
    rows=packet[286+512*k:798+512*k]
    assert [int(r['phase'])for r in rows]==list(range(512))
    assert [int(r['X6'])for r in rows]==X
    assert [int(r['four_slide'])for r in rows]==S
    assert {r['name']for r in rows}=={str(286+k)} and {r['weight']for r in rows}=={'1'}
    raw=[int(r['raw_rank'])for r in rows]
    assert sorted(raw)==list(range(512))
    assert [int(r['original'])for r in rows]==[(-1)**j for j in raw]
    assert all(mask(1<<k)==[r%2 for r in raw[t:]+raw[:t]]for k,t in enumerate((0,4,2,8,6,10)))
assert len({r['leaves']for r in packet[286:]})==4096
import hashlib
from collections import defaultdict
from math import prod,factorial
from functools import reduce
from itertools import combinations
I=range(512)
def chi(x,a):return (-1)**(x&a).bit_count()
def bit(x,a):return int(chi(x,a)<0)
def pair(x,a,b):return bit(x,a)+2*bit(x,b)
Y=read('../fibres/packet');M=Y['panels']['raw'];steps=read('../fibres/native/tests')[1]['steps']
assert X==Y['X'] and S==Y['S']
routes=[];carry=[1]
for i,(x,b)in enumerate(zip(X,S,strict=True)):
    l,r=M['keys'][i];w=Y['pre'][l]+Y['post'][r]
    assert g['words'][M['issued'][i]]==w and g['phases'][i][2]==M['issued'][i]
    assert chi(x,51)==b and l==pair(x,2,1) and (r>>1)==1-bit(x,32)
    j=2
    for c in w:
        old=j;j=steps[ord(c)-65][j];assert j!=old
    assert j==2+int(b<0)
    routes.append(w[:4]+'E'+w[4:]);carry.append(carry[-1]*b)
assert carry[-1]==1 and sum(carry[:-1])==-4 and sum(S)==0 and len(set(routes))==16
assert S[:256]!=S[256:]
print('4382 rows, 294 names. 4096 raw leaves. 16 routes reissued on AC. One sign lap, carry returns with charge -4')
def stats(keys):
    v=defaultdict(lambda:[0,0])
    for key,s in zip(keys,S,strict=True):v[key][int(s<0)]+=1
    counts=list(v.values())
    assert sum(a for a,b in counts)==256 and sum(a+b for a,b in counts)==512
    u=sum(Q(a*b,128*(a+b))for a,b in counts)
    P=prod((a+b)**(a+b)for a,b in counts);T=prod(a**a*b**b for a,b in counts)
    # C = log2(P/T)/512. Certify binary intervals by integer comparison.
    powP=P**128;powT=T**128
    t=(powP//powT).bit_length()-1;assert (powT<<t)<=powP<(powT<<(t+1))
    lo=Q(t,65536);hi=lo+Q(int(powP!=(powT<<t)),65536)
    assert lo<=hi<=1 and u<=hi
    rr=Q(36,49)+Q(4,147)*u
    assert (3*rr**2==64*(rr-Q(36,49)))==(u==1)
    return dict(n=len(counts),mixed=sum(min(x)>0 for x in counts),U=str(u),interval=[str(lo),str(hi)],r2=str(rr))
def H(D):
    t=[0]*len(D[0]);a=[]
    for row in D:
        a.append(tuple(t))
        for j,v in enumerate(row):t[j]+=v
    return a,t
def unit(v,j,n):return [v*int(k==j)for k in range(n)]
def codes(a):
    d={};return [d.setdefault(x,len(d))for x in a]
Q6=[pair(x,3,32)for x in X];Rim=[pair(x,9,36)for x in X]
Undo=[(x&3)+4*bit(x,32)for x in X];join=[q+4*r for q,r in zip(Q6,Rim)]
print('rim labels',sorted(Counter(Rim).items()),'Q labels',sorted(Counter(Q6).items()))
out={}
def task(k,record,increments):
    a,t=H(increments);count=Counter(a)
    opts=dict(F=record,H=a,HF=list(zip(a,record)),B=carry[:-1],HB=list(zip(a,carry)),HBF=list(zip(a,carry,record)))
    report={code:stats(v) for code,v in opts.items() if code in ('F','B') or not any(t)}
    legal=sum(n*n for n in count.values())if not any(t)else 0
    out[k]=dict(F=record,H=a,delta=increments,end=t,stats=report,legal=legal,
        layers=sorted(Counter(count.values()).items())if not any(t)else [],
        permutations=str(prod(factorial(n)for n in count.values())) if not any(t)else '0')
    print(k,'end',t,'arcs',legal)
    for code,d in report.items():
        if code!='B':print(' ',code,d['n'],d['mixed'],d['U'],d['interval'],d['r2'])
for name,F,n in [('scalar',[0]*512,1),('six',Q6,4),('rim',Rim,4),('join',join,16),('undo',Undo,8)]:
    task(name,F,[unit(b,r,n)for b,r in zip(S,F)])
task('both',join,[unit(b,q,4)+unit(b,r,4)for b,q,r in zip(S,Q6,Rim)])
task('centre',Rim,[[chi(x,9),chi(x,36)]for x in X])
task('centreSix',Q6,[[chi(x,9),chi(x,36)]+unit(b,q,4)for x,b,q in zip(X,S,Q6)])
assert [len(set(out[k]['H']))for k in ['scalar','six','rim','both','centre','centreSix']]==[60,444,434,512,17,462]
assert [out[k]['stats']['HF']['U'] for k in ['six','rim','both']]==['1/32','0','0']
assert out['six']['stats']['HBF']['U']=='1/256'
assert out['undo']['stats']['F']['U']=='42671/42840'
assert sorted(out['join']['end'])==sorted([7,-6,2,-3]*4)
assert out['scalar']['stats']['B']['U']=='16382/16383'
basis=[51,48,19,16,58,23,30]
fair=[k for k in range(64)if not sum(chi(x,k)for x in X)]
P={k:[u[0]for u in H([[chi(x,k)]for x in X])[0]]for k in fair}
def sig(js):return list(zip(*(P[j]for j in js)))
assert codes(sig(basis[:4]))==codes(out['six']['H'])
assert codes(sig([51,58,23,30]))==codes(out['rim']['H'])
assert codes(sig(basis))==list(I)
assert codes(sig([9,36]))==codes(out['centre']['H'])
V={}
for k in fair:
    v=bytearray(512*64)
    for i in I:
        for j in range(i):
            if P[k][i]==P[k][j]:v[i*64+(j>>3)]|=1<<(j%8)
    V[k]=int.from_bytes(v,'little')
def zoo(keys,maxd):
    L=[]
    def test(a,b,tail):
        if not b:L.append(a);return
        if len(a)<d:
            for i,j in enumerate(tail):test(a+(j,),b&V[j],tail[i+1:])
    for d in range(1,maxd+1):
        test((),-1,keys)
        if L:break
    assert all(len(set(sig(a)))==512 for a in L)
    print('tests',len(keys),'least separators',L);return L
core=zoo(basis,5);global4=zoo(fair,4)
assert len(fair)==48 and len(core)==6 and all(len(a)==5 for a in core)
assert global4==[(20,23,40,60)]
task('four',[0]*512,[[chi(x,m)for m in global4[0]]for x in X])
assert out['four']['legal']==512
rawSHA=hashlib.sha256(Path('../marked/packet.csv').read_bytes()).hexdigest()
info=dict(rawSHA=rawSHA,X=X,S=S,B=carry[:-1],routes=routes,panels=out,
          protocols=dict(fair=fair,basis=basis,least=core,four=global4))
Path("data.json").write_text(json.dumps(info,separators=(',',':'))+'\n')
