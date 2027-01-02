import sys
sys.setrecursionlimit(10000)
# a finite lemma: things (start and made), equations between Bools; a search that splits one Bool at a time and names the equation that fails. Writes Lean.
class Lem:
    def __init__(s,name,items,made,facts=(),both=(),sums=()):
        s.name=name; s.items=items; s.made=made; T=items+[m[0] for m in made]; s.T=T; s.vars=[]; s.eq=[]
        def var(x):
            if x not in s.vars: s.vars.append(x)
            return ('v',x)
        D=lambda a,b: var(a+b)
        for a in T:
            for b in T: D(a,b)
        for c,u,v in made:
            for q in 'ts':
                for r in ('00','01','10','11'): var(q+r+c)
        add=lambda n,l,r: s.eq.append((n,l,r)); K=lambda b:('k',b)
        for a in T: add('z'+a,D(a,a),K(0))
        for a,b,x in facts: add('f'+a+b,D(a,b),K(x))
        for c,u,v in made:
            tb=lambda q:[var(q+r+c) for r in ('00','01','10','11')]
            add('p'+c,D(u,v),K(1))
            for w in T: add('L'+c+w,D(c,w),('t',tb('t'),D(u,w),D(v,w)))
            for w in T: add('R'+w+c,D(w,c),('t',tb('s'),D(w,u),D(w,v)))
            add('n'+c,('o',D(c,u),D(c,v)),K(1)); add('m'+c,('o',('x',D(c,u),D(u,u)),('x',D(c,v),D(u,v))),K(1)); add('q'+c,('o',('x',D(c,u),D(v,u)),('x',D(c,v),D(v,v))),K(1))
            if c in both:
                for q in 'ts':
                    for r,b in (('01',1),('10',1),('11',0)): add('b'+q+r+c,var(q+r+c),K(b))
            if c in sums:
                for w in T: add('S'+c+w,D(c,w),('x',D(u,w),D(v,w)))
    def ev(s,e,A):
        k=e[0]
        if k=='k': return e[1]
        if k=='v': return A.get(e[1])
        if k=='o':
            a,b=s.ev(e[1],A),s.ev(e[2],A); return 1 if a==1 or (a==0 and b==1) else 0 if (a==0 and b==0) else None
        if k=='x':
            a,b=s.ev(e[1],A),s.ev(e[2],A); return None if a is None or b is None else a^b
        if k=='t':
            p,q=s.ev(e[2],A),s.ev(e[3],A); return None if p is None or q is None else s.ev(e[1][2*p+q],A)
    def fail(s,A):
        for n,l,r in s.eq:
            a,b=s.ev(l,A),s.ev(r,A)
            if a is not None and b is not None and a!=b: return n,a,b
    def prop(s,A):
        out=[]; A=dict(A)
        while True:
            hit=False
            for x in s.vars:
                if x in A: continue
                for b in (0,1):
                    A[x]=b; f=s.fail(A); del A[x]
                    if f: out.append((x,1-b,f)); A[x]=1-b; hit=True; break
                if hit:
                    f=s.fail(A)
                    if f: return A,out,f
            if not hit: return A,out,None
    def tree(s,A,depth=0):
        A,out,f=s.prop(A)
        if f: return (out,f)
        best=None
        for x in s.vars:
            if x in A: continue
            sc=[]
            for b in (0,1):
                B=dict(A); B[x]=b; B2,o,g=s.prop(B); sc.append(1000 if g else len(o))
            k=min(sc)*10+max(sc)
            if best is None or k>best[0]: best=(k,x)
        if best is None: raise Exception(s.name+": no contradiction")
        x=best[1]; return (out,x,s.tree({**A,x:0},depth+1),s.tree({**A,x:1},depth+1))
    def used(s,t,acc):
        for x,b,f in t[0]: acc.append(f[0])
        if len(t)==2: acc.append(t[1][0])
        else: s.used(t[2],acc); s.used(t[3],acc)
        return acc
    def evars(s,e,acc):
        if e[0]=='v': acc.add(e[1])
        elif e[0] in 'ox': s.evars(e[1],acc); s.evars(e[2],acc)
        elif e[0]=='t': [s.evars(z,acc) for z in e[1]]; s.evars(e[2],acc); s.evars(e[3],acc)
        return acc
    def lean(s):
        bv=lambda b:'true' if b else 'false'; pr=lambda e:{'k':lambda:bv(e[1]),'v':lambda:e[1],'o':lambda:f"({pr(e[1])} || {pr(e[2])})",'x':lambda:f"xor {pr(e[1])} {pr(e[2])}",'t':lambda:"tab "+" ".join(pr(z) for z in e[1])+f" {pr(e[2])} {pr(e[3])}"}[e[0]]()
        t=s.tree({}); us=set(s.used(t,[])); eq=[q for q in s.eq if q[0] in us]; vs=set()
        for n,l,r in eq: s.evars(l,vs); s.evars(r,vs)
        s.uv=[v for v in s.vars if v in vs]; s.ue=[q[0] for q in eq]
        L=[f"theorem {s.name} ({' '.join(s.uv)} : Bool) "+" ".join(f"({n} : {pr(l)} = {pr(r)})" for n,l,r in eq)+" : False := by"]
        def leaf(f): n,a,b=f; return f"exact Bool.noConfusion (show {bv(a)} = {bv(b)} from {n})"
        def go(t,ind):
            p=' '*ind
            for x,b,f in t[0]: L.append(p+f"obtain rfl : {x} = {bv(b)} := by cases {x} with | {bv(1-b)} => {leaf(f)} | {bv(b)} => rfl")
            if len(t)==2: L.append(p+leaf(t[1]))
            else: L.append(p+f"cases {t[1]} with"); L.append(p+"| false =>"); go(t[2],ind+2); L.append(p+"| true =>"); go(t[3],ind+2)
        go(t,2); return "\n".join(L)
    def call(s,facts={}):
        T=s.T; dv=lambda v: f"(D {v[0]} {v[1]})" if len(v)==2 and v[0] in T and v[1] in T else v
        def pf(n):
            if n in facts: return facts[n]
            k=n[0]
            if k=='z': return f"(Z {n[1]})"
            if k=='L': return f"(L{n[1]} {n[2]})"
            if k=='R': return f"(R{n[2]} {n[1]})"
            if k=='S': return f"(S{n[1]} {n[2]})"
            return n
        return f"{s.name} "+" ".join(dv(v) for v in s.uv)+" "+" ".join(pf(n) for n in s.ue)
