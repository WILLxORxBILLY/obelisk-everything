"""Choice-free makers f(x1..xn) commuting with all turns: exhaustive count on one pair for n=1,2 and check values lie in the span; J = all act together."""
import itertools
B=lambda a,b:((a&1)&(b>>1))^((a>>1)&(b&1)); T=lambda a,x:x^(a if B(x,a) else 0)
for n in(1,2):
    tup=list(itertools.product(range(4),repeat=n)); seen={}; total=1
    for t in tup:
        if t in seen: continue
        orb={t};st=[t]
        while st:
            u=st.pop()
            for a in(1,2,3):
                v=tuple(T(a,x) for x in u)
                if v not in orb: orb.add(v);st.append(v)
        # values allowed at t: fixed by the stabiliser (closure over group of order 6)
        G=[(0,1,2,3)]
        for g in G:
            for a in(1,2,3):
                h=tuple(T(a,g[x]) for x in range(4))
                if h not in G: G.append(h)
        fix=[z for z in range(4) if all(g[z]==z for g in G if tuple(g[x] for x in t)==t)]
        span={0}
        for x in t: span|={s^x for s in span}
        assert set(fix)==span; total*=len(fix)
        for o in orb: seen[o]=1
    print("one pair,",n,"items: choice-free makers",total,"; every value is a sum of the given items: True")
# joint action from the process of step 58
p,q,r=1,1,0; 
for k in range(6):
    J=[x^((p*B(x,1)%2)*1)^((q*B(x,2)%2)*2)^((r*B(x,3)%2)*3) for x in range(4)]
    print("round",k,"counts",(p,q,r) if k<5 else "...","all act together sends a,b,a+b to",J[1:],"merges" if len(set(J))<4 else "keeps apart"); p,q,r=p+2*q*r,q+2*p*r,r+2*p*q
