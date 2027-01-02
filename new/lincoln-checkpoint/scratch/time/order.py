# all orders in which six made things can be done one at a time, each after its makers. Which orders are the same in all of them?
from itertools import permutations
X,Y='x','y'; z1=(X,Y); z2=(Y,X); T=[z1,z2,(X,z1),(z1,X),(X,z2),(Y,z1)]
def into(c,b): return isinstance(b,tuple) and (b[0]==c or b[1]==c or into(c,b[0]) or into(c,b[1]))
ok=[p for p in permutations(T) if all(p.index(m)<p.index(t) for t in T for m in t if isinstance(m,tuple))]
always={(a,b) for a in T for b in T if a!=b and all(p.index(a)<p.index(b) for p in ok)}
made={(a,b) for a in T for b in T if a!=b and into(a,b)}
print(len(ok),'orders; always before:',len(always),'pairs; went into the making of:',len(made),'pairs; the same:',always==made)
free=[(a,b) for a in T for b in T if a!=b and (a,b) not in made and (b,a) not in made]
print('pairs with neither:',len(free),'; both orders happen for all of them:',all(any(p.index(a)<p.index(b) for p in ok) and any(p.index(a)>p.index(b) for p in ok) for a,b in free))
# .obl: eight of the orders that together show both ways for each free pair
import random
rng=random.Random(1); need={(a,b) for a,b in free}; pick=[]
while need:
    best=max(rng.sample(ok,len(ok)),key=lambda p:sum(p.index(a)<p.index(b) for a,b in need)); pick.append(best); need={(a,b) for a,b in need if not best.index(a)<best.index(b)}
rows=[(r,a,b) for r in range(len(pick)) for a in range(6) for b in range(6) if a!=b]
rows.sort(key=lambda c:(not into(T[c[1]],T[c[2]]),))           # first case: a went into b
kind=lambda c:(into(T[c[1]],T[c[2]]),into(T[c[2]],T[c[1]]))
label=list(dict.fromkeys(kind(c) for c in rows))      # force() names a group by its label: groups are numbered as they first appear
k,j=label.index((False,True)),label.index((False,False))
col=lambda f:'['+', '.join('bit(%d)'%int(f(*c)) for c in rows)+']'
o=['# Written by order.py. A case: one of %d orders in which six made things are done one at a time, each after its makers, and two of the things, a and b. %d cases.'%(len(pick),len(rows)),
'# The things: [x,y], [y,x], [x,[x,y]], [[x,y],x], [x,[y,x]], [y,[x,y]].','model Pair {','  port [x, y]','  compare = [[0, 1], [1, 0]]','}',
'read a_into_b = '+col(lambda r,a,b:into(T[a],T[b])),'read b_into_a = '+col(lambda r,a,b:into(T[b],T[a])),'read a_first = '+col(lambda r,a,b:pick[r].index(T[a])<pick[r].index(T[b])),
'# a went into b: a is first. b went into a: a is not first. Neither: it is free','prove force([a_into_b, b_into_a], 0, a_first, 1)','prove force([a_into_b, b_into_a], %d, a_first, 0)'%k,'prove force([a_into_b, b_into_a], %d, a_first, "free")'%j,'refute covers([a_into_b, b_into_a], a_first)']
open('order.obl','w').write('\n'.join(o)+'\n'); open('orderflip.obl','w').write('\n'.join(o).replace('"free"','1')+'\n'); print(len(pick),'orders in the .obl file,',len(rows),'cases')
