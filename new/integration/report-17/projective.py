from form17 import *
class Contradiction(Exception):pass
def closure(d):
    layers=[raw(i) for i in range(len(d))]
    # classes by smallest id
    maps=[list(range(len(a))) for a in layers]
    def push(i,x,y,eq):
        m=maps[i];a=layers[i];x,y=sorted([m[x],m[y]])
        if eq:
            if x==y:return 0
            if a[x]>>y&1:raise Contradiction((i,x,y,'edge'))
            for j in members(a[y]):
                a[j]=a[j]&~(1<<y)|1<<x
            a[x]|=a[y];a[y]=0;m[:]=[x if u==y else u for u in m]
        else:
            if a[x]>>y&1:return 0
            if x==y:raise Contradiction((i,x,y))
            a[x]|=1<<y;a[y]|=1<<x
        return 1
    # remove loops
    for a in layers:
      for u in range(len(a)):a[u]&=~(1<<u)
    for p in range(40):
      changes=0
      for i,(m,a,k) in enumerate(zip(maps,layers,d)):
        for x in set(m):
            def search(w,g):
                nonlocal changes
                if len(g)+1==k:
                    for y in members(w):changes+=push(i,x,y,True)
                    return
                z=a[x]
                for u in g:z&=a[u]
                for y in members(z):
                    if (not g or y>g[-1]) and (w&a[y]&~(1<<x)):search(w&a[y],g+[y])
            if k<=7:search(sum(1<<v for v in set(m)),[])
        if i:
            sy=defaultdict(list)
            for j,(u,x) in enumerate(parts[i][0]):sy[x].append((u,j))
            for g in sy.values():
                for (u,v),(b,c) in combinations(g,2):
                    for j,q,r,h,l,t in [(i,v,c,i-1,u,b),(i-1,u,b,i,v,c)]:
                        x=maps[j][q];y=maps[j][r]
                        if x==y:changes+=push(h,l,t,True)
                        elif layers[j][x]>>y&1:changes+=push(h,l,t,False)
      if not changes:break
    return maps,layers

def lower():
    C=json.loads(Path('certificates/clique.json').read_text())[0]
    assert len(set(C))==len(C)==55
    adj=raw(6)
    assert all(adj[x]>>y&1 for x,y in combinations(C,2))
    bill=[0,0,1,2,3,3,4,5,5,6,7,8,8,9,10]
    lower=[max(Counter(tuple(r[j:]) for r in rows).values()) for j in range(11)]
    assert lower==[1,1,2,3,3,3,5,52,375,1191,25532]
    lower[7]=55
    assert sum(lower[j] for j in bill)==27553
    survivors=[];attempts=[]
    # The optional intervening fold can only preserve the successful span.
    for ext in product(range(4),repeat=6):
        cost=sum(x*y for x,y in zip(ext,[1,1,2,1,2,1]))
        if cost>3:continue
        d=[a+b for a,b in zip(ext,lower[1:7])]
        try:m,a=closure(d)
        except Contradiction as e:
            attempts.append([cost,d,list(e.args[0])]);continue
        survivors.append(d)
    assert sorted(survivors)==[[1,3,3,3,3,7],[2,3,3,3,3,6]]
    save('orthogonal',dict(excluded=attempts,survivors=survivors,clique=C))
    print(len(attempts),'width vectors contradicted by exact orthogonality. Remaining at 27556',survivors)
if __name__=='__main__':lower()
