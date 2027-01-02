import sys, itertools, collections; sys.path.insert(0,'/tmp/claude-0/s/503938981348/scratchpad/work/ground/s258')
from link import W,links,go,width,sg,T
from bodies import moved,anyorder
s={(0,0,0),(0,0,1),(0,-1,5),(-1,-1,3),(-1,-1,4),(-1,0,2)}
def show(s):
    d=collections.defaultdict(list)
    for x,y,i in sorted(s): d[(x,y)].append(i)
    return dict(d)
t=s
for n in range(9):
    print(n,show(t),'width %.2f'%width(t),'active:',end=' ')
    u=t
    for j in (0,1,2):
        for par in (0,1):
            c=1 if j==2 else 0; at=collections.defaultdict(list)
            for (x,y,i) in u: k=(x,y); b=k if (k[c]-par)%2==0 else (x-W[j][0],y-W[j][1]); at[b].append((x,y,i))
            N=set()
            for b,g in at.items():
                if sum(sg(z[2],j) for z in g)==0:
                    n2={(x,y,T[j][i]) for x,y,i in g}
                    if n2!=set(g): print((j,b),end=' ')
                    N|=n2
                else: N|=set(g)
            u=N
    print(); t=go(u)
t=s
for n in range(1,100):
    t=go(links(t)); m=moved(s,t)
    if m is not None: print('the same after',n,'moved by',m); break
for o in itertools.permutations((0,1,2)):
    t=s; ok=True
    for n in range(100):
        t=go(links(t,o))
        if width(t)>8: ok=False; break
    print('order',o,'holds' if ok else 'parts at beat %d'%n)
def dance(s,seq,N=120):
    t=s
    for n in range(N):
        t=go(links(t,seq[n%len(seq)]))
        if width(t)>8: return n
    return 'holds'
P=list(itertools.permutations((0,1,2)))
print('turning round:',dance(s,[(0,1,2),(1,2,0),(2,0,1)]),dance(s,[(1,2,0),(2,0,1),(0,1,2)]),dance(s,[(2,0,1),(0,1,2),(1,2,0)]),'there and back:',dance(s,[(0,1,2),(2,1,0)]),dance(s,[(2,1,0),(0,1,2)]))
