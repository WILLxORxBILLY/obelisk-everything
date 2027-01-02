from ground import *
def choose(Z):
 pairs=[x^y for x,y in C(Z,2)]
 def adj(t,u):return (t^u)in pairs
 edges=[(x,y)for x,y in C(pairs,2)if adj(x,y)]
 squares=[{j for j,(x,y)in enumerate(edges)if x in N and y in N} for a,b in C(pairs,2)if not adj(a,b) for N in [{u for u in pairs if adj(u,a)and adj(u,b)}]]
 assert len(squares)==15
 start=[k for k,(x,y)in enumerate(edges)if pairs[0]==x]
 extra=[k for k,(x,y)in enumerate(edges)if adj(x,pairs[0]) and adj(y,pairs[0])]
 for t in C([k for k in range(30) if k not in start+extra],3):
    if len({e for j in t for e in edges[j]if e!=pairs[0] and not adj(e,pairs[0])})!=3:continue
    for s0 in C(extra,6):
     for h in set(range(30))-set(extra+start)-set(t):
        s=s0+(h,)
        m=set(start+list(t)+list(s));recipe=[]
        for _ in range(14):
            f=next((i for i,f in enumerate(squares) if len(f-m)==1),None)
            if f is None:break
            j,=squares[f]-m;m.add(j);recipe.append((f,j))
        if len(m)==30:return start+list(t),s,recipe
if __name__=="__main__":print(choose(BB))
