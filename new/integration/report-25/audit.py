"""Control programs use direct contextual strings, brute-force partitions and integer arithmetic."""
from inventory import *
from itertools import product,combinations,combinations_with_replacement,permutations
from math import factorial,isqrt,prod
from fractions import Fraction as F
from collections import defaultdict
from compiler import staticB
def game(n,p,cut):
    # Independent ordered-letter incidence. No signed summary in this enumeration.
    words=[]
    def visit(w,unused,read):
        if not sum(unused):
            words.append(w[:cut]+(n,)+w[cut:]);return
        for a in range(n):
            if unused[a] and read[a]:
                u=list(unused);u[a]-=1
                visit(w+(a,),u,[t^(b!=a) for b,t in enumerate(read)])
    visit((),[2]*n,[i<p for i in range(n)])
    def sign(w):
        t=0
        for a in range(n):
            b=[j for j,x in enumerate(w) if x==a]
            t+=sum(v<a for i in b for v in w[i+1:])
        return t%2
    dx=defaultdict(list)
    for w in words:
        z=sign(w)
        for i in range(2*n+2):
            for j in range(i,2*n+2):dx[w[i:j]].append((w[:i],w[j:],z))
    counts=defaultdict(Counter)
    for x,v in dx.items():
        t=tuple(sorted(v));dom=tuple((a,b) for a,b,_ in t)
        counts[dom][tuple(z for a,b,z in t)]+=1
    assert all(len(c)<=2 for c in counts.values())
    big=Counter(tuple(sorted((list(c.values())+[0])[:2],reverse=True))for c in counts.values())
    h,m=census(p,n-p,cut)
    assert h==big and m['external']==sum(len(x[0][0])+len(x[0][1]) for x in counts)
    assert sorted(m['terminal'])==sorted([sum(sign(w)==a for w in words)for a in range(2)])
    return len(dx)
def brute():
    # All subsets of at most 3 double-response support groups. No formula or packet generator.
    cases=0
    for families in combinations_with_replacement([(1,0),(1,1),(2,0),(2,1),(2,2),(3,1)],3):
        rows=[(i,s)for i,pair in enumerate(families)for s,n in enumerate(pair)for _ in range(n)]
        H=len(rows);m=metrics(Counter(families))
        for B in range(4):
            packs=[]
            for mask in range(1,1<<H):
                u=[r for j,r in enumerate(rows)if mask>>j&1]
                if len(set(u))<len(u):continue
                def ok(v,b):
                    return len(v)<=1 or b>0 and any(ok([p for p in v if p[0]!=q],b-1)for q in {a for a,d in v})
                if ok(u,B):packs.append(mask)
            @lru_cache(None)
            def need(mask):
                if not mask:return 0
                return 1+min(need(mask^v) for v in packs if v&mask==v and v&mask&-mask)
            assert need(2**H-1)==K(m,B)
            cases+=1
    return cases
def slotcheck():
    data=json.loads(Path('data/fixture.json').read_text())
    words=data['words'];rows=data['index'];c=json.loads(Path('data/core.json').read_text())
    widths=[]
    for size in range(10):
        good=[]
        for r in combinations(range(9),size):
            if len({(i,j,''.join(w.ljust(9,'.')[k]for k in r)) for (i,j),w in zip(rows,words)})==len(rows):good.append(r)
        widths.append(len(good))
        if size==c['minimum']:assert list(good[0])==c['positions'] or tuple(c['positions'])in good
    assert widths[:4]==[0]*4 and widths[4]==c['optimal']
    byblock={}
    for u in data['groups']:
        a,b=map(len,u['words']);n=a+b
        defect=F(4*a*b,n*n);r=n*n*(1-defect)
        assert r.denominator==1 and isqrt(r.numerator)**2==r
        byblock[str(defect)]=byblock.get(str(defect),0)+1
    tally=0
    for s in data['panels']:
        pairs=set()
        for j,w in enumerate(words):
            r=s['labels'][j];f,tests=s['panels'][r]
            value=tuple((rows[j][1]if rows[j][0]==c else -1) for c in tests)
            assert (r,value)not in pairs
            pairs.add((r,value));tally+=1
    return dict(slots=widths,signDefect=byblock,decoded=tally)
def accuracy():
    # Exact optional error on arbitrary history values via the three capacity inequalities.
    # Compare with direct search over every three-label encoding on a tiny instance.
    vals=[[ [9,5,1],[6] ],[[8,2],[7,1]],[[4],[3]]]
    A=[(i,j,v)for i,pair in enumerate(vals)for j,n in enumerate(pair)for v in n]
    results=[]
    for b in [0,1,2,3]:
        k=3;best=0
        for w in product(range(k),repeat=len(A)-1):
            buckets=[[a for j,a in zip((0,)+w,A) if j==x] for x in range(k)]
            def gain(v,t):
                if not v:return 0
                if t==0:return max(n for i,j,n in v)
                return max(sum(max([n for i,j,n in v if i==x and j==s]+[0])for s in (0,1))+gain([a for a in v if a[0]!=x],t-1)for x in {a[0] for a in v})
            best=max(best,sum(gain(v,b)for v in buckets))
        peak=0
        for mask in range(1<<len(A)):
            z=[p for i,p in enumerate(A)if mask>>i&1]
            M=Counter((i,j) for i,j,n in z)
            if max(M.values(),default=0)>k or len(z)>k*(2*b+1):continue
            if sum(max(M[i,0],M[i,1])for i in range(3))>k*(b+1):continue
            peak=max(peak,sum(v for i,j,v in z))
        assert best==peak;results.append(best)
    return dict(weights=vals,total=sum(n for a,b,n in A),best=results)
def perm():
    count=0
    for n in range(1,6):
        for rep in range(9):
            m=[[1+(i*i+j+i*j+rep*(i+j))%7 for j in range(n)]for i in range(n)]
            Z={():1}
            for d in range(1,n+1):
                for u in combinations(range(n),d):
                    Z[u]=sum(Z[tuple(a for a in u if a!=i)]*m[d-1][i]for i in u)
            diag=prod(m[i][i] for i in range(n))
            prob=prod(F(Z[tuple(range(i))]*m[i][i],Z[tuple(range(i+1))]) for i in range(n))
            assert diag/prob==sum(prod(m[i][a]for i,a in enumerate(v))for v in permutations(range(n)))
            count+=1
    return count
if __name__=='__main__':
    L=[game(n,p,m) for n in range(1,6)for p in range(1,n+1)for m in range(0,2*n+1,2)]
    print('Independent legal games',len(L),sum(L),flush=True)
    checks=dict(games=len(L),factors=sum(L),packs=brute(),audit=slotcheck(),weighted=accuracy(),permanents=perm())
    print(checks);emit('audit',checks)
