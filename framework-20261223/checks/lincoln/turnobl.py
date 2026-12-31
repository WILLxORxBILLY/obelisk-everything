# writes turn.obl. Two worlds in which the turn changes no comparison: six things (changes of two of four letters) and nine (changes of two of three letters, with three angles). A case: a world and u, v, w, with u other to v and w not [u, v]. One case of each sort is kept.
from mixed import world
rows=set()
for k,(n,q) in enumerate(((4,1),(3,3),(5,1))):
    N,D,m=world(n,q)
    for u in range(N):
        for v in range(N):
            if D[u][v]:
                for w in range(N):
                    if w!=m[u][v]: rows.add((D[u][w],D[v][w],D[m[u][v]][w],int(q==3)))
rows=sorted(rows); bit=lambda i:'['+', '.join('bit(%d)'%r[i] for r in rows)+']'
out=['# Written by turnobl.py. Worlds in which the turn changes no comparison: changes of two of four or five letters, and the world of nine. A case: u, v, w with u other to v, and w not [u, v]. One case of each sort: %d.'%len(rows),'model Pair {','  port [x, y]','  compare = [[0, 1], [1, 0]]','}','read u_w = '+bit(0),'read v_w = '+bit(1),'read made_w = '+bit(2),'read nine = '+bit(3)]
seen=[]
for r in rows:
    if r[:2] not in seen: seen.append(r[:2])
L={p:seen.index(p) for p in seen}
out+=['# three of the four places are told by u and v']+['prove force([u_w, v_w], %d, made_w, %d)'%(L[p],p[0]^p[1]) for p in ((0,0),(0,1),(1,0))]
out+=['# the fourth, w other to both, is one open question','prove force([u_w, v_w], %d, made_w, "free")'%L[1,1],'refute covers([u_w, v_w], made_w)','# it is one bit for the whole of such a world','prove covers([u_w, v_w, nine], made_w)']
open('turn.obl','w').write('\n'.join(out)+'\n'); print(rows)
