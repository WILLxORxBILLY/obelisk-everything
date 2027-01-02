# Waiting: a part acts only when no part it touches has done fewer; at a tie a fixed order says who goes first. A tie order is an arrow on each link (u -> v: u first). A part acts if all its arrows point away from it; then they all turn round.
# Two tie orders are "the same but for the beginning" if one comes out of the other by acts.
import itertools
def study(name,n,E):
    left=set(itertools.product((0,1),repeat=len(E))); dead=0; classes=[]
    def moves(o):
        for p in range(n):
            I=[i for i,(a,b) in enumerate(E) if p in (a,b)]
            if I and all((E[i][0]==p)==(o[i]==0) for i in I): yield tuple(1-x if i in I else x for i,x in enumerate(o))
    def loop(o):
        A=[(a,b) if x==0 else (b,a) for (a,b),x in zip(E,o)]; V=set(range(n))
        while True:
            S={v for v in V if not any(b==v and a in V for a,b in A)}
            if not S: return bool(V)
            V-=S
    good={o for o in left if not loop(o)}; bad=len(left)-len(good); stuck=0
    while good:
        o=good.pop(); C={o}; Q=[o]
        while Q:
            for q in moves(Q.pop()):
                if q not in C: C.add(q); Q.append(q)
        good-=C; classes.append(len(C))
    print(name,'| tie orders',2**len(E),'| go round in a loop, so some parts never act',bad,'| the rest: kinds that acts do not carry into one another',len(classes),sorted(classes))
study('two parts',2,[(0,1)]); study('row of four',4,[(0,1),(1,2),(2,3)]); study('star of four',4,[(0,1),(0,2),(0,3)]); study('row of seven',7,[(i,i+1) for i in range(6)])
study('ring of three',3,[(0,1),(1,2),(2,0)]); study('ring of four',4,[(0,1),(1,2),(2,3),(3,0)]); study('ring of five',5,[(i,(i+1)%5) for i in range(5)]); study('ring of six',6,[(i,(i+1)%6) for i in range(6)])
study('four, all touching',4,list(itertools.combinations(range(4),2)))
study('two rings of four, side by side',6,[(0,1),(1,2),(3,4),(4,5),(0,3),(1,4),(2,5)])
