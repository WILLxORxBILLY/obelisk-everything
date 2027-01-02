# worlds = sets of meanings (bit vectors) with a comparison B. An own-anchor law: f(is something other to both there?, is something silent to both there?)
import itertools, random
def form(n,ed): return lambda u,v: sum(((u>>i&1)&(v>>j&1))^((u>>j&1)&(v>>i&1)) for i,j in ed)&1
def sees(M,B,u,v): return (any(B(u,w) and B(v,w) for w in M), any(not B(u,w) and not B(v,w) for w in M))
def pairs(M,B): return [(u,v) for u in M for v in M if B(u,v)]
B=form(2,[(0,1)]); four=[{1,2},{1,2,3},{1,2,0},{1,2,3,0}]
print('what the pairs see at the four starts:',[{sees(M,B,*p) for p in pairs(M,B)} for M in four])
laws=[dict(zip([(a,b) for a in (False,True) for b in (False,True)],bits)) for bits in itertools.product((False,True),repeat=4)]
acts=lambda f,M,B:any(f[sees(M,B,*p)] for p in pairs(M,B))
print('own-anchor laws',len(laws),'| act at x,y:',sum(acts(f,four[0],B) for f in laws),'| and at x,y,x+y:',sum(all(acts(f,M,B) for M in four[:2]) for f in laws),'| at all four:',sum(all(acts(f,M,B) for M in four) for f in laws))
r=random.Random(3); n=0; seen=set(); only=[f for f in laws if all(acts(f,M,B) for M in four)][0]; bad=0
for _ in range(3000):
    k=r.randint(2,7); C=form(k,[e for e in itertools.combinations(range(k),2) if r.random()<.5]); M={r.randrange(1<<k) for _ in range(r.randint(2,9))}
    for p in pairs(M,C): n+=1; seen.add(sees(M,C,*p)); bad+=not only[sees(M,C,*p)]
print('random worlds, open or closed: other pairs',n,'| cases met',len(seen),'| withheld by the one law left',bad)
# why the premise matters: a nameless law that reads the whole present state (not only by the pair's own anchors), acts at every start, and stays open for ever
def W(M,B): f=[p for p in pairs(M,B) if p[0]^p[1] in M]; return f or pairs(M,B)
C=form(4,[(0,1),(1,2),(2,3)]); M={1,2,4,8}; T=set(M)
while True:
    m=T|{u^v for u,v in pairs(T,C)}
    if m==T: break
    T=m
h=[len(M)]
for _ in range(6): M=M|{u^v for u,v in W(M,C)}; h.append(len(M))
print('whole-state law "sums already there first", four in a row: meanings',h,'of',len(T),'; other pairs never allowed',len(pairs(M,C))-len(W(M,C)))
