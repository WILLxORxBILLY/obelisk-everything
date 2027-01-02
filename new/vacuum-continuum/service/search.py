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
def solve(both):
    s=z.Solver()
    live={(w,p):var(f'live_{w}_{p}') for w in W for p in bits}
    def aff(a):
        coeff=[var(f'{a}_{i}') for i in range(n+2)]
        return {(x,p):reduce(z.Xor,[coeff[i] for i in range(n+2) if (x+(p<<n)+(2<<n))>>i&1]) for x in range(16) for p in bits}
    app={i:aff(f'append{i}') for i in V}
    left={i:aff(f'left{i}') for i in V}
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
                if w and both:
                    v=w[1:]
                    pred.append(z.And(live[v,q],z.ULT(rank[v,q],rank[w,p]),left[w[0]][mask(v),q]==bool(p)))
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
                if both and i not in w:s.add(z.Implies(old,next_state((i,)+w,left[i][a])))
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
    full=[w for w in W if len(w)==n]
    for w in full:s.add(z.Xor(live[w,0],live[w,1]))
    s.add(*[z.Or(*[live[w,p] for w in full]) for p in bits])
    multi=z.Or(*[z.And(live[w,0],live[w,1]) for w in W])
    def check(name,condition,expect):
        s.push();s.add(condition);r=s.check()
        print(name,r,flush=True);assert r==expect
        s.pop()
    if not both:
        check('one end, nonconstant, both disputes fail',z.And(z.Not(first),z.Not(second)),z.sat)
        return
    check('two ends, nonconstant only',True,z.sat)
    check('at least one old dispute fails',z.Not(z.And(first,second)),z.unsat)
    check('hidden histories on shorter lists',multi,z.unsat)
    check('effective guard mismatch',z.Or(*[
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
solve(False)
solve(True)
