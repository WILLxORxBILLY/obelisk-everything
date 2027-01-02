"""Recover native actions, synthesize antipodal pairings, and price the private relabeller."""
from pathlib import Path
exec(Path('../../descent/native.py').read_text().split('def nest(m)')[0])
exec('def panel'+Path('../../reset/native.py').read_text().split('def panel')[1].split('pin8=')[0])
from collections import Counter
from itertools import combinations,product
V=range(16)
profiles=[]
pin='b6a95ced10dd240c1ce4735b5e99ed24b8b96f46:new/master-unification/returning/data/'
for chart in 'EU':
    name='Effect'+chart
    src=Path('../../returning/data/'+name+'.obl').read_text()
    assert src==sp.check_output(['git','show',pin+name+'.obl']).decode()
    issued=test(name,src)
    stock=set([1<<i for i in range(8)]+[issued[n]['coord'] for n in issued if n.startswith('made')])
    profiles.append({x:sum(issued[f'effect{j}'][x]<<j for j in range(4)) for x in stock})
assert set(profiles[0])==set(profiles[1])
act={0:[]}
for k in (1,2):
    for w in product(sorted(stock),repeat=k):
        e,u=[functools.reduce(int.__xor__,[h[a] for a in w]) for h in profiles]
        if e==u:act.setdefault(e,list(w))
assert set(act)==set(V)
A=sorted(x for x in V if len(act[x])==1)
B=sorted(set(V)-{0}-set(A))
print('translation : shortest common products',act)
def bit(p,i):return p>>i&1
def side(p,i):return [j for j in V if bit(p,i)==bit(p,j)]
def panel_min(p,S):
    cand={x:sum((bit(p,i)^bit(p,i^x))<<i for i in V) for x in S}
    for n in range(1,4):
        for a in combinations(S,n):
            if functools.reduce(int.__or__,[cand[x] for x in a])!=65535:continue
            # The first cover gives a lower bound. A matching from a cover of
            # the same size gives the upper bound.
            if 'lb' not in locals():lb=n
            M={}
            def augment(i,seen):
                for x in a:
                    j=i^x
                    if j in seen or bit(p,j):continue
                    seen.add(j)
                    if j not in M or augment(M[j],seen):
                        M[j]=i
                        return True
                return False
            if not all(augment(i,set()) for i in V if bit(p,i)):continue
            pi=dict(M);pi.update({v:k for k,v in M.items()})
            assert n==lb and len(pi)==16
            assert all(pi[pi[i]]==i and bit(p,pi[i])!=bit(p,i) and i^pi[i] in a for i in V)
            return a,[pi[i] for i in V]
    raise AssertionError
counts=Counter();allcost=Counter();vol=Counter();wits={}
for tail in combinations(range(1,16),7):
    mask=1+sum(1<<x for x in tail)
    x,pi=panel_min(mask,A)
    u,_=panel_min(mask,range(1,16))
    counts[len(x)]+=1;allcost[len(u)]+=1
    paid=sum(len(act[i^j]) for i in V for j in side(mask,i))
    vol[paid]+=1
    wits.setdefault(len(x),dict(mask=mask,actions=x,pair=pi))
assert counts=={1:1035,2:5160,3:240} and allcost=={1:1395,2:5040}
print('6435 balanced cuts. one-grade palette',dict(counts),'two-grade palette',dict(allcost))
print('sum of action lengths over 128 ordered pairs',dict(vol))
assert min(vol)==128 and max(vol)==192 and vol[128]==2
# Reissue the hardest matching. First ask what jointly suffices, blind.
p=wits[3]['mask']
pi=wits[3]['pair']
pairs=list(product(V,repeat=2))
src='model Palette { case 17 }\nread live = '+line([0]+[1]*16)+'\n'
src+='read raw = '+line([0]+[bit(p,i) for i in V])+'\n'
for x in A:
    src+=f'read u{x} = '+line([0]+[bit(p,i^x) for i in V])+'\n'
    src+=f'read hit{x} = other(raw,u{x})\n'
for a in [*combinations(A,1),*combinations(A,2),wits[3]['actions']]:
    src+='prove covers('+line('hit'+str(x) for x in a)+',live)\n'
src+='prove force(hit2,0,live,"free")\n'
out,js=panel('Palette',src)
assert [j['satisfied'] for j in js]==[False]*55+[True]*2
print('hard cut',p,wits[3]['actions'],'least missed labels by pair', [j['evidence']['collision'][1]-1 for j in js[10:-2]])
# Issue the conditional action on all ordered group observations.
src='model Pair { case 256 }\n'
for j in (0,1):
    src+=f'read group{j} = '+line(bit(p,y[j]) for y in pairs)+'\n'
src+='read apart = other(group0,group1)\nread one = '+line([1]*256)+'\nread same = other(one,apart)\n'
src+='prove force(group1,0,same,"free")\nprove covers([group0,group1],same)\n'
for j in range(4):
    src+=f'read before{j} = '+line(bit(k,j) for i,k in pairs)+'\n'
    src+=f'read delta{j} = '+line(bit(k^pi[k],j) for i,k in pairs)+'\n'
    src+=f'read move{j} = change(same,delta{j})\nread after{j} = other(before{j},move{j})\n'
    src+=f'prove covers([same,before{j},delta{j}],after{j})\n'
v=test('Pair',src)
for i in V:
    row=[sum(v[f'after{j}'][16*i+k]<<j for j in range(4)) for k in V]
    assert Counter(row)==Counter({s:2 for s in V if bit(p,i)!=bit(p,s)})
    assert sum(v['same'][16*i:16*i+16])==8
# Private within-group target using three earlier fresh bits. Reachability is
# tested on the action components in both signed charts, on all 128 requests.
cases=list(product(V,range(8)))
target=[side(p,i)[r] for i,r in cases]
src='model Hide { case 128 }\n'
src+='read tag = '+line(bit(p,i) for i,r in cases)+'\nread wanted = '+line(target)+'\n'
for j in range(3):src+=f'read b{j} = '+line(bit(r,j) for i,r in cases)+'\n'
src+='prove covers([tag,b0,b1,b2],wanted)\n'
for j in range(3):src+='prove covers('+line(['tag']+['b'+str(i) for i in range(3) if i!=j])+',wanted)\n'
for j in range(4):
    src+=f'read y{j} = '+line(bit(i,j) for i,r in cases)+'\n'
    for chart,h in zip('EU',profiles):
        for k in range(2):
            src+=f'read a{chart}{j}k{k} = '+line(bit(h[w[k]],j) if k<len(w) else 0 for w in (act[i^u] for (i,r),u in zip(cases,target)))+'\n'
        src+=f'read z{chart}{j} = other(y{j},other(a{chart}{j}k0,a{chart}{j}k1))\n'
for chart in 'EU':src+='prove covers('+line('z'+chart+str(j) for j in range(4))+',wanted)\n'
r,js=panel('Hide',src)
assert [x['satisfied'] for x in js]==[True]+[False]*3+[True]*2
for chart in 'EU':
    assert [sum(r[f'z{chart}{j}'][i]<<j for j in range(4)) for i in range(128)]==target
print('pair and independent hidden controller in E/U PASS')
save('witnesses',dict(palette=act,examples=wits,usage=vol))
save('receipts',receipts)
