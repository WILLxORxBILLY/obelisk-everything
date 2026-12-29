"""Step 120. Python standard library only. Agent-written, Dec 29, 2026.
All readings that keep the meaning, last, and go with the turns from both sides, for every kind of linked start with independent items, up to four items and the row of five.
Every such reading takes some of the things together that are left (meaning, sign, made or not: HowManyAnswers.py), so that alike makers still give alike results. All ways to do
that are listed: each is a joining of ways that begin with one pair of things."""
import importlib.util,itertools,os,sys
from collections import Counter
sys.dont_write_bytecode=True
_s=importlib.util.spec_from_file_location('EveryStart',os.path.join(os.path.dirname(os.path.abspath(__file__)),'EveryStart.py')); E=importlib.util.module_from_spec(_s); _s.loader.exec_module(E)
def readings(g,n):
    S,M,mul,find=E.run([1<<i for i in range(n)],E.Bn(list(g),n),False,4000,(0,1)); st=[find(i) for i in range(n)]; op=[(u,v,find(w)) for (u,v),w in mul.items()]; ix={s:i for i,s in enumerate(S)}
    def close(pairs):
        P={s:s for s in S}
        def f(a):
            while P[a]!=a: a=P[a]
            return a
        todo=list(pairs)
        while todo:
            while todo:
                a,b=todo.pop(); a,b=f(a),f(b)
                if a!=b: P[max(a,b)]=min(a,b)
            t={}
            for u,v,w in op:
                k=(f(u),f(v)); w=f(w)
                if t.setdefault(k,w)!=w: todo.append((t[k],w))
        return tuple(f(s) for s in S)
    base={close([(a,b)]) for a,b in itertools.combinations(S,2) if M[a]==M[b]}; every={tuple(S)}|base; new=set(base)
    while new:
        nx={close(list(zip(S,x))+list(zip(S,y))) for x in new for y in base}-every; every|=nx; new=nx
    made=[s for s in S if s not in st]; kinds=Counter()
    for z in every:
        sign=any(z[ix[a]]!=z[ix[b]] for a,b in itertools.combinations(made,2) if M[a]==M[b]); apart=sum(1 for s in st if sum(z[ix[t]]==z[ix[s]] for t in S)==1); kinds[(sign,apart)]+=1
    return len(every),kinds
if __name__=='__main__':
    todo=[(n,g) for n in (2,3,4) for g,_ in E.kinds(n,E.starts(n))]+[(5,frozenset((i,i+1) for i in range(4)))]
    for n,g in todo:
        c,k=readings(g,n); assert c==2*2**n and k[(True,0)]==k[(True,n)]==k[(False,0)]==k[(False,n)]==1
        print(f'{n} start items, {len(E.made(n,E.Bn(list(g),n)))} meanings: {c} readings = 2 x 2^{n}. Sign or not, and for each start item: told from the made things or not. Four single out no start item',flush=True)
