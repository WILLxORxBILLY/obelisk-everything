"""Unordered-graph canonical transport in Python, signed coefficient, all native
comparisons, covers and every forward and inverse turn in the pinned Rust core."""
from fixtures import Program,vec
from untyped import *
def aligned(p,G,a,b,L):
    h=[u[2]for u in G]
    key,R,m=canon(h);r=R[0]
    # Explicitly range over all relabelings attaining the canonical unsigned graph.
    for order in bare([row(h,u)for u in h],key[0]):
        actors=[G[i] for i in order]
        M,=[j for j in range(1,512)if all(not parity(j,v)for v in key[0])]
        z=reduce(p.cat,[v[1]for i,v in enumerate(actors)if hit(M,i)])
        L.append((actors,p.bit(z),order.index(a),order.index(b),order))
def trial(t):
    p=Program(t);A=rot(p.A,K);G=A[1:]+[A[0],p.x,p.y];start=G.copy()
    L=[];history=[]
    def update(a,b):
        aligned(p,G,a,b,L)
        history.append((a,b))
        G[b]=p.call(G[a],G[b])
    for a in [7]+[j-1 for j in OPEN]:update(a,6)
    first_work=len(L)
    for c in D[t]['cuts']:
        e=c['owner'];i=rot(prepare(t)[2],K).index(c['k'])
        target=p.call(A[i],G[7+e])
        for j in ([i-1]if i else PATH[e]):
            for q in (7,8):
                u=p.xor(p.cmp(G[q][0],G[3][0]),p.cmp(G[q][0],G[6][0]))
                p.err.append(u if q==7 else p.xor(u,p.one))
            update(j,7+e)
        p.same(G[7+e],target)
    for i in [7,8]:p.same(G[i],start[i])
    for a,b in history[::-1]:G[b]=p.call(G[a],G[b],True)
    for a,b in zip(start,G):p.same(a,b)
    z=p.z
    tests=[]
    for i,j in combinations(range(9),2):
        tests.append(f'edge{i}x{j}')
        z.append('read '+tests[-1]+' = '+vec(p.cmp(u[0][i][0],u[0][j][0])for u in L))
    z.append('read closing = '+vec(u[1]for u in L))
    bad=0
    for k in range(8):
        val=[hit(u[2+k//4],k%4)for u in L]
        obs={};ok=True
        for (U,*_),v in zip(L,val):
            key=tuple(row([t[2]for t in U],w[2]) for w in U)
            if obs.setdefault(key,v)!=v:ok=False
        z.append(f'read select{k} = '+vec(val))
        z.append('prove covers('+vec(tests+['closing'])+f',select{k})')
        if not ok:
            z.append('refute covers('+vec(tests)+f',select{k})')
            bad+=1
    assert bad
    work=L[first_work:]
    rows=[]
    for i,j in combinations(range(9),2):
        rows.append(f'work{i}x{j}')
        z.append('read '+rows[-1]+' = '+vec(p.cmp(u[0][i][0],u[0][j][0]) for u in work))
    for i in (7,8,3,6):
        for j in range(4):
            name=f'role{i}b{j}'
            z.append('read '+name+' = '+vec(hit(k.index(i),j)for *_,k in work))
            z.append('prove covers('+vec(rows)+','+name+')')
    p.finish('Nine')
    print('  relabelings',len(L),'unsigned decision bits failing',bad)
if __name__=='__main__':
    for t in D:trial(t)
