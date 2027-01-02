import io,contextlib
with contextlib.redirect_stdout(io.StringIO()):
    exec(open("c2_rt.py").read())
from collections import Counter
def report(nm,n,st,lg,regs,gen,greedyset):
    full=(1<<n)-1
    eq=Counter(); joint=Counter(); sym=True
    for A in regs:
        da,db,z=alg(n,st,lg,A); eq[S(st,A,n)-gen(A)]+=1
        k=greedyset(A); joint[(da-2*k>0, z)]+=1
        ar=S(st,A,n)-(da+z)/2; br=S(st,full&~A,n)-(db+z)/2; sym&=(ar==br)
    print(f"{nm}: regions {len(regs)}; S(A)-min over cuts(legs+bulk): {dict(eq)}; (joint question beyond tile wedge?, centre)->count {dict(joint)}; same area constant from A and complement: {sym}")
# two tiles
(n2,st2,lg2),_=twotile()
def gen2(A):
    a=bin(A&15).count('1'); b=bin(A>>4).count('1')
    return min((4-a if s1 else a)+(4-b if s2 else b)+(s1!=s2)+s1+s2 for s1 in(0,1) for s2 in(0,1))
def gr2(A):
    a=bin(A&15).count('1'); b=bin(A>>4).count('1'); o1=a>=3;o2=b>=3
    for _ in range(2): o1=o1 or a+o2>=3; o2=o2 or b+o1>=3
    return o1+o2
report("two pentagons",n2,st2,lg2,range(256),gen2,gr2)
def gen(A):
    a=tiles(A); best=99
    for c in(0,1):
        tot=c
        for t in range(5): tot+=min((4-a[t])+1+(c!=1), a[t]+(c!=0))
        best=min(best,tot)
    return best
def gr(A):
    c,o=greedy(A); return c+sum(o)
report("star, all 380 arcs",n,st,lg,arcs,gen,gr)
report("star, 3000 random regions",n,st,lg,rnd,gen,gr)
# example: which joint question
for A in arcs:
    da,db,z=alg(n,st,lg,A)
    if da-2*gr(A)>0 and z==0:
        gens=st+[g for p in lg for g in p]; loc=supported(gens,A,n)
        # logical content of loc
        ss=[enc(v,n) for v in st]
        out=set()
        for v in span(loc) if len(loc)<=12 else loc:
            c=tuple((B(v,lz),B(v,lx)) for (lx,lz) in lg)
            out.add("".join("IXZY"[x|(y<<1)] for x,y in c))
        print("arc with legs per tile",tiles(A),"recovers bulk words (order centre,0,1,2,3,4):",sorted(out)[:16]); break
