import itertools, numpy as np
from collections import Counter
def pc(v): return bin(v).count('1')&1
def mul(p,q): return (p[0]^q[0],p[1]^q[1],(p[2]+q[2]+pc(p[1]&q[0]))&1)
def B(p,q): return pc(p[0]&q[1])^pc(p[1]&q[0])
M=[(1,0),(0,1),(1,1)]; prs=[(a,b) for a in M for b in M]; W=[m+(s,) for m in M for s in (0,1)]
sq={(1,0):1,(0,1):1,(1,1):-1}
def left(w,P,Q):
    d=Counter()
    for p in P:
        for q in Q:
            r=mul(p,q); d[r[:2]]+=w[(p[:2],q[:2])]*(-1 if r[2] else 1)
    return d
def tot(P):
    d=Counter()
    for p in P: d[p[:2]]+=-1 if p[2] else 1
    return d
wh=[(p,) for p in W]+list(itertools.combinations(W[::2],2))+[tuple(W[::2])]
def silent_whole(w): return all(not any(left(w,P,P).values()) for P in wh)
def right(w):
    for P in wh:
        t=tot(P)
        for Q in wh:
            d=left(w,P,Q); u=tot(Q)
            if sum(sq[m]*t[m]*d[m] for m in M) or sum(sq[m]*u[m]*d[m] for m in M): return False
    return True
# all 512 yes/no laws on one pair, then all 19683 laws with 0, 1 or 2 traces
rows=[]
for t in itertools.product((0,1),repeat=9):
    w=dict(zip(prs,t)); rows.append((t,int(silent_whole(w)),int(right(w))))
both=[r[0] for r in rows if r[1] and r[2]]
print('yes/no laws 512: whole silent to itself',sum(r[1] for r in rows),'| right angles',sum(r[2] for r in rows),'| both',len(both),both)
n=0; good=[]
for t in itertools.product((0,1,2),repeat=9):
    w=dict(zip(prs,t))
    if any(w[(m,m)] for m in M) or any(w[(a,b)]!=w[(b,a)] for a,b in prs): continue
    if silent_whole(w) and right(w): good.append(t)
print('0/1/2 laws that pass both:',good)
# Obelisk decides on the 512 tested laws
nm=['is','isnt','both']
out=['# All 512 yes/no laws of performing on one pair. The two test columns come from lift.py. Force decides.','model Laws {\n  case ['+', '.join(f'l{i}' for i in range(512))+']\n}']
for k,(a,b) in enumerate(prs): out.append(f"read {nm[M.index(a)]}_on_{nm[M.index(b)]} = {[r[0][k] for r in rows]}")
out.append(f"read whole_silent = {[r[1] for r in rows]}\nread right_angle = {[r[2] for r in rows]}")
pos=[f"{nm[M.index(a)]}_on_{nm[M.index(b)]}" for a,b in prs if a!=b]; slf=[f"{m}_on_{m}" for m in nm]
out.append("# a step has happened (Billy's decision 1): at least one positive comparison is performed")
o=pos[0]
for i,p in enumerate(pos[1:]): out.append(f"read s{i} = other(other({o}, {p}), change({o}, {p}))"); o=f"s{i}"
out.append(f"read lift = change(whole_silent, right_angle)\nread given = change(lift, {o})")
for p in pos: out.append(f"prove force(given, 1, {p}, 1)")
for p in slf: out.append(f"prove force(given, 1, {p}, 0)")
out.append("# the whole silent to itself, alone, is not enough\n"+f"read g1 = change(whole_silent, {o})\nread g2 = change(right_angle, {o})")
out.append(f'prove force(g1, 1, {pos[0]}, "free")\n# right angles alone already fix all six positive comparisons; only "a thing on itself" stays open')
for q in pos: out.append(f'prove force(g2, 1, {q}, 1)')
out.append('prove force(g2, 1, is_on_is, "free")')
out.append(f'# and without a step, performing stays open\nprove force(lift, 1, {pos[0]}, "free")')
open('lift_force.obl','w').write('\n'.join(out)+'\n')
# two pairs: how much freedom is left? one weight per ordered positive pair of 15 meanings
G=[(x,z) for x in range(4) for z in range(4) if x or z]; op=[(u,v) for u in G for v in G if B(u+(0,),v+(0,))]; idx={p:i for i,p in enumerate(op)}
R=[]
for u,v in op:
    e=np.zeros(len(op)); e[idx[(u,v)]]+=1; e[idx[(v,u)]]-=1; R.append(e)
    s=(u[0]^v[0],u[1]^v[1]); e=np.zeros(len(op)); e[idx[(u,v)]]+=1; e[idx[(v,s)]]-=1; R.append(e)
print('two pairs: ordered positive pairs',len(op),'| free weights left after both lifts:',len(op)-np.linalg.matrix_rank(np.array(R)))
