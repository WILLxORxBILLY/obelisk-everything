import itertools
def survivors(A,B,H,S):
    out=set()
    for fv in itertools.product((0,1),repeat=A*H):
        f=lambda a,h:fv[a*H+h]
        if not any(f(a,h)!=f(a,h2) for a in range(A) for h in range(H) for h2 in range(H)
                   if any(S(a,b,h) for b in range(B)) and any(S(a,b,h2) for b in range(B))): continue
        for gv in itertools.product((0,1),repeat=B*H):
            g=lambda b,h:gv[b*H+h]
            if not any(g(b,h)!=g(b,h2) for b in range(B) for h in range(H) for h2 in range(H)
                       if any(S(a,b,h) for a in range(A)) and any(S(a,b,h2) for a in range(A))): continue
            for Dv in itertools.product((0,1),repeat=4):
                D=lambda x,y:Dv[2*x+y]
                pts=[(a,b,h) for a in range(A) for b in range(B) for h in range(H) if S(a,b,h)]
                if len({D(f(a,h),g(b,h)) for a,b,h in pts})<2: continue
                if all(D(f(a,h),g(b,h))==D(f(a,h2),g(b,h2)) for a,b,h in pts for h2 in range(H) if S(a,b,h2)):
                    out.add(Dv)
    return out
XOR={(0,1,1,0),(1,0,0,1)}
print("full product 2x2x2:",survivors(2,2,2,lambda a,b,h:True))
print("correlated a=b, 2x2x2:",survivors(2,2,2,lambda a,b,h:a==b))
# conditional products: for each h choose nonempty A_h, B_h
res=set(); bad=[]
for A,B,H in [(2,2,2),(3,2,2),(2,2,3)]:
    subsA=[s for r in range(1,A+1) for s in itertools.combinations(range(A),r)]
    subsB=[s for r in range(1,B+1) for s in itertools.combinations(range(B),r)]
    for choice in itertools.product(itertools.product(subsA,subsB),repeat=H):
        S=lambda a,b,h,c=choice: a in c[h][0] and b in c[h][1]
        sv=survivors(A,B,H,S)
        if not sv<=XOR: bad.append(((A,B,H),choice,sv-XOR))
print("conditional products where a non-XOR decoder survives:",len(bad),bad[:3])
cube=[(a,b,h) for a in range(2) for b in range(2) for h in range(2)]
forcing=[]; empty=0; other=0
for mask in range(1,256):
    pts={cube[i] for i in range(8) if mask>>i&1}
    sv=survivors(2,2,2,lambda a,b,h,p=pts:(a,b,h) in p)
    if not sv: empty+=1
    elif sv<=XOR: forcing.append(sorted(pts))
    else: other+=1
print("domains in the 2x2x2 cube: XOR forced",len(forcing),"| no decoder survives",empty,"| a non-XOR decoder survives",other)
print("the XOR-forcing domains:",forcing)
