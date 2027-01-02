"""Construct both a pure rotation code and a full orbit with the same original success bit."""
from pathlib import Path
import sys,math,itertools,json,collections
sys.path.insert(0,str(Path(__file__).resolve().parent))
from contour import *
from bill import trans,cost,packed
def rot(x):return (x>>1)|((x&1)<<14)
def cycle(x):
    a=[x];y=rot(x)
    while y!=x:a.append(y);y=rot(y)
    return a
def bound(k):
    n=len(S);total=0;profile=[]
    for j in range(k+1):
        b=min(n,math.comb(k,j));n-=b;total+=b*j;profile.append(b)
        if n==0:break
    return total,profile
def build():
    rings={}
    for x in range(1<<15):
        if x.bit_count()>5:continue
        a=cycle(x)
        if min(a)==x:rings[x]=a
    owner={v:x for x,a in rings.items()for v in a}
    group=lambda w,n:[x for x,v in rings.items()if len(v)==n and x.bit_count()==w]
    def below(x):return {owner[x^(1<<i)]for i in range(15)if x>>i&1}
    anchor,=group(5,3)
    lower=set(group(1,15)+group(2,15)+group(3,15))
    fourth=sorted(below(anchor))+[x for x in group(4,15) if x not in below(anchor)]
    left=lower|set(fourth[:71])
    fifth=[x for x in group(5,15)if below(x)&left]
    selected=left|set(fifth[:14])|{anchor}
    assert collections.Counter((len(rings[x]),x.bit_count())for x in selected)=={(15,1):1,(15,2):7,(15,3):30,(15,4):71,(15,5):14,(3,5):1}
    labels=sorted(v for x in selected for v in rings[x])
    assert len(labels)==len(S) and sum(v&1 for v in labels)==sum(map(bit,S))
    # Merge disjoint directed cycles by swapping successors with common next 14 visible bits.
    parent={x:x for x in selected}
    def root(x):
        while x!=parent[x]:x=parent[x]
        return x
    links=[]
    for v in labels:
        if v%2 or owner.get(v+1)not in parent:continue
        a,b=root(owner[v]),root(owner[v+1])
        if a!=b:parent[b]=a;links.append(v//2)
    assert len(links)==len(selected)-1==123
    return labels,links
def bind(labels):
    return {v:k for b in (0,1)for v,k in zip([v for v in labels if v%2==b],[k for k in S if bit(k)==b],strict=True)}
def successor(x,L):return rot(x)^((int((x>>1)in L))<<14)
def perm(labels,L):
    A=bind(labels)
    p=list(range(8192))
    for v in labels:p[A[v]]=A[successor(v,L)]
    return p
def runs(p):
    seen=set();ans=[]
    for i in S:
        if i in seen:continue
        j=i;a=[]
        while j not in seen:a.append(j);seen.add(j);j=p[j]
        assert j==i;ans.append(a)
    return ans
def assess(labels,L):
    A=bind(labels);p=perm(labels,L);wc=collections.Counter()
    for v in labels:
        x=A[v];w=0
        for j in range(15):w|=bit(x)<<j;x=p[x]
        assert w==v
        wc[w&16383]+=1
    assert len(set(p))==8192
    cyc=runs(p)
    print('swaps',len(L),'cycles',dict(collections.Counter(map(len,cyc))),'prefix14 classes',len(wc),'prefix15',len(labels))
    return p,cyc
def main():
    for k in [14,15]:print(k,bound(k),k*460)
    labels,L=build()
    p,c=assess(labels,set())
    p,c=assess(labels,set(L));assert len(c)==1
    # Compile raw packet motion. Do not preassign any hidden state to the acquisition reader.
    # Balanced packets require no loading map here. Each swap program acts on actual raw addresses.
    hist=collections.Counter()
    for a in c:
        for t in a[1:]:hist.update(trans(a[0],t,13))
    from bill import letters
    size=sum(hist.values());l=sum(v*letters(g)for g,v in hist.items())
    print('full-cycle raw motion gates',size,'letters',l,'distinct gates',len(hist))
    from bill import meter
    joint=l+cost(meter())['letters']
    print('full-cycle with meter',joint,'sites',joint+23,'turns for 15 out and back',30*3*joint*(joint+22))
    # Lower-cost cyclic rendering under a different input representation.
    # 15 packet bits, loaded from a public codebook. Swapping adjacent bits left-to-right.
    roll=[(a,b)for i in range(14)for a,b in [(i,i+1),(i+1,i),(i,i+1)]]
    assert all(functools_roll(roll,x)==rot(x)for x in labels)
    from engine import program
    length=len(program(15,roll));print('coded rotation',len(roll),'gates',length,'letters',length+13,'sites',3*length*(length+12),'turns per rotation')
    # Reversible partial streaming decoder, minimum states for all prefixes at each known depth.
    profiles=[len({x&((1<<h)-1)for x in labels})for h in range(16)]
    print('prefix counts',profiles)
    s=json.dumps(dict(links=L,code=bind(labels),prefix=profiles,tour=c[0]),separators=(',',':'))+'\n'
    if '--write'in sys.argv:Path('code.json').write_text(s)
    assert Path('code.json').read_text()==s
def functools_roll(roll,x):
    for a,b in roll:x^=(x>>a&1)<<b
    return x
if __name__=='__main__':main()
