"""Exact binary incidence-width controls. Run with python3 -B width_check.py."""
from collections import deque
import importlib.util
from itertools import product, permutations
from pathlib import Path

# Only the previously published graph builder and decomposition checker.
path = Path(__file__).resolve().parents[1]/'blueprint-one'/'width_check.py'
spec = importlib.util.spec_from_file_location('width05',path)
w = importlib.util.module_from_spec(spec)
spec.loader.exec_module(w)


def up(x, d):
    return (x+d-1)//d


def pow2(k):
    return 1 << (k-1).bit_length()


def chain(x,j,r,e):
    return x+e+j-((x-1+(e<<r)) % (1<<j)).bit_count()


def split_sum(x,j,r,e):
    total = 0
    for h in range(j):
        if r==h:
            x+=e
        x=up(x,2)
        total+=x
    return x+total


def pair(i,e,s):
    m=1<<(s-1)
    j=s+2*i
    return (('P',j,j-2,e), ('A',m-i-e-1), ('R',m))


def clause(literals,s):
    m=1<<(s-1)
    gates=[]
    u=0
    for i,e in literals:
        p=1-u%2
        u+=p
        assert u%2 and u<m
        t=u+s-(m-1+u).bit_count()
        assert t>u-1+s-(m-2+u).bit_count()
        u=t+i+e
        j=s+2*i-1
        gates.extend([('A',p),('P',j,j-1,e)])
    assert u<m
    return (*gates,('A',m-u+1),('R',m))


def eval_plan(y,plan):
    for k,*data in plan:
        if k=='A':
            y+=data[0]
        elif k=='P':
            y=chain(y,*data)
        else:
            assert k=='R'
            y=data[0]*up(y,data[0])
    return y


def arithmetic():
    a=0
    for j in range(1,10):
        for r in range(j):
            for e in (0,1):
                for x in range(1,2*(1<<j)+1):
                    assert split_sum(x,j,r,e)==chain(x,j,r,e)
                    a+=1
    total=0
    for n in range(3,6):
        m=pow2(64*(n+4))
        s=m.bit_length()
        for pairs in product(range(4),repeat=n):
            y=m+2*m*sum(p*4**i for i,p in enumerate(pairs))
            penalties=[eval_plan(y,pair(i,e,s))-y for i in range(1,n+1) for e in (0,1)]
            ok=all(p in (1,2) for p in pairs)
            assert min(penalties)>=m
            assert (max(penalties)==m)==ok
            if ok:
                for loc in permutations(range(1,n+1),3):
                    for signs in product((0,1),repeat=3):
                        terms=list(zip(loc,signs))
                        bad=all((pairs[i-1]&1)==e for i,e in terms)
                        assert eval_plan(y,clause(terms,s))==y+m*(1+bad)
                        total+=1
    print("Checked",a,"injected chains, 1344 base-four words and",total,"signed clauses")


def whole():
    # Price full reductions arithmetically, including all repeated guards.
    n=3
    m=pow2(64*(n+4))
    s=m.bit_length()
    k=s+2*n
    B=1<<k
    allsigns=list(product((0,1),repeat=3))
    for signs in (allsigns[:-1],allsigns):
        t=2*n+len(signs)
        g=t*m+1
        reps=3*(k+2)
        baseline=(g+t)*m
        C0=reps*baseline
        H=pow2(C0+k+3)
        C=H-k-2
        F=pow2((g+t)*reps+1)
        tests=[pair(i,e,s) for i in range(1,n+1) for e in (0,1)]
        tests.extend(clause(list(enumerate(sg,1)),s) for sg in signs)
        assert len(tests)==t
        yes=0
        for y in range(1,B+1):
            guard=2*m*up(y+m,2*m)-y
            if guard>m:
                assert guard*g>baseline
                continue
            assert y%(2*m)==m
            excess=sum(eval_plan(y,plan)-y for plan in tests)+g*guard-baseline
            assert excess>=0
            w0=y//(2*m)
            val=tuple((w0>>(2*i))&3 for i in range(n))
            ok=all(a in (1,2) for a in val) and tuple(a&1 for a in val) not in signs
            assert (excess==0)==ok
            if ok:
                yes+=1
                z=B*(H-2)+y
                assert z-sum(up(z,1<<i) for i in range(1,k+1))>=C
        assert yes==int(len(signs)==7)
        assert C+reps>=H+2 and C>=C0
        print("Symbolic closure, clauses",len(signs),"period",B,"fanout",F,
              "baseline",C0,"H",H,"zero-excess residues",yes)


def plus(c):
    def add(g,u,ports):
        v=ports['r']
        items=[]
        for _ in range(c):
            h,a=g.new(),g.new(True)
            g.link(h,a)
            g.link(u,a)
            items.append((u,a,h))
            u=a
        g.link(u,v)
        root=g.bag([u,v])
        for x,a,h in reversed(items):
            root=g.bag([x,v,a],root,g.bag([a,h]))
        return root
    return {'r'},add


def serial(plans):
    if len(plans)==1:
        return plans[0]
    def build(g,u,ports):
        a=g.new(True)
        left=plans[0][1](g,u,{'r':a})
        right=serial(plans[1:])[1](g,a,ports)
        return g.bag([u,a,ports['r']],left,right)
    return {'r'},build


def prefix(j,r,e):
    def build(g,u,ports):
        start=u
        if e and r==0:
            a,h=g.new(True),g.new()
            g.link(u,a)
            g.link(h,a)
            u=a
        branch=w.wire('r') if j==1 else prefix(j-1,r-1,e)
        root=g.tree(u,ports,[w.wire('r'),branch])
        if u!=start:
            root=g.bag([start,u,ports['r']],root,g.bag([u,h]))
        return root
    return {'r'},build


def expanded(plan):
    modules=[]
    for k,*data in plan:
        if k=='P':
            modules.append(prefix(*data))
        elif k=='R':
            modules.append(w.divider(data[0]))
        else:
            modules.append(plus(data[0]))
    return serial(modules)


def colored():
    # Smaller low field than the general proof, explicitly adequate on this
    # instance. Full physical modules with aligned inputs. Repeated guards
    # and long cost amplifier are tested symbolically in whole().
    n,m,s=3,64,7
    b=6
    assert 3*(s+n+2)<m
    tests=[pair(i,e,s) for i in range(1,n+1) for e in (0,1)]
    tests+=[clause([(1,0),(2,1),(3,0)],s), (('A',m),('R',2*m))]
    leaves=[expanded(t) for t in tests]+[w.loss(b)]+[w.wire('r')]*7
    assert len(leaves)==16
    g=w.Model()
    hub=g.new(True)
    g.tree(hub,{'r':hub},leaves)
    q=8
    raw=len(g.loop)
    labels=[0]*raw
    seen=set()
    for src,dst in g.wires:
        if src==0:
            labels.extend(1-(j%2) for j in range(q-1))
        elif g.loop[src] or src in seen:
            labels.append(1)
        seen.add(src)
    widths,pred=g.color(q)
    assert widths[0]<=2 and widths[1]<=2 and widths[2]<=8
    assert len(labels)==len(pred)
    # Remove self-loops algebraically and fix X. Evaluate every remaining
    # node once in topological order.
    out=[[] for _ in pred]
    for i,sources in enumerate(pred):
        for j in sources:
            if j!=i:
                out[j].append(i)
    deg=[len(S)-int(i in S) for i,S in enumerate(pred)]
    stack=deque([0]+[i for i in range(1,len(pred)) if not deg[i]])
    order=[]
    while stack:
        u=stack.popleft()
        order.append(u)
        for v in out[u]:
            if v:
                deg[v]-=1
                if deg[v]==0:
                    stack.append(v)
    assert len(order)==len(pred)
    checked=0
    for digits in ((1,1,1),(2,1,2),(0,1,1),(3,2,2)):
        y=m+2*m*(4**8 + sum(p*4**i for i,p in enumerate(digits)))
        x=16*y
        cap=[1]*len(pred)
        cap[0]=x
        for u in order[1:]:
            S=pred[u]
            cap[u]=max(1,up(sum(cap[v] for v in S if u!=v),2-int(u in S)))
        expected=sum(eval_plan(y,t) for t in tests)+7*y+sum(up(y,1<<j) for j in range(1,b+1))
        assert sum(cap[j] for j in pred[0] if j!=0)==expected<=x
        assert q*x<=sum(cap)<=(q+len(cap)-q)*x
        forward={}
        for t,S in enumerate(pred):
            offset=0
            for j in sorted(S):
                key=(j,labels[t])
                assert key not in forward
                forward[key]=(t,offset)
                offset+=cap[j]
            assert offset<=2*cap[t]
        for (j,a),(t,k0) in forward.items():
            for z in {0,cap[j]-1}:
                copy,d=divmod(k0+z,2)
                assert copy<cap[t]
                wire=2*copy+d
                start=0
                for prev in sorted(pred[t]):
                    if wire<start+cap[prev]:
                        assert (prev,wire-start,labels[t])==(j,z,a)
                        break
                    start+=cap[prev]
                else:
                    raise AssertionError("invalid endpoint")
                checked+=1
    print("Colored check, labels",len(pred),"widths (state, incidence, primal)",widths,
          "four words, endpoint reversals",checked)


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError("Run without -O")
    arithmetic()
    whole()
    colored()

