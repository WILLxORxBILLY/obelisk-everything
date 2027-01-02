import sys
sys.argv=['x','0','999999']
src=open('/tmp/claude-0/s/717049487620/scratchpad/rule/rule2.py').read().split("tables=[]")[0]; exec(src)
import functools
for n,E,need in ((4,(),range(1,16)),(4,((0,3),),[6]),(4,((0,1),),[8,12,4]),(4,((2,3),),[1,2,3]),(4,((1,2),),[1]),(4,((1,3),),[4])):
    D=table(n,E); Y=list(range(1,16)); L=[np.array(c) for c in letters(n,D,Y)]; Bs=[world(n,D,r) for r in Y]; idt=np.tile(np.arange(2**(n+1)),(15,1)); got=set(); tries=0
    ran=lambda m:functools.reduce(lambda g,i:comp(L[i],g),rng.integers(0,n+1,m),idt)
    for y in need:
        i=Y.index(y)
        for tries in range(4000):
            g=ran(int(rng.integers(4,30))); 
            for step in range(3):
                o=orders(g); l=math.lcm(*map(int,o)); k=l
                while k%3==0: k//=3
                g=power(g,k)                                         # keep only the threefold part
                for c in range(n):
                    m=comp(comp(L[c],g),L[c])                        # the same word seen through the turn by c
                    g=comp(g,inv(m)) if y>>c&1 else comp(g,m)        # cancels every y' that reads c differently
            moved=[j for j in range(15) if (g[j]!=idt[j]).any()]
            if moved==[i]:
                orb={1<<n}
                for _ in range(40):
                    h=ran(12); q=comp(comp(h,g),inv(h))[i]; orb|={int(q[x]) for x in orb}
                if {Bs[i](1<<n,x) for x in orb}=={0,1}: got.add(y); break
    print(n,E,'settled' if got==set(need) else 'open',len(got),'of',len(list(need)))
