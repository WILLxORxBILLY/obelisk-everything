# All readings that keep the meaning, last, and go with the turns from both sides: the ways to take together the things that are left (meaning, sign, made or not).
import importlib.util,itertools
from collections import Counter
sp=importlib.util.spec_from_file_location('h','/home/user/obelisk-everything/framework-20261223/checks/HowManyAnswers.py'); h=importlib.util.module_from_spec(sp); sp.loader.exec_module(h)
def views(E,n):
    B=h.Bn(E,n); S,M,mul,find=h.run([1<<i for i in range(n)],B,False,4000,(0,1)); st=[find(i) for i in range(n)]
    op={k:find(v) for k,v in mul.items()}
    def close(pairs):
        P={s:s for s in S}
        def f(a):
            while P[a]!=a: a=P[a]
            return a
        todo=list(pairs)
        while todo:
            a,b=todo.pop(); a,b=f(a),f(b)
            if a==b: continue
            P[max(a,b)]=min(a,b)
            g={}
            for (u,v),w in op.items():
                k=(f(u),f(v))
                if k in g and f(g[k])!=f(w): todo.append((g[k],w))
                g.setdefault(k,w)
        return tuple(f(s) for s in S)
    pr=[close([(a,b)]) for a,b in itertools.combinations(S,2) if M[a]==M[b]]; base=set(pr); allc={tuple(S)}|base; fr=set(base)
    while fr:
        nx=set()
        for x in fr:
            for y in base:
                z=close([(S[i],x[i]) for i in range(len(S))]+[(S[i],y[i]) for i in range(len(S))])
                if z not in allc: allc.add(z); nx.add(z)
        fr=nx
    ix={s:i for i,s in enumerate(S)}
    kinds=Counter()
    for z in allc:
        made=[s for s in S if s not in st]; sign=any(z[ix[a]]!=z[ix[b]] for a,b in itertools.combinations(made,2) if M[a]==M[b])
        alone=sum(1 for s in st if sum(z[ix[t]]==z[ix[s]] for t in S)==1); kinds[(sign,alone)]+=1
    return len(allc),dict(sorted(kinds.items()))
for name,E,n in [('one pair',[(0,1)],2),('three in a row',[(0,1),(1,2)],3),('three, each other to the rest',[(0,1),(1,2),(0,2)],3),('four in a row',[(0,1),(1,2),(2,3)],4),('a star of four',[(0,1),(0,2),(0,3)],4)]:
    c,k=views(E,n); print(f'{name}: {c} readings = 2 x 2^{n}: {c==2*2**n} | (sign read, start items told from made ones): how many {k}',flush=True)
