from routing import *
def anonymous_summary(b,typ,mark=()):
 d,codes,ans=targets()
 tails=[(u,v)for u,v in product((1,2,3),repeat=2)if u!=v]
 def roster(p,v):return decode(bytes([pair(*p,*v)]),b)
 answers={(p,t):typ(roster(p,t))for p in xy for t in tails}
 perms=lambda x,y:[(x,y),(y,x),(x,x^y),(x^y,x),(y,x^y),(x^y,y)]
 def actions(src,dst):
    return [i for i in range(6)if all(answers[src,t]==answers[dst,perms(*t)[i]] for t in tails)]
 acts={(p,r):actions(p,r)for p,r in product(xy,repeat=2)}
 left=[]
 for a,b1,c,d,e,f in product(range(3),repeat=6):
    if (a*d-b1*c)%3==0:continue
    m=1; ks=[]
    for p in xy[1:]:
        x,y=p;l=acts[p,((x*a+y*b1+e)%3,(x*c+y*d+f)%3)]
        m*=len(l);ks.append(l)
    if m:left.append(((a,b1,c,d,e,f),m,ks))
 print('surviving restrictions',len(left),sum(x[1]for x in left))
 print('example',left[0])
for n,b in banks.items():
 print(n)
 for typ in (lambda g:sum(B(x,y)for x,y in comb(g,2)),lambda g:tuple(sorted(sum(B(x,y)for x in g)for y in g)),canon):anonymous_summary(b,typ)
