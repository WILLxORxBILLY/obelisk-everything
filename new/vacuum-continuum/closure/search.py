"""Independent finite model check. Search controller tables, without assuming state is canonical."""
from itertools import permutations,combinations
from functools import reduce
import z3 as z
assert __debug__
n=4
V=range(n);pairs=list(combinations(V,2))
W=[w for k in range(5) for w in permutations(V,k)]
bits=(0,1)
def mask(w):return sum(1<<i for i in w)
def var(s):return z.Bool(s)
def solve():
    s=z.Solver()
    live={(w,p):var(f'live_{w}_{p}') for w in W for p in bits}
    def aff(a):
        coeff=[var(f'{a}_{i}') for i in range(n+2)]
        return {(x,p):reduce(z.Xor,[coeff[i] for i in range(n+2) if (x+(p<<n)+(2<<n))>>i&1]) for x in range(16) for p in bits}
    app={i:aff(f'append{i}') for i in V}
    guard={ij:{(x,p):var(f'admit{ij}_{x}_{p}') for x in range(16) for p in bits} for ij in pairs}
    flip={ij:aff(f'changed{ij}') for ij in pairs}
    tag={ij:aff(f'update{ij}') for ij in pairs}
    def next_state(w,T):
        return z.If(T,live[w,1],live[w,0])
    rank={(w,p):z.BitVec(f"depth_{w}_{p}",8) for w in W for p in bits}
    initial=var("initial")
    s.add(z.If(initial,live[(),1],live[(),0]))
    for w in W:
        for p in bits:
            pred=[] if w else [initial==bool(p)]
            for q in bits:
                if w:
                    v=w[:-1]
                    pred.append(z.And(live[v,q],z.ULT(rank[v,q],rank[w,p]),app[w[-1]][mask(v),q]==bool(p)))
                for e in pairs:
                    i,j=e
                    for take in bits:
                        v=tuple(j if x==i else i if x==j else x for x in w) if take else w
                        pred.append(z.And(live[v,q],z.ULT(rank[v,q],rank[w,p]),guard[e][mask(v),q]==bool(take),tag[e][mask(v),q]==bool(p)))
            s.add(z.Implies(live[w,p],z.Or(*pred)))
    # Every live state has a finite history by strictly decreasing predecessor rank. Every list is insertable.
    for w in W:
        s.add(z.Or(live[w,0],live[w,1]))
        for p in bits:
            old=live[w,p]
            a=(mask(w),p)
            for i in V:
                if i not in w:s.add(z.Implies(old,next_state(w+(i,),app[i][a])))
            for e in pairs:
                i,j=e
                rev=tuple(j if x==i else i if x==j else x for x in w)
                g=guard[e][a];t=tag[e][a]
                s.add(z.Implies(old,flip[e][a]==(g if mask(w)!=mask(rev) else z.BoolVal(False))))
                s.add(z.Implies(old,z.If(g,next_state(rev,t),next_state(w,t))))
    def dispute(x,y):return z.And(*[z.Not(z.And(live[x,p],live[y,p])) for p in bits])
    first=dispute((0,1,2,3),(1,0,2,3))
    second=dispute((2,3,0,1),(3,2,0,1))
    # Necessary weak connectivity, even allowing distinct histories to supply different edges.
    active={e:z.Or(*[z.And(live[(i,),p],guard[e][1<<i,p]) for i in e for p in bits]) for e in pairs}
    for cut in range(1,15):
        s.add(z.Or(*[active[i,j] for i,j in pairs if ((cut>>i)^(cut>>j))&1]))
    s.add(first)
    multi=z.Or(*[z.And(live[w,0],live[w,1]) for w in W])
    def check(name,condition,expect):
        s.push();s.add(condition);r=s.check()
        print(name,r,flush=True);assert r==expect
        s.pop()
    # ask if opposite unqueried orders can collide
    reverse=z.Not(dispute((1,2,0,3),(2,1,0,3)))
    check('one dispute admits a collapsed exchange',reverse,z.sat)
    check('one dispute and nonpath active graph',z.Or(z.PbEq([(a,1) for a in active.values()],3)==False,
        *[z.And(*[active[e] for e in pairs if i in e]) for i in V]),z.unsat)
    check('one dispute and violation of singleton switching',z.Or(*[
        z.And(live[w,p],z.Xor(tag[i,j][mask(w),p],bool(p))!=z.And(flip[i,j][mask(w),p],z.Xor(live[(i,),1],live[(j,),1])))
        for w in W for p in bits for i,j in pairs]),z.unsat)
    check('arbitrary permission on empty pair',z.And(live[(),0],guard[0,1][0,0]),z.sat)
    def panel(edges):
        return z.And(*[dispute((i,j)+tail,(j,i)+tail) for i,j in edges for tail in permutations(set(V)-{i,j})])
    check('all common-address questions yet collision',z.And(panel([(0,1),(0,2),(0,3)]),reverse),z.sat)
    check('triangular questions and hidden variation',z.And(panel([(0,1),(0,2),(1,2)]),multi),z.unsat)
    s.add(second)
    check('two disputes feasible',True,z.sat)
    check('history-dependent tag on any list',multi,z.unsat)
    check('unpriced guard differs on a nonempty addressed pair',z.Or(*[
        z.And(live[w,p],guard[i,j][mask(w),p]!= (active[i,j] if (i in w)!=(j in w) else z.BoolVal(False)))
        for w in W for p in bits for i,j in pairs if i in w or j in w]),z.unsat)
    canonical=[]
    for order in permutations(V):
        if order[0]>order[-1]:continue
        E={tuple(sorted(e)) for e in zip(order,order[1:])}
        u,v=order[:2]
        a=live[(),1]
        b=z.Xor(live[(u,v),1],live[(v,),1])
        b=z.Xor(b,live[(u,),1])
        cond=[active[e] for e in E]
        for w in W:
            k=len(w)
            parity=sum(order.index(i)>order.index(j) for i,j in combinations(w,2))%2
            t=reduce(z.Xor,[live[(x,),1] for x in w],z.BoolVal(bool(parity)))
            if (k+1)%2:t=z.Xor(t,a)
            if k*(k-1)//2%2:t=z.Xor(t,z.Xor(a,b))
            cond.append(t==live[w,1])
        canonical.append(z.And(*cond))
    check("any deviation from normal form",z.Not(z.Or(*canonical)),z.unsat)
    # No tag classification is given to the solver. Test every possible active graph.
    found=set()
    while s.check()==z.sat:
        model=s.model()
        edges=tuple(e for e in pairs if z.is_true(model.eval(active[e])))
        found.add(edges)
        s.add(z.Or(*[active[e]!=(e in edges) for e in pairs]))
    assert s.check()==z.unsat and len(found)==12
    print('exact active graphs',len(found))
print('z3',z.get_version_string())
solve()
