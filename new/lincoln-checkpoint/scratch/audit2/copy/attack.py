# Change one assumption at a time. Does the total still drive the parts, and is the clock still there?
import itertools
from collections import Counter
src=open('/tmp/claude-0/s/717049487620/scratchpad/audit2/copy/sim.py').read().split("def trial")[0]; exec(src)
Q=Quaternion(); R=Dihedral(1); M3=[(1,0),(0,1),(1,1)]
def go(L,start,n,law=lambda p,q,c:1,keep='target',plain=False):
    cur=Counter(start); out=[cur]
    for _ in range(n):
        new=Counter(start); size=sum(cur.values())
        for (p,a),k in cur.items():
            for (q,b),l in cur.items():
                if B(p,q):
                    w=mul(L,p,q); w=(w[0],w[1],0) if plain else w
                    m=k*l*law(p,q,size)
                    if keep=='both': new[(w,b)]+=m; new[(w,a)]+=m
                    elif keep=='own': new[(w,'t')]+=m
                    else: new[(w,b if keep=='target' else a)]+=m
        cur=new; out.append(cur)
    return out
starts=[[((u[0],u[1],s),0),((v[0],v[1],t),1)]+x for u in M3 for v in M3 for s in (0,1) for t in (0,1) for x in ([],[((1,1,0),2)],[((1,0,0),2)])]
def score(L,**kw):
    tk=dr=mv=q=0
    for st in starts:
        X=go(L,st,4,**kw); S0=tot(L,X[0]); T=[tot(L,x,0) for x in X]; D=[minus(T[i+1],T[i]) for i in range(4)]
        sg=-1 if kw.get('keep')=='actor' else 1
        tk+=all(tot(L,x)==S0 for x in X); dr+=all(D[i+1]=={m:sg*v for m,v in half_bracket(L,S0,D[i]).items()} for i in range(3))
        if any(D[0].values()):
            mv+=1; q+= all(D[2][m]*D[0][m]<=0 and (D[2][m]!=0)==(D[0][m]!=0) for m in M3)
    return f'total kept {tk}/{len(starts)} | total drives the parts {dr}/{len(starts)} | parts that move: {mv}, reversed after two rounds: {q}'
print('as claimed, no preferred axis  :',score(Q)); print('as claimed, real signs         :',score(R))
print('trace stays with the actor      :',score(Q,keep='actor')); print('trace goes to both              :',score(Q,keep='both')); print('trace belongs to nobody         :',score(Q,keep='own'))
print('one order only (is before isnt before both):',score(Q,law=lambda p,q,c:int(M3.index(p[:2])<M3.index(q[:2]))))
print('one pair favoured (is-isnt only):',score(Q,law=lambda p,q,c:int((1,1) not in (p[:2],q[:2]))))
print('performs only while under 4 items:',score(Q,law=lambda p,q,c:int(c<4))); print('no signs at all                 :',score(Q,plain=True))
# table for Force: every start above, both sign choices, measured from the runs
rows=[]
for L,free in ((Q,1),(R,0)):
    for st in starts:
        X=go(L,st,4); S0=tot(L,X[0]); T=[tot(L,x,0) for x in X]; D=[minus(T[i+1],T[i]) for i in range(4)]
        mv=int(any(D[0].values())); sq=square(L,S0); rev=int(mv and D[2]=={m:sq*v for m,v in D[0].items()} and sq<0); same=int(mv and sq>0); dies=int(mv and not any(D[2].values()))
        own=int(len(st)==2 and st[0][0]==(1,0,0) and st[1][0]==(0,1,0)); rows.append((free,mv,rev,same,dies,own))
f=lambda k:[r[k] for r in rows]
o=['# Every start of two or three items (first item followed), under both sign choices. Columns measured by attack.py from the runs. Force decides.','model Runs {\n  case ['+', '.join(f'r{i}' for i in range(len(rows)))+']\n}']
for k,n in enumerate(('no_axis','moves','reverses','repeats','dies','own_start')): o.append(f'read {n} = {f(k)}')
o.append('''read free_and_moving = change(no_axis, moves)
prove force(free_and_moving, 1, reverses, 1)
prove force(moves, 1, reverses, "free")
read own_free = change(own_start, no_axis)
prove force(own_free, 1, moves, 1)
prove force(own_free, 1, reverses, 1)
prove force(own_start, 1, reverses, "free")
read real_and_moving = other(moves, free_and_moving)
prove force(real_and_moving, 1, repeats, "free")
prove force(real_and_moving, 1, dies, "free")
prove force(real_and_moving, 1, reverses, "free")
prove force(no_axis, 1, moves, "free")''')
open('motion_force.obl','w').write('\n'.join(o)+'\n'); print('cases',len(rows),'| own start:',[r for r in rows if r[5]])
