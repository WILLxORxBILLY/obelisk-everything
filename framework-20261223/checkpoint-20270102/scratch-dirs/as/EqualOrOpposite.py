"""Step 116: the facts that EqualOrOpposite-proof.md uses, tested. Python standard library only. Agent-written, Dec 29, 2026.
(1) every kind of linked start up to six items has a tree in it, and makes either all charged meanings that are not silent (when the tree holds E6), or what a row with
its last item copied makes. (2) that second set, written as pairs of points with a silent part, for rows and copies up to nine items: its planes, its loops, and no extra bit.
(3) start items that are not independent: x, y and a third one that means x + y."""
import importlib.util,itertools,os,sys
sys.dont_write_bytecode=True
_s=importlib.util.spec_from_file_location('EveryStart',os.path.join(os.path.dirname(os.path.abspath(__file__)),'EveryStart.py')); E=importlib.util.module_from_spec(_s); _s.loader.exec_module(E)
def is_tree(g,n): return len(g)==n-1          # linked graphs only
def holds_e6(g,n):
    N=[{j for e in g for j in e if i in e and j!=i} for i in range(n)]
    return any(len(set(arm[0] for arm in arms))==3 and len({x for a in arms for x in a}|{c})==6
        for c in range(n) for arms in itertools.combinations([(a,b) for a in N[c] for b in N[a]-{c}],3)) or any(
        len({c,p,q,r,p2,q2})==6 for c in range(n) for p,q,r in itertools.permutations(N[c],3) for p2 in N[p]-{c} for q2 in N[q]-{c})
def silent(v,n,B): return all(B(v,1<<i)==0 for i in range(n))
def charge(v,g,n): return (bin(v).count('1')+sum(1 for i,j in g if v>>i&1 and v>>j&1))%2
def row(n,m):
    """a row of n items, the last one copied m more times"""
    return frozenset([(i,i+1) for i in range(n-1)]+[(n-2,n+k) for k in range(m)])
if __name__=='__main__':
    for n in range(2,7):
        G=E.starts(n); K=E.kinds(n,G); C={E.canon(g,n):g for g in G}; rows=set(); e6=0
        for g,many in K:
            # all starts of this kind
            seen={E.canon(g,n)}; st=[g]; cls=[]
            while st:
                h=st.pop(); cls.append(h); N=[{j for e in h for j in e if i in e and j!=i} for i in range(n)]
                for i in range(n):
                    for j in N[i]:
                        new=(N[i]^N[j])-{i,j}|{j}; k=E.canon(frozenset(tuple(sorted(e)) for e in h if i not in e)|frozenset(tuple(sorted((i,x))) for x in new),n)
                        if k not in seen: seen.add(k); st.append(C[k])
            trees=[h for h in cls if is_tree(h,n)]; assert trees
            has=[holds_e6(h,n) for h in trees]; assert all(has) or not any(has)
            t=trees[0]; B=E.Bn(list(t),n); P=set(E.made(n,B))
            if has[0]: e6+=1; assert P=={v for v in range(1,1<<n) if charge(v,t,n) and not silent(v,n,B)}
            else: r=[m for m in range(0,n-1) if E.canon(row(n-m,m),n) in seen]; assert r; rows.add(min(r))
        print(f'{n} start items: {len(K)} kinds, each with a tree: {len(rows)} rows with copies {sorted(rows)}, {e6} with E6',flush=True)
    for n in range(2,9):
        for m in range(0,10-n):
            if n+m>9 or (n==2 and m): continue
            g=row(n,m); k=n+m; B=E.Bn(list(g),k); P=set(E.made(k,B)); R=[0]
            for c in range(m): R+=[r^(1<<(n-1))^(1<<(n+c)) for r in R]
            assert all(silent(r,k,B) and charge(r,g,k)==0 for r in R)
            pt=lambda i,j,u: sum(1<<x for x in range(min(i,j),max(i,j)))^u     # the pair {i, j} of the points 0..n, with the silent part u
            X={(i,j,u):pt(i,j,u) for i,j in itertools.combinations(range(n+1),2) for u in R}; assert set(X.values())==P and len(P)==len(X)
            for (i,j,u),p in X.items():
                for (a,b,v),r in X.items():
                    if (i,j)!=(a,b): assert B(p,r)==(len({i,j}&{a,b})==1)
                    else: assert B(p,r)==0
            for i,j,l in itertools.combinations(range(1,n+1),3):               # the loop at a star of three
                for u in R[:4]:
                    for v in R[:4]:
                        for w in R[:4]:
                            p,r,a=pt(0,i,u),pt(0,j,v),pt(0,l,w); assert B(p,r)&B(p,a)&B(r,a) and {p^a,r^a,p^r}=={pt(i,l,u^w),pt(j,l,v^w),pt(i,j,u^v)}
            e=E.extra(sorted(P),B) if len(P)<=60 else None; assert e in (0,None)
    print('rows up to nine items, with copies: pairs of points with a silent part, as stated; no extra bit on the made meanings (up to 60 of them)')
    B=E.Bn([(0,1)],2); S,M,mul,find=E.run([1,2,3],B,True,400); by=E.Counter(M[a] for a in S); z=find(2); xy=find(mul[(find(0),find(1))]); yx=find(mul[(find(1),find(0))])
    assert set(by.values())=={4} and z not in (xy,yx)
    print('x, y and a third start item that means x + y: four things for each meaning; the third is neither [x, y] nor [y, x]')
