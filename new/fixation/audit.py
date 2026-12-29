"""Independent finite checks. No evaluator or Lean invocation."""
import json
from itertools import product
from collections import Counter, defaultdict
from pathlib import Path

def table(n):
    def bit(x, i):
        return (x >> i) & 1
    def bil(x,y):
        return sum(bit(x,i) * bit(y,i^1) for i in range(n)) % 2
    V=range(1<<n)
    return V, [[bil(x,y) for y in V] for x in V]

def actors(n):
    V,B=table(n)
    pairs=[(r,s) for r in V for s in V if B[r][s]]
    spans={frozenset({0})}
    for m in V:
        spans |= {S.union(x^m for x in S) for S in spans}
    c=Counter()
    for S in sorted(spans,key=sorted):
        marks={x:tuple(B[m][x] for m in sorted(S)) for x in V}
        groups=defaultdict(set)
        for r,s in pairs:
            groups[marks[r],marks[s]].add((r,s))
        for p,x in pairs:
            if p not in S: continue
            c["contexts"]+=1
            cls=groups[marks[p],marks[x]]
            if any(t!=p for t,_ in cls) or len(cls)<2: continue
            c["hidden"]+=1
            assert len(cls)==2
            ((_,y),)=cls-{(p,x)}
            assert B[x][y]
            for u in (x,y):
                allowed=[]
                for m in V:
                    c["actor_trials"]+=1
                    if B[m][u] and (p,m^u) in cls:
                        allowed.append(m)
                        assert m^u!=u and B[u][m^u]
                assert allowed==[x^y]
            c["p_is_actor" if p==x^y else "p_leaves"]+=1
    return dict(sorted(c.items()))

def inventories():
    # Each old nonzero row has zero or one name. The sole necessary
    # old partner here is x. A separate activation of p is not presumed.
    V,B=table(4)
    x,y=10,14
    c=Counter()
    for mask in range(1<<15):
        if not (mask & (1<<(x-1))): continue
        A={u for u in V if u and mask & (1<<(u-1))}
        c["inventories"]+=1
        # Build up to two new layers from the actual positive pair table.
        first=[(u,v,u^v) for u in A for v in A if B[u][v] and u^v in (x,y)]
        # Depth two may use another old item or two layer-one items.
        d2=[]
        for u,v,r in first:
            for s in A|{w for a,b,w in first}:
                if not B[r][s] or r^s not in (x,y): continue
                d2.append((r,s,r^s))
                assert s in A and s==x^y and r!=r^s
            assert B[u][r] and B[v][r]
        assert bool(d2)==((x^y) in A)
        if d2: c["depth_two"]+=1
        elif first: c["only_depth_one"]+=1
        else: c["no_product"]+=1
    return dict(sorted(c.items()))

def histories():
    V,B=table(2)
    def witness(start,w):
        # Use a syntax tree as each item name. Occurrences are counted
        # separately. Signed or externally labelled marks are not supplied.
        items={"u":start,"v":3^start}
        p=("u","v")
        old=(p,"v")
        twin=(p,"u")
        trace=[]
        answers=[]
        def emit(q):
            l,r=q
            assert l in items and r in items and B[items[l]][items[r]]
            t=items[l]^items[r]
            assert B[items[l]][t] and B[items[r]][t]
            items[q]=t
            trace.append(q)
            return t
        emit(p)
        emit(twin)
        last=emit(old)
        assert last==start
        memory=set(items)
        outcomes=[]
        for bit in w:
            r=emit((old,twin)[bit])
            assert set(items)==memory
            assert B[items[p]][r]==1
            outcomes.append(r)
            answers.append(B[last][r])
            last=r
        comparisons=tuple(B[i][j] for i in items.values() for j in items.values())
        return outcomes,answers,comparisons,trace
    c=Counter()
    for n in range(13):
        seen=set()
        for w in product((0,1),repeat=n):
            a,b=witness(1,w),witness(2,w)
            assert a[1:]==b[1:]
            assert all(B[u][v] for u,v in zip(a[0],b[0]))
            changes=[i^j for i,j in zip((0,)+w,w)]
            assert a[1]==changes
            assert len(a[-1])==n+3
            seen.add(tuple(a[0]))
            c["words"]+=1
            c["positive_steps_after_setup_in_both_worlds"]+=2*n
        assert len(seen)==2**n
    c["max_length"]=12
    return dict(c)

def native():
    results={}
    for name in ("RetainOrUse","RequiredActor","Relative"):
        data=json.loads((Path(__file__).resolve().parent/"evidence"/(name+".json")).read_text())
        result=data["payload"]["result"]
        assert all(x["satisfied"] for x in result["judgments"])
        records=result["values"]
        results[name]=len(result["judgments"])
        if name=="RetainOrUse":
            assert records["changed"]==[0,0,1,1] and records["hit"]==[1]*4
        elif name=="Relative":
            for i,(s,u,v,w) in enumerate(product((0,1),repeat=4)):
                assert [records[k][i] for k in ("initial","first","second","third")]==[s,s^u,s^v,s^w]
                assert [records[k][i] for k in ("c1","c2","c3")]==[u,u^v,v^w]
                assert [records[k][i] for k in ("r1","r2","r3")]==[u,v,w]
        else:
            assert records["passes"]==[0]*3+[1]+[0]*12
    return results

if __name__=="__main__":
    if not __debug__: raise ValueError("Run without -O")
    print(json.dumps(dict(native=native(),rank2=actors(2),rank4=actors(4),
                          inventories=inventories(),histories=histories()),indent=2))
