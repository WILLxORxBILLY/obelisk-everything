"""Reissue the projected calibration under a separately specified contract."""
import io,runpy,contextlib,sys,json,itertools
from pathlib import Path
with contextlib.redirect_stdout(io.StringIO()):globals().update(runpy.run_path('pullback.py'))
def n(x):return x^lin(D,x)
assert [n(1),n(33),n(8),n(60),n(3),n(51)]==[33,8,60,3,51,0]
def row(x):return [bit(x,1<<i)for i in range(6)]
def orbit(x):
    ans=[]
    while x not in ans:ans.append(x);x=lin(D,x)
    return ans
orbs=[orbit(x) for x in R if min(orbit(x))==x]
assert all(bit(x,51)==bit(lin(D,x),51)for x in R)
for x in R:
    z=x
    for _ in range(5):z=n(z)
    assert z==bit(51,x)*51
    assert n(z)==0
e=[sum(counts[x]*(-1)**bit(51,x) for x in o)for o in orbs]
print('D cycles',orbs,'signed masses',e)
assert len(orbs)==12
def code(I):return [j for j in range(len(e)) if I>>j&1]
# Any output cycle pulls back to a balanced union of whole input cycles.
# Positions on each selected orbit advance by one. Fix the first origin.
T=(1<<len(e))-1
balanced=[i for i in range(1,T+1)if sum(e[j]for j in code(i))==0]
assert len(balanced)==21
choices=[]
for i in balanced:
    S=code(i)
    for m in [1,2,4,8]:
        if any(len(orbs[j])%m for j in S):continue
        for shifts in itertools.product(range(m),repeat=len(S)-1):
            sums=[0]*m
            for j,k in zip(S,(0,)+shifts):
                for l,x in enumerate(orbs[j]):sums[(l+k)%m]+=counts[x]*(-1)**bit(51,x)
            if not any(sums):choices.append((i,m,shifts))
print('Possible balanced output cycles',Counter(m for _,m,_ in choices))
def parts(t):
    if not t:yield [];return
    for I,m,shifts in choices:
        if (I&t)==I and I&(t&-t):
            for p0 in parts(t-I):yield [(I,m,shifts)]+p0
pack=list(parts(T))
print('All balanced descending partitions by #outputs',Counter(sum(m for _,m,_ in p0)for p0 in pack))
print('Nonconstant witnesses',[[code(i)for i,m,sh in pp] for pp in pack if len(pp)>1][:2])
# Peer record identity compared against actual phase multiplicities
uniform=Counter();joint=Counter();clock=Counter()
for v in subs:
    r=dim(v);k=6-r;lbl=groups(v);Fv=4-dim(v&tag)
    cnt=Counter((lbl[x],tags[x])for x in X)
    assert len(cnt)==2**(r+Fv)
    u=all(len({w0 for (j,y),w0 in cnt.items()if j==a})==1 for a in set(lbl))
    if u:uniform[r,Fv]+=1
    for a in set(lbl):
        f=[w0 for (j,y),w0 in cnt.items()if a==j]
        assert len(f)==1<<Fv
        assert sum(t*t for t in f)*(1<<Fv)>=sum(f)**2
    if all(M[z^51]==0 for z in v):
        s1=set(v)
        for t in range(1,9):
            if all(M[z^51]==0 for z in s1):joint[t,r]+=1
            if 51 in s1:
                clock[t,r]+=1;break
            s1.update([a^lin(D,b) for a in s1 for b in s1])
        if r:assert 51 in s1
assert sum(uniform.values())==10
print('10 uniform conditional tag laws by (public rank,hidden tag rank)',sorted(uniform.items()))
print('Still fair after joint readings by (#visits,rank)',sorted(joint.items()))
print('First determined by (#visits,rank)',sorted(clock.items()))
# Refresh the graph before each D, or else the extension can change the result
words={'paper':L,'seven':[759,319,884,832,704,97,82],'best7':[1020,756,97,836,790,268,880],'five':[140,538,553,708,884]}
for name,word in words.items():
    end=[walk(G,x,word)[0]for x in range(1024)]
    assert end[:64]==[lin(D,x)+64*tags[x]for x in R]
    if name=='paper':base=end
    assert all(bit(x,51)==bit(y,51) for x,y in enumerate(end))
    assert end[51]==51 and all(((end[end[x]]&63)==lin(D,lin(D,x)))==(tags[x]==0) for x in R)
    diff=sum(x!=y for x,y in zip(end,base))
    assert diff==(768 if name=='five'else 0)
    bad=sum((end[end[x]]&63)!=lin(D,lin(D,x))for x in X)
    print(name,'full disagreements',diff,'second application differs from D twice on',bad,'phases')
    for x in R:assert walk(G,end[x],word[::-1])[0]==x
for C in [B,H]:
    n0=len(C);axes=[1<<i for i in range(n0)]
    twins=[]
    for V in (axes,[14,13,11,7]+axes[4:]):
        a=reduce(xor,(v for v in V if dot(C,v,7)),0)
        b=reduce(xor,(v for v in V if dot(C,v,7)*dot(C,v,39)),0)
        twins.append([a,b,dot(C,a,b)])
    assert twins==([[59,58,1],[59,48,0]] if n0==6 else [[118,100,1],[118,109,0]])
    print(n0,'origin twin control',twins)
import csv
zr=[]
for pp in pack:
    labels=[None]*64;off=0
    for I,m,shifts in pp:
        for j,k in zip(code(I),(0,)+shifts):
            for l,x in enumerate(orbs[j]):labels[x]=off+(l+k)%m
        off+=m
    assert None not in labels
    assert all(a==b for a,b in partition(labels,51))
    nexts=[labels[lin(D,labels.index(i))]for i in range(off)]
    assert sorted(nexts)==list(range(off))
    assert all(nexts[labels[x]]==labels[lin(D,x)] for x in R)
    zr.append(dict(labels=labels,action=nexts,peak=max(Counter(labels).values()),mass=max(Counter(labels[x]for x in X).values())))
print('Minimum worst X fibre',min(r['peak']for r in zr),'worst phase fibre',min(r['mass']for r in zr))
print('Sample moving record',next(r for r in zr if r['action']!=sorted(r['action'])))
out=json.dumps(dict(orbits=orbs,records=zr,words=words),separators=(',',':'))+'\n'
if '--build' in sys.argv:Path('descent.json').write_text(out)
assert Path('descent.json').read_text()==out
