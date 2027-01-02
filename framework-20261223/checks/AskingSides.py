"""Two conditions on a start, side by side (CHAIN step 438, with the Ellis session's run 94). Agent-written, Jan 2, 2027.
Mine: there is an asking by two acts that comparing can tell: made h, p, q, r, with p other to q and all else silent, and q + h + r made.
Ellis's (`closure/answer/Answer.lean`, `a_record_needs_three_sides`): three made things, silent to each other, each told by comparing from all sums of the others, and one made thing that is other to all three.
All linked starts of 2 to 6 things, up to names, and all trees of 7 and 8. Is it the same starts?
Then two weak places. Rows of links, with two things taken for one when no comparison tells them apart: is there an asking then? And without r, by p' and then the thing that no comparison tells from h + p'? And if only single made things that are silent to all that is held may act: do they still turn over every answer that is no fact?"""
import itertools
from multiprocessing import Pool
def trees(n):
    # all trees on n items up to names, by adding a leaf
    out={():1} if n==0 else None
    def canon(adj):
        n=len(adj); best=None
        def code(v,p): return '('+''.join(sorted(code(u,v) for u in adj[v] if u!=p))+')'
        return min(code(v,-1) for v in range(n))
    cur={canon([[]]):[[]]}
    for m in range(1,n):
        nxt={}
        for adj in cur.values():
            for v in range(m): a=[l[:] for l in adj]+[[v]]; a[v].append(m); nxt.setdefault(canon(a),a)
        cur=nxt
    return list(cur.values())
def look(adj):
    n=len(adj); A=[sum(1<<u for u in l) for l in adj]; N=1<<n
    im=[0]*N
    for x in range(1,N): b=x&-x; im[x]=im[x^b]^A[b.bit_length()-1]
    om=lambda a,b: bin(im[a]&b).count('1')&1
    made={1<<i for i in range(n)}; new=set(made)
    while new:
        add={x^y for x in new for y in made if om(x,y)}-made; made|=add; new=add
    M=sorted(made); sil={x:[y for y in M if y!=x and not om(x,y)] for x in M}; S={x:set(v) for x,v in sil.items()}; ask=good=None
    for h in M:
        for q in sil[h]:
            for r in sil[h]:
                if r!=q and r in S[q] and q^h^r in made:
                    for p in M:
                        if p!=h and p!=r and om(p,q) and p in S[h] and p in S[r]:
                            ask=(h,p,q,r)
                            if im[h^r] and im[p^r] and im[h^p]: good=ask; break
                if good: break
            if good: break
        if good: break
    return good is not None
def ellis(adj):
    n=len(adj); A=[sum(1<<u for u in l) for l in adj]; N=1<<n; im=[0]*N
    for x in range(1,N): b=x&-x; im[x]=im[x^b]^A[b.bit_length()-1]
    om=lambda a,b: bin(im[a]&b).count('1')&1
    made={1<<i for i in range(n)}; new=set(made)
    while new:
        add={x^y for x in new for y in made if om(x,y)}-made; made|=add; new=add
    for c in made:
        L=[a for a in made if om(a,c)]
        for a,b in itertools.combinations(L,2):
            if om(a,b) or im[a]==im[b]: continue
            for d in L:
                if d>b and not om(d,a) and not om(d,b) and im[d] not in (0,im[a],im[b],im[a]^im[b]): return True
    return False
def linked(n):
    P=list(itertools.combinations(range(n),2)); at={p:i for i,p in enumerate(P)}; seen=bytearray(1<<len(P)); M=[[at[tuple(sorted((s[a],s[b])))] for a,b in P] for s in itertools.permutations(range(n))]
    for m in range(1<<len(P)):
        if seen[m]: continue
        on=[i for i in range(len(P)) if m>>i&1]
        for s in M: seen[sum(1<<s[i] for i in on)]=1
        adj=[[] for _ in range(n)]
        for i in on: a,b=P[i]; adj[a].append(b); adj[b].append(a)
        s={0}; t=[0]
        while t:
            for u in adj[t.pop()]:
                if u not in s: s.add(u); t.append(u)
        if len(s)==n: yield adj
def two(adj): return look(adj),ellis(adj)
T=lambda E,n:[[b if a==v else a for a,b in E if v in (a,b)] for v in range(n)]
def setup(adj):
    n=len(adj); A=[sum(1<<u for u in l) for l in adj]; im=[0]*(1<<n)
    for x in range(1,1<<n): b=x&-x; im[x]=im[x^b]^A[b.bit_length()-1]
    made={1<<i for i in range(n)}; new=set(made); om=lambda a,b: bin(im[a]&b).count('1')&1
    while new:
        add={x^y for x in new for y in made if om(x,y)}-made; made|=add; new=add
    return n,im,made,om
# 1. a row of links, meanings only as far as comparing tells: is there an asking then?
def rows(n):
    n,im,made,om=setup(T([(i,i+1) for i in range(n-1)],n)); ims={im[x]:x for x in made}; M=sorted(made); ex=None
    for h,q,r in itertools.permutations(M,3):
        if h<r and not(om(h,q)or om(h,r)or om(q,r)) and im[h^q^r] in ims and im[h^q^r] not in(im[h],im[q],im[r]):
            p=[p for p in M if om(p,q) and not om(p,h) and not om(p,r)]
            if p: ex=(h,p[0],q,r,ims[im[h^q^r]]); break
    return ex
# 2. with H held, and only MADE things that are silent to all of H acting (done twice): is every x outside the sums of H turned over by one of them, or by something held?
def span(l):
    s={0}
    for x in l: s|={a^x for a in s}
    return s
def test(adj):
    n,im,made,om=setup(adj); M=sorted(made); bad=tot=0; ex=None; seen=set()
    def go(H,c):
        nonlocal bad,tot,ex
        s=frozenset(span(H))
        if s in seen: return
        seen.add(s); act=[y for y in M if all(not om(y,h) for h in H)]
        for x in range(1,1<<n):
            if x in s: continue
            tot+=1
            if not any(om(y,x) for y in act): bad+=1; ex=ex or (H,x)
        for i,y in enumerate(c): go(H+[y],[z for z in c[i+1:] if not om(z,y)])
    go([],M); return tot,bad,ex,sum(im[x]==0 for x in range(1,1<<n))
if __name__=='__main__':
    L=[a for n in range(2,7) for a in linked(n)]; Z=[t for n in (7,8) for t in trees(n)]
    with Pool(4) as p: R=p.map(two,L,chunksize=4); S=p.map(two,Z,chunksize=1)
    for name,X in (('linked starts of 2 to 6 things',R),('trees of 7 and 8 things',S)): print(name,':',len(X),'; the two conditions agree in',sum(a==b for a,b in X),'; both hold in',sum(a and b for a,b in X))
    for n in range(3,11): print('row of',n,'links : an asking as far as comparing tells :','none' if not (e:=rows(n)) else 'h, p, q, r, y = '+', '.join('+'.join(str(i+1) for i in range(n) if x>>i&1) for x in e))
    for n in range(3,12):
        full=(1<<n+1)-1; pairs=sorted(1<<a|1<<b for a,b in itertools.combinations(range(n+1),2)); same=lambda u,v: u==v or ((n+1)%2==0 and u^v==full); other=lambda a,b: bin(a&b).count('1')&1; found=None
        for h,p,q in itertools.permutations(pairs,3):
            if other(p,q) and not other(p,h) and not other(q,h):
                y=next((m for m in pairs if same(m,h^q)),None)
                if y is not None and same((p^q^y) if other(p^q,y) else p^q,p^h) and same((h^y) if other(h,y) else h,h): found=(h,p,q,y); break
        print('row of',n,'links,',n+1,'points : h written down without r, as far as comparing tells :',[[i+1 for i in range(n+1) if x>>i&1] for x in found] if found else 'no')
    for nm,a in (('E6',T([(0,1),(1,2),(2,3),(3,4),(2,5)],6)),('row of 4',T([(0,1),(1,2),(2,3)],4)),('row of 6',T([(i,i+1) for i in range(5)],6))): t,b,_,z=test(a); print(nm,': held silent made things and a word that is no sum of them, cases',t,'; not turned over by any single made thing that is silent to all that is held',b)
    X=[test(a) for n in range(2,6) for a in linked(n)]; X=[x for x in X if x[3]==0]; print('linked starts of 2 to 5 things where nothing is silent to all :',len(X),'; cases',sum(x[0] for x in X),'; not turned over',sum(x[1] for x in X))
