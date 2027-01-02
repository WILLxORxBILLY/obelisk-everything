"""Smallest number of simultaneous residents for local permission or witness tests."""
from walk import *
@lru_cache(None)
def rooted(A):
    # First two vertices ordered. Sort the remaining vertices by attachment, degree and then by adjacency.
    k=len(A)
    sig=lambda i: (A[i]&3,A[i].bit_count())
    cells=defaultdict(list)
    for i in range(2,k):cells[sig(i)].append(i)
    from itertools import product
    blocks=(permutations(cells[x])for x in sorted(cells))
    def key(p):
        return tuple(sum((A[v]>>p[j]&1)<<j for j in range(i)) for i,v in enumerate(p))
    return min(key((0,1)+sum(p,())) for p in product(*blocks))
def restrict(M,p):return tuple(sum((M[v]>>j&1)<<h for h,j in enumerate(p)) for v in p)
def tests():
    db=json.loads(Path('evidence/atlas.json').read_text())
    for k in range(2,9):
        rows=[];seen=[{},{}]
        for z in db['states']:
            M=tuple(z['gram'])
            for i,j in OFFERS:
                if not M[i]>>j&1:continue
                ok=int((i,j) in legal(M));s={}
                for p in combinations([a for a in R if a not in (i,j)],k-2):
                    c=rooted(restrict(M,(i,j)+p));s[c]=p
                    seen[ok][c]=z['lane']+str(z['level']),fmt([(i,j)]),p
                rows.append((ok,set(s),z['lane']+str(z['level']),i,j))
        mixed=seen[0].keys()&seen[1].keys()
        fails=[r for r in rows if r[0]and r[1]<=mixed]
        print(k,len(mixed),len(fails),len([r for r in rows if r[0]]),[r[2:]for r in fails][:5])
        if k==7:
            print('clash',[(seen[0][i],seen[1][i]) for i in sorted(mixed)][:3])
if __name__=='__main__':tests()
def diamond():
    for n,w in W.items():
        g=opening(n);M=gram(g);i,j=w[0];A=list(maps(M,M))
        es={(p[i],p[j]) for p in A if p[j] not in (i,j) and p[p[i]]==i and p[p[j]]==j}
        assert {e[1]for e in es}==set(R)-{i,j}
        for a,b in es:
            assert a!=j and b!=i and b!=j
            assert step(step(g,a,b),i,j)==step(step(g,i,j),a,b)
            assert act(act(M,a,b),i,j)!=M
        print(n,len(es),fmt(sorted(es)))
        assert len(es)=={'E':12,'U':17,'V':6}[n]
        # Transitivity on the designated orbit and every opening contact covered.
        assert all((M[i]&M[j]).bit_count()==(M[p[i]]&M[p[j]]).bit_count()for p in A)
        assert {(p[i],p[j]) for p in A}=={(a,b)for a,b in legal(M)if (M[a]&M[b]).bit_count()==(M[i]&M[j]).bit_count()}
if __name__=='__main__':diamond()
