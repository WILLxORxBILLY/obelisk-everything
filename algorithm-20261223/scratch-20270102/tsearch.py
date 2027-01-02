import itertools
E={0:[(1,9),(3,0),(3,1),(3,9),(4,0),(4,1),(4,8)],
   1:[(2,9),(3,0),(3,2),(3,9),(4,0),(4,2),(4,7),(1,2),(1,9)],
   2:[(2,7),(3,0),(3,2),(3,7),(4,0),(4,2),(4,8),(1,9),(5,2),(5,1),(5,9),(6,2),(6,1),(6,7)]}
for a in range(3):
    for x in range(3):
        b=0 if x==a else 1
        for t in itertools.product(range(3),repeat=5):
            col=[x,b,*t,0,1,2]
            if all(col[u]!=col[v] for u,v in E[a]):
                print(f"  | {a}, {x} => ({t[0]}, {t[1]}, {t[2]}, {t[3]}, {t[4]})"); break
