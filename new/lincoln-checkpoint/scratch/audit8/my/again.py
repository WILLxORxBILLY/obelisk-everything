# What happens to the next question if the thing asked about joins the record (F20: extending a trace by an action gives h' = ha)?
import itertools, random
exec(open('dial.py').read().split("bad=0")[0])
def law2(n,h,y):              # h = list of vectors, any items
    x=y
    for c in h: x=turn(n,y,turn(n,c,x))
    return B(n,y,x)
def shortest(n,f):
    s=tuple([0]*(1<<n)); seen={s:()}; fr=[s]
    while fr:
        nx=[]
        for u in fr:
            if all(int(v!=0)==f(r) for r,v in enumerate(u)): return seen[u]
            for c in range(n):
                v=tuple(((v+1)%3 if r>>c&1 else -v%3) for r,v in enumerate(u))
                if v not in seen: seen[v]=seen[u]+(c,); nx.append(v)
        fr=nx
for name,n,f in (('a',1,lambda r:r&1),('a xor b',2,lambda r:(r&1)^(r>>1)),('a and b',2,lambda r:int(r==3)),('a or b',2,lambda r:int(r>0))):
    h=shortest(n,f); N=2*n; wrong=tot=0
    for y in range(1<<N):
        for z in range(1<<N):
            tot+=1; wrong+=law2(n,[1<<c for c in h]+[y],z)!=f(z>>n)
    print(f"{name}: record {''.join('ab'[c] for c in h)}; ask y, y joins the record, ask z: wrong in {wrong} of {tot}")
# does any record survive every single asker?  search all states for 1 and 2 items: need answers right before and after any y joins
