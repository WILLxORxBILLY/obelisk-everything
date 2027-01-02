import itertools, random
mv=[(1,0),(0,1),(-1,1),(-1,0),(0,-1),(1,-1)]   # ways 0..5, 60 degrees apart, a0+a2=a1
def add(p,d): return (p[0]+d[0],p[1]+d[1])
def rowlink(S,a,par):
    d=mv[a]; w=[(a+1)%6,(a+2)%6,(a+4)%6,(a+5)%6]; sg={w[0]:1,w[1]:-1,w[2]:-1,w[3]:1}; tw={w[0]:w[1],w[1]:w[0],w[2]:w[3],w[3]:w[2]}
    N=set(S); done=set()
    for (p,k) in S:
        co=p[0] if a==0 else p[1]; q=p if co%2==par else add(p,(-d[0],-d[1]))
        if q in done: continue
        done.add(q); e=add(q,d); at=[(x,k) for x in (q,e) for k in w if (x,k) in S]
        if at and sum(sg[k] for _,k in at)==0:
            for t in at: N.discard(t)
            for x,k in at: N.add((x,tw[k]))
    return N
def beat(S,order,pars=(0,1)):
    for a in order:
        for p in pars: S=rowlink(S,a,p)
    return {(add(p,mv[k]),k) for p,k in S}
def shape(S):
    m=min(p for p,_ in S); return frozenset(((p[0]-m[0],p[1]-m[1]),k) for p,k in S),m
if __name__=="__main__":
    import sys
    # in ways with x=mv0, x+y=mv1, y=mv2 : -x=3, -(x+y)=4, y=2 at (0,1)_{xy}; coordinates p = i x + j y -> (i,0)+j(-1,1)
    xy=lambda i,j:(i-j,j)
    B={(xy(0,0),3),(xy(0,0),4),(xy(0,1),2),(xy(1,0),5),(xy(1,1),0),(xy(1,1),1)}
    for order in itertools.permutations(range(3)):
        for off in itertools.product((0,1),repeat=2):
            for pars in ((0,1),(1,0)):
                T={(add(p,off),k) for p,k in B}; s=T; hist=[]
                for t in range(12):
                    s=beat(s,order,pars); hist.append(s==T)
                if any(hist): print("rows",order,"shift",off,"halves",pars,"back after",[i+1 for i,h in enumerate(hist) if h][:4])
