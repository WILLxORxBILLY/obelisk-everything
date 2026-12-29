"""Which fusion domains force XOR (Dec 29, mine). Read-only; prints only. Row 63 (ALGORITHM.md 1.19) proves XOR forced
when readings f(a, h), g(b, h) vary over the full product of private values a, b and shared value h. Here every
nonempty domain S inside the 2 x 2 x 2 cube is tried: f and g with h essential to each on S, every decoder D of the
16, kept when D(f, g) never depends on h on S and is not constant. A domain forces XOR when only XOR or its complement
is ever kept."""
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
            pts=[(a,b,h) for a in range(A) for b in range(B) for h in range(H) if S(a,b,h)]
            for Dv in itertools.product((0,1),repeat=4):
                D=lambda x,y:Dv[2*x+y]
                if len({D(f(a,h),g(b,h)) for a,b,h in pts})<2: continue
                if all(D(f(a,h),g(b,h))==D(f(a,h2),g(b,h2)) for a,b,h in pts for h2 in range(H) if S(a,b,h2)):
                    out.add(Dv)
    return out
XOR={(0,1,1,0),(1,0,0,1)}
cube=[(a,b,h) for a in range(2) for b in range(2) for h in range(2)]
forcing=[]; none_=0; other=0
for mask in range(1,256):
    pts={cube[i] for i in range(8) if mask>>i&1}
    sv=survivors(2,2,2,lambda a,b,h,p=pts:(a,b,h) in p)
    if not sv: none_+=1
    elif sv<=XOR: forcing.append(pts)
    else: other+=1
print("nonempty domains in the cube: 255 | XOR forced:",len(forcing),"| no decoder kept:",none_,"| a non-XOR decoder kept:",other)
def private_part(pts): return sorted({(a,b) for a,b,h in pts})
print("each XOR-forcing domain is T x {0,1} (h free given the private pair):",
      all(pts=={(a,b,h) for a,b in private_part(pts) for h in (0,1)} for pts in forcing))
print("their private sets T:",[private_part(p) for p in forcing])
print("the tie a = b keeps",len(survivors(2,2,2,lambda a,b,h:a==b)-XOR),"non-XOR decoders, among them AND:",
      (0,0,0,1) in survivors(2,2,2,lambda a,b,h:a==b))
