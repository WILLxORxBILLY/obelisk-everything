"""Writes 16_one_fact_let_go files. obelisk-lang decides every judgment."""
src=open('../ChangeScan.py').read();ns={};exec(src[:src.index("rng=random.Random(4)")],ns)
rd=lambda n,v:f"read {n} = [{', '.join(map(str,v))}]"
for n,name,head,lim in((2,'16a_closed_is_forced','# Two witnesses (closed). For each full set of facts and each fact let go: every act that leaves the kept facts alone is one act, apart from them. Forced.',99),(3,'16b_open_is_free','# Three witnesses (open: one is left). For 15 full sets and each fact let go: the act that could fill the gap is not decided. Free.',15)):
    B,size=ns['setup'](n);N=4**n;L=[head,"model Words {\n  case ["+", ".join(f"c{i}" for i in range(N))+"]\n}"];k=0
    for sp in ns['full_sets'](n)[:lim]:
        for K in ns['kept'](tuple(sorted(sp))):
            f=next(x for x in sp if x not in K);can=[a for a in range(N) if size(a)%2 and not any(B(a,x) for x in K) and B(a,f)]
            a=can[0];co={a^x for x in K}
            L+=[rd(f'could{k}',[int(size(w)%2 and not any(B(w,x) for x in K) and B(w,f)) for w in range(N)]),rd(f'this{k}',[int(w in co) for w in range(N)]),f'prove force(could{k}, 1, this{k}, '+('1)' if n==2 else '"free")')];k+=1
    open(name+'.obl','w').write("\n".join(L)+"\n");print(name,k)
