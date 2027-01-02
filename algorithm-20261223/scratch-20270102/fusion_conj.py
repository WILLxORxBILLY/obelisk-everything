import itertools
exec(open('fusion_dom.py').read().split("XOR={")[0])
XOR={(0,1,1,0),(1,0,0,1)}
def connected(T):
    T=list(T)
    if not T: return False
    seen={T[0]}; st=[T[0]]
    while st:
        p=st.pop()
        for q in T:
            if q not in seen and (q[0]==p[0] or q[1]==p[1]): seen.add(q); st.append(q)
    return len(seen)==len(T)
def varies(T):  # some row or column of T has two cells
    return any(p!=q and (p[0]==q[0] or p[1]==q[1]) for p in T for q in T)
bad=0; tot=0
for A,B,H in [(3,2,2),(2,2,3),(2,3,2)]:
    cells=[(a,b) for a in range(A) for b in range(B)]
    for r in range(1,len(cells)+1):
        for T in itertools.combinations(cells,r):
            Ts=set(T); tot+=1
            sv=survivors(A,B,H,lambda a,b,h,Ts=Ts:(a,b) in Ts)
            forced=bool(sv) and sv<=XOR
            predicted=connected(T) and varies(T)
            if forced!=predicted: bad+=1; print("mismatch",(A,B,H),T,sv)
print("product domains T x H tested:",tot,"| mismatches with 'T connected by one-part steps, with a step':",bad)
