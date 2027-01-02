# items = how they were made (trees). Run the law in very different orders; compare what exists, by tree, up to a depth.
import random, itertools
from collections import Counter
B=lambda u,v:int(((u&1)&(v>>1&1))^((u>>1&1)&(v&1))^((u>>1&1)&(v>>2&1))^((u>>2&1)&(v>>1&1)))      # chain a-b-c, meanings as bit sums
def run(start,pick,seed,limit,D):
    rnd=random.Random(seed); items=[((i,),m,0) for i,m in enumerate(start)]; todo=[(i,j) for i in range(len(items)) for j in range(len(items)) if B(items[i][1],items[j][1])]; k=0
    need=lambda: any(max(items[i][2],items[j][2])<D for i,j in todo)
    while todo and len(items)<limit and need():
        q=pick(todo,items,rnd); i,j=todo.pop(q); a,b=items[i],items[j]; new=((a[0],b[0]),a[1]^b[1],1+max(a[2],b[2])); n=len(items); items.append(new)
        todo+=[(n,j) for j in range(n) if B(new[1],items[j][1])]+[(j,n) for j in range(n) if B(new[1],items[j][1])]
    return items,not need()
oldest=lambda t,it,r:0
newest_mostly=lambda t,it,r:len(t)-1 if r.random()<.5 else 0
anyone=lambda t,it,r:r.randrange(len(t))
def shallow_random(t,it,r):
    q=[r.randrange(len(t)) for _ in range(12)]; return min(q,key=lambda k:max(it[t[k][0]][2],it[t[k][1]][2]))
for start,D in (([1,2],3),([1,2,4],2),([1,1,2,4],2)):
    base=None; row=[]
    for name,p,s in (('oldest first',oldest,0),('half newest, half oldest',newest_mostly,1),('random, shallow favoured',shallow_random,2),('random, shallow favoured',shallow_random,3)):
        it,ok=run(start,p,s,60000,D); low={x[0] for x in it if x[2]<=D}; sh=Counter(x[1] for x in it if x[2]<=D)
        base=base or low; row.append((name,'finished' if ok else 'not finished',len(it),low==base if ok else low<=base,dict(sorted(sh.items()))))
    print('start',start,'depth',D)
    for x in row: print('   ',x)
