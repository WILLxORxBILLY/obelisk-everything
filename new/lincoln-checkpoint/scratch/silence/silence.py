# Second road. (1) A row of n start items, each other to the next. How far apart are the places that one thing joins, step by step, if only others make, and if silent ones make too? (2) One x and one y: how common are the kinds, step by step?
def B(u,v,n): return sum((u>>i&1)*((v>>(i+1)&1)^(v>>(i-1)&1 if i else 0)) for i in range(n))%2
def kinds(n,loud,steps):
    S={1<<i for i in range(n)}; out=[]
    for _ in range(steps):
        S|={u^v for u in S for v in S if loud or B(u,v,n)}
        out.append((len(S),))
    return S,out
for n in (4,6):
    for loud in (0,1):
        S,out=kinds(n,loud,5); print('row of %d, %s: kinds step by step %s of %d (neither included)'%(n,'silent ones make too' if loud else 'only others make',[o[0] for o in out],2**n))
# spans, thing by thing: the places that went in, as an interval of least and greatest; a thing joins places l..r
def spans(n,loud,steps):
    T={(i,i,1<<i) for i in range(n)}; r=[]
    for _ in range(steps):
        T|={(min(a[0],b[0]),max(a[1],b[1]),a[2]^b[2]) for a in T for b in T if loud or B(a[2],b[2],n)}
        r.append(max(t[1]-t[0] for t in T))
    return r
for loud in (0,1): print('row of 9, %s: places joined by one thing are at most this far apart, step by step: %s'%('silent ones make too' if loud else 'only others make',spans(9,loud,3)))
for loud in (0,1):
    c=[0,1,1,0]; row=[]
    for _ in range(6):
        c=[(1 if w in(1,2) else 0)+sum(c[u]*c[u^w] for u in range(4) if loud or (u and u^w and w)) for w in range(4)]
        t=sum(c); row.append(' '.join('%.3f'%(k/t) for k in c))
    print('one x, one y, %s: shares of neither, x, y, both:'%('silent ones make too' if loud else 'only others make')); print('   '+' | '.join(row))
