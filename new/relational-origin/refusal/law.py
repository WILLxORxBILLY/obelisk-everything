"""Refusal at a moving position. All permissions and comparison inputs are explicit."""
import sys,json
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'custody'))
from experiment import *
from collections import deque,Counter

def subsets(mask):
    s=mask
    while True:
        yield s
        if not s:return
        s=(s-1)&mask

def frontier(edges,s):
    return [(i,j) for i,j in edges if ((s>>i)^(s>>j))&1]

def cutcase(v,y,q):
    # The old silent pairs among all sites that y hits.
    g=[x for x,s in v]
    hot=sum(1<<i for i,x in enumerate(g) if B[x][g[y]])
    links=[(i,j) for i,j in combinations(bits(hot),2) if not B[g[i]][g[j]]]
    assert (hot>>q)&1 and (hot>>X)&1 and (min(q,X),max(q,X)) in links
    block=1<<X
    while True:
        larger=block
        for i,j in frontier(links,block):larger|=1<<i|1<<j
        if larger==block:break
        block=larger
    valid=[];limited=[]
    for s in subsets(hot):
        # Direct all-pairs recomputation for every mask, including untouched pairs.
        h=[u^(g[y] if s>>i&1 else 0) for i,u in enumerate(g)]
        rises=[(i,j) for i,j in combinations(range(10),2)
               if not B[g[i]][g[j]] and B[h[i]][h[j]]]
        assert rises==frontier(links,s)
        if s>>X&1:
            if not rises:valid.append(s)
            if not (s>>q&1):limited.append((len(rises),s.bit_count(),s))
    assert block in valid and all(block&s==block for s in valid)
    # Minimize peak concurrent broken obligations in a serial pass over the required block.
    best={0:(0,[])}
    for s in sorted(subsets(block))[1:]:
        k=len(frontier(links,s))
        best[s]=min((max(k,best[s^(1<<i)][0]),best[s^(1<<i)][1]+[i]) for i in bits(s))
    cap,order=best[block]
    assert cap>=1
    return dict(y=y,hit=hot,edges=links,block=block,price=min(limited)[0],
                example=min(limited)[2],peak=cap,order=order)

def census():
    db={}
    for bank in ROSTER:
        ag=[pin(bank)[0].index(x)for x in H];q=ag[-1]
        tally=Counter();series={};price=Counter()
        u=start(bank)
        print(bank,'maximal fixed actor menu excluding W, to any distinct recipient')
        print('  entry refusals', [i for i in range(9) if not row(u)[i] or i in blind(u)])
        print('  all refusals', [i for i in range(9) if not row(u)[i] or not any(B[u[i][0]][z]for z,h in u[:-1])])
        for word0 in WIDE:
            v=start(bank);grades=[a for a,s in v]
            xs=[frame(v)[X]];special=None
            for k,letter in enumerate(word0):
                y=ag[letter]
                if k==4:
                    special=cutcase(v,y,q)
                    old=v[X][0]
                    # Grade 100 has just one possible extra protected neighbor, P4.
                    extra=B[16][H[letter]]
                    assert extra==(letter in (0,3))
                    assert special['price']==1+extra
                    E={frozenset(e) for e in special['edges']}
                    assert {tuple(e-{q})[0] for e in E if q in e}==({X,4} if extra else {X})
                    if extra:
                        path=[q,4,X] if not B[16][old] else [q,4,1,X]
                        assert all(frozenset(e) in E for e in zip(path,path[1:]))
                    assert not B[old][100] and B[old][H[letter]] and B[100][H[letter]]
                v=trace(v,[(y,X)])
                if k==4:
                    new=v[X][0];residual=100^H[letter]
                    assert B[100][new] and not B[residual][new]
                xs.append(frame(v)[X])
            assert xs[-1][0]==128 and xs[-1][1]^xs[0][1]==signs(word0)
            wr=[B[164][x]for x,s in xs]
            up=[k for k in range(1,9) if wr[k]>wr[k-1]]
            down=[k for k in range(1,9) if wr[k]<wr[k-1]]
            assert len(up)==len(down)==3
            for k in down:
                i=H[word0[k-1]]
                assert B[i][xs[k-1][0]] and B[i][xs[k][0]]
                assert not B[164][i^xs[k-1][0]] and B[164][i^xs[k][0]]
            assert wr[0]==wr[-1]==1
            field=letters(word0)
            series[field]=dict(xs=xs,wr=wr,up=up,down=down,strict=word0 in STRICT,**special)
            tally[(wr[4],wr[5])]+=1
            price[(special['block'].bit_count(),special['price'],special['peak'])]+=1
        assert len(series)==44 and sum(x['strict'] for x in series.values())==16
        assert tally=={(0,1):28,(1,0):10,(1,1):6}
        assert all(5 in v['up'] for v in series.values() if v['strict'])
        assert Counter(v['price'] for v in series.values())=={1:22,2:22}
        assert [sorted({v['xs'][4][0] for key,v in series.items() if key[4]==k})for k in 'ABCD']==[
            [128,160,163],[163,196,228],[128,196,199],[160,199,228]]
        assert len(frontier(series['ABCDDCBA']['edges'],128))==6
        entry=row(start(bank))
        assert sum(sum(entry[i] for i in bits(m))%2==0 and (m>>X)&1 for m in range(512))==128
        db[bank]=dict(roots=grades,actors=ag,series=series)
        print(bank,'44/44 middle refusals become hits, transported replies all zero. W rises 3, falls 3 per word')
        print('W transition across hit 5',sorted(tally.items()))
        print('Minimum moving block / cut with grade 100 held / serial peak',sorted(price.items()))
        z=series['ABCDDCBA'];print('Strict mirror',z['xs'][4:6],'block',bits(z['block']),'price',z['price'],'peak',z['peak'])
    save('data.json',json.dumps(db,separators=(',',':'))+'\n')

def reach(g,start,allowed):
    seen={start:[start]};queue=deque([start])
    while queue:
        u=queue.popleft()
        for v in bits(g[u]&allowed):
            if v not in seen:
                seen[v]=seen[u]+[v];queue.append(v)
    return seen

def verify_graphs():
    # Check the distance bound against all one-step rewrites. Test 0,1 without
    # loss of generality by arbitrary relabeling. Include both orientations of every hit.
    for n in range(2,7):
        m=1<<(n*(n-1)//2);allv=(1<<n)-1
        tables=[tuple(gram(n,i))for i in range(m)]
        paths={g:reach(g,0,allv).get(1)for g in tables}
        counts=Counter();cnt=0
        for g in tables:
            p=paths[g];d=len(p)-2 if p else -1
            counts[d]+=1
            if d>0:
                h=list(g)
                for i in reversed(p[1:-1]):h=moved(h,i,1)
                assert h[0]&2
            for i in range(n):
                for j in bits(g[i]):
                    z=tuple(moved(list(g),i,j));q=paths[z];cnt+=1
                    assert bool(p)==bool(q) and (not p or abs(len(p)-len(q))<=1)
                    # A W-row change is exposed by a singleton or the hit product.
                    if g[0]!=z[0]:
                        assert (g[0]>>i)&1
                        for b in bits(g[0]^z[0]):
                            assert g[i]>>b&1 and z[i]>>b&1
                            if not z[0]>>b&1:assert (g[0]>>b)&1
        print(n,'roles',m,'tables',cnt,'directed writes. First-hit costs (-1 disconnected)',sorted(counts.items()))
        if n>5:continue
        # Independent state graph for each static actor menu. Reversible grades make
        # multi-source BFS exact even when intervening actors themselves can move.
        total=0
        for S in subsets(allv&~3):
            hit={g:0 for g in tables if g[0]&2};queue=deque(hit)
            while queue:
                g=queue.popleft()
                for i in bits(S):
                    for j in bits(g[i]):
                        z=tuple(moved(list(g),i,j))
                        if z not in hit:hit[z]=hit[g]+1;queue.append(z)
            for g in tables:
                p=reach(g,0,S|3).get(1)
                assert hit.get(g,-1)==(len(p)-2 if p else -1)
                total+=1
        print('  all internal actor masks, BFS comparisons',total)
        # Components for static actor permissions (0 = W cannot act). Check
        # both safety notions without using the closed-form menu in the BFS.
        tests=0
        for S in subsets(allv&~1):
            pending=set(tables)
            while pending:
                g=pending.pop();group={g};queue=deque([g]);union=g[0]
                while queue:
                    h=queue.popleft()
                    for i in bits(S):
                        for j in bits(h[i]):
                            z=tuple(moved(list(h),i,j))
                            if z in group:continue
                            pending.remove(z);group.add(z);queue.append(z);union|=z[0]
                constant=len({u[0]for u in group})==1
                for u in group:
                    assert (union==u[0])==(not any(i in exposed(u) for i in bits(S)))
                    assert constant==(not any(u[i]&~1 for i in bits(S&u[0])))
                    tests+=1
        print('  static menus, both persistence tests',tests)

if __name__=='__main__':
    census();verify_graphs()
