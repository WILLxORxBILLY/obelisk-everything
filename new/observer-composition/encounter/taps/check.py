"""Observer 51. Literal E/U enumeration and complete finite-state first-return proof."""
from itertools import permutations, product
from collections import Counter
from functools import lru_cache

ROWS=(22,41,73,134,97,146,148,104)
E=tuple(1<<j for j in range(8))
U=(14,13,11,7,16,32,64,128)
@lru_cache(None)
def B(x,y):
    return sum((ROWS[i]&y).bit_count() for i in range(8) if x>>i&1)%2

def turn(g,i,j):
    assert B(g[i],g[j])
    return g[:j]+(g[i]^g[j],)+g[j+1:]

def word(g,w):
    for p in w.split():
        g=turn(g,*map(int,p))
    return g

def deg(g):return tuple(sum(B(x,y)for y in g) for x in g)

def sig(g):return ''.join(map(str,sorted(deg(g))))

def finite():
    # At each k on [0,6], second active grade D[k] in plane labels 1,2,3.
    D=(2,3,3,1,1,2,2)
    # A credited spectator initially hits y and must survive the first step.
    seeds=[(1,p,0) for p in (1,3) if p!=D[1]]
    assert seeds==[(1,1,0)]
    todo=seeds[:];ends=set()
    for k,p,u in todo:
        # Relax the actual grade update. Permit two completely arbitrary recolouring
        # whenever it does not break the live link. No fixed length or firing count.
        for t in [(k-1,p,u),(k+1,p,u)]+([(k,q,u+1)for q in (1,2,3)] if u<2 else []):
            l,q,h=t
            if q==D[l]:continue
            if l in (0,6):ends.add(t)
            elif t not in todo:todo.append(t)
    print('All-length interior cover',sorted(todo),'returns',sorted(ends))
    assert ends=={(0,1,0),(0,1,1),(0,1,2),(6,3,2)}

def openings(g):
    counts=Counter();causes=Counter();labels=Counter();universal=Counter()
    for i,j in permutations(range(8),2):
        if not B(g[i],g[j]):continue
        S=[k for k in range(8) if k not in (i,j)]
        eligible={k for k in S if B(g[j],g[k])and not B(g[i],g[k])}
        counts[len(eligible)]+=1
        v=g;cuts=[g]
        for t in range(6):
            v=turn(v,*((i,j) if t%2==0 else (j,i)))
            cuts.append(v)
        assert g==v
        # Any two passive writes, source unrestricted.
        if not eligible:continue
        for z in eligible:
            universal['eligible']+=1
            for a,b in product(range(8),repeat=2):
                if z in [a,b]:continue
                for t,l in product((1,2),(3,4)):
                    run=[g]
                    for h in range(1,7):
                        i0,j0=(i,j)if h%2 else(j,i)
                        run.append(turn(run[-1],i0,j0))
                        if h in (t,l):
                            f=a if h==t else b
                            if not B(run[-1][f],run[-1][z]):break
                            run.append(turn(run[-1],f,z))
                    if len(run)!=9 or not all(B(v[j],v[z])for v in run):continue
                    live=run[-1]
                    assert B(live[i],live[z]) and deg(live)[i]==deg(g)[i]+1
                    causes[(t,l,int(a in(i,j))+int(b in(i,j)))]+=1
                    labels[sig(live)]+=1
                    if a in(i,j)and b in(i,j):
                        assert live==turn(g,j,z) and (a,b)==(j,j)
    print('launches by eligible size',sorted(counts.items()),'pair-fed',universal['eligible'])
    print('deliveries by cuts and internal source count',sorted(causes.items()),'degrees',sorted(labels.items()))
    assert counts==({2:24}if g==E else{0:8,2:32})
    assert causes[1,3,2]==universal['eligible']
    good=word(g,'01 13 10 01 13 10 01 10')
    assert good==word(g,'13')
    for w in ['01 13 10 01 13 10 01 10','01 13 10 01 13 10 01 13 10']:
        v=g
        for p in w.split():
            v=turn(v,*map(int,p));assert B(v[1],v[3])
        assert v==(good if len(w.split())==8 else g)
    print('positive exit',good[:4],'same-exit controls passed')

if __name__=='__main__':
    finite()
    for g in [E,U]:openings(g)
