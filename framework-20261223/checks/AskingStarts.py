"""Which starts can have an asking? (CHAIN step 438) Agent-written, Jan 2, 2027.
Every linked start can be turned into a tree (step 116). So: all trees of 2 to 8 start things, up to names. Of each all meanings that can be made.
An asking by two acts: made things h, p, q, r, with p other to q and all else silent, and q + h + r made as well. Then p becomes p + h + r, and h stays.
For each number of start things: how many trees without a branch have one, how many with a branch, and in how many comparing tells h, p and r apart. And is that so just where the tree holds E6, a middle with arms of 1, 2 and 2?"""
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
    d=sorted(len(l) for l in adj)[::-1]; branch=sum(x>2 for x in d)
    # arms: does the tree hold E6?
    def holds_e6():
        for v in range(n):
            if len(adj[v])<3: continue
            arm=lambda u,p: 1+max([arm(w,u) for w in adj[u] if w!=p] or [0])
            L=sorted((arm(u,v) for u in adj[v]),reverse=True)
            if L[1]>=2: return True
        return False
    return n,branch>0,holds_e6(),ask is not None,good is not None,len(M)
if __name__=='__main__':
    T=[t for n in range(2,9) for t in trees(n)]
    with Pool(4) as p: R=p.map(look,T,chunksize=4)
    print('items : trees ; without a branch: an asking exists ; with a branch: an asking exists ; that compare can tell ; hold E6')
    for n in range(2,9):
        S=[x for x in R if x[0]==n]; a=[x for x in S if not x[1]]; b=[x for x in S if x[1]]; print('  ',n,':',len(S),';',sum(x[3] for x in a),'of',len(a),';',sum(x[3] for x in b),'of',len(b),';',sum(x[4] for x in b),'; hold E6',sum(x[2] for x in b),'; told = E6:',all(x[4]==x[2] for x in S))
