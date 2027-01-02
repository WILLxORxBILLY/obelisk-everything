import itertools,random
from collections import Counter,defaultdict
src=open('LeftScan.py').read();exec(src[src.index("pc=lambda"):src.index("for n in(1,2,3,4,5):")])
QS={(1,1):1,(2,2):1,(3,3):1,(1,2):0,(2,3):0,(3,1):0,(2,1):1,(3,2):1,(1,3):1}   # sign of x*y for quaternion words, 1=u 2=v 3=c=u*v
def sg(a,b,n): return sum(QS.get(((a>>2*i)&3,(b>>2*i)&3),0) for i in range(n))&1
def signed(sp,n,choice):          # signs of all words in the span, given signs of independent generators
    d={0:0};g=[]
    for x in sorted(sp):
        if x not in d:
            c=choice[len(g)];g.append(x)
            for y in list(d): d[x^y]=c^d[y]^sg(x,y,n)
    return d
for n in(2,4):
    B,size=setup(n);F=[tuple(sorted(s)) for s in full_sets(n)];s0=n;act=[a for a in range(1,4**n) if size(a)&1]
    half={F[0]:0};todo=[F[0]]
    while todo:
        p=todo.pop()
        for a in act:
            if any(B(a,x) for x in p):
                t=tuple(sorted(x^a if B(a,x) else x for x in p))
                if t not in half: half[t]=1-half[p];todo.append(t)
    tab=defaultdict(Counter)
    for p in F:
        for ch in itertools.product((0,1),repeat=n):
            d=signed(p,n,ch);assert all(d[x^y]==d[x]^d[y]^sg(x,y,n) for x in p for y in p)
            tab[half[p]][sum(d.values())]+=1
    print(n,'number of facts in the span that read -1, by half:',{h:dict(sorted(c.items())) for h,c in tab.items()})
    tab=defaultdict(Counter)
    for p in F: tab[half[p]][tuple(sorted(Counter(size(x) for x in p).items()))]+=1
    print('   sizes by half:',{h:dict(c) for h,c in tab.items()})
