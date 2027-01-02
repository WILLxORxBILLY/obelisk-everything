from core import *
show=lambda G:{k:v for k,v in G.items() if k in ((0,0),(0,1),(1,0),(1,1),(1,2),(2,1))}
print("WITH a to b = b to a")
for n in (1,2,3,4):
    L=[]
    for G in tables(n):
        w=world(G,{('x','x'):0,('y','y'):0,('x','y'):1,('y','x'):1},['x','y'],3,True)
        if w and fresh(w[1]): L.append((show(G),sorted({w[1](c,d) for c in w[0] for d in w[0]})))
    print(n,"ways:",len(L),L)
print("WITH it: linked starts of 3 and 4 items, any ways between them, new for some two")
for n in (2,3,4):
    keep={}
    for k in (3,4):
        it='uvwt'[:k]; prs=list(itertools.combinations(it,2))
        for ans in itertools.product(range(min(n,3)+1),repeat=len(prs)):
            s={(p,p):0 for p in it}; 
            for (p,q),a in zip(prs,ans): s[p,q]=s[q,p]=a
            seen={it[0]}; q=[it[0]]
            while q:
                a=q.pop()
                for b in it:
                    if s[a,b] and b not in seen: seen.add(b); q.append(b)
            if len(seen)<k or len({a for a in ans if a})<2: continue
            for G in tables(n):
                if G[0,1]!=1 or G[1,0]!=1 or G[1,1]!=0 or G[0,0]!=0: continue
                if world(G,s,list(it),2,True,40): keep.setdefault(str(show(G)),0); keep[str(show(G))]+=1
    print(n,"ways, at least two of them used:",keep)
print("WITHOUT it, x and y only, new:")
for n in (1,2):
    seen={}
    for G in tables(n):
        for b in range(n+1):
            w=world(G,{('x','x'):0,('y','y'):0,('x','y'):1,('y','x'):b},['x','y'],3,False)
            if w and fresh(w[1]):
                T,D=w; K={}; 
                for c in T: K.setdefault((D(c,'x'),D(c,'y'),D('x',c),D('y',c)),c)
                reps=list(K.values()); M=tuple(tuple(D(a,c) for c in reps) for a in reps); seen.setdefault((b==1,len(K),M),[]).append((b,show(G)))
    print(n,"way(s):",len(seen),"different worlds"); 
    for (sy,m,M),v in sorted(seen.items(),key=lambda z:(z[0][1],not z[0][0]))[:14]: print("   symmetric" if all(M[i][j]==M[j][i] for i in range(m) for j in range(m)) else "   one-way  ",m,"kinds",M if m<6 else "...",len(v),"tables, e.g.",v[0])
