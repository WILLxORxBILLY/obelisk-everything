"""Light turns two charges together (CHAIN step 562). Agent-written, Jan 2, 2027. Proof: BothAtOnce.lean.
A net of 2 by 3 places, 7 links, 2 squares. Two charges, 1 and -1. What is on a link is a whole number, so light comes in lumps, and it ends where the charges are. All that can be is one list: (place of the one, place of the other, number on each link). One table H for all of it: links cost g l^2 / 2, a lump of light may go round a square, and, in part 3, a charge may step over a link and leave its mark on it.
1. Charges that stand still: how fast does the whole turn, for each pair of places? Is that a sum of a part for the one place and a part for the other? How near is it to the cost of step 530, as light gets free to go round?
2. The one charge at two places at once, the other as well. What is left of the first one's being at both, if each way is turned by its own number, and if each felt the other on the mean only?
3. Charges that may step: is what ends at each place the charge there, and is nothing lost in all?"""
import itertools, math
import numpy as np
P=[(x,y) for x in range(2) for y in range(3)]; at={p:i for i,p in enumerate(P)}
LINKS=[(at[p],at[q]) for p in P for q in ((p[0]+1,p[1]),(p[0],p[1]+1)) if q in at]; where={l:i for i,l in enumerate(LINKS)}
def along(a,b): return (where[(a,b)],1) if (a,b) in where else (where[(b,a)],-1)
RINGS=[]
for y in range(2):
    r=np.zeros(len(LINKS),int); c=[at[0,y],at[1,y],at[1,y+1],at[0,y+1]]
    for a,b in zip(c,c[1:]+c[:1]): i,s=along(a,b); r[i]+=s
    RINGS.append(r)
G=np.zeros((len(LINKS),len(P)),int) # ends: what goes out of a place less what comes in
for i,(a,b) in enumerate(LINKS): G[i,a]=1; G[i,b]=-1
def path(a,b): # some way from a to b, as numbers on links
    l=np.zeros(len(LINKS),int); x,y=P[a]; u,v=P[b]
    while x!=u: i,s=along(at[x,y],at[x+(1 if u>x else -1),y]); l[i]+=s; x+=1 if u>x else -1
    while y!=v: i,s=along(at[x,y],at[x,y+(1 if v>y else -1)]); l[i]+=s; y+=1 if v>y else -1
    return l
def lights(a,b,most): # all numbers on the links that end so, up to so many times round each square
    return [tuple(path(a,b)+m*RINGS[0]+n*RINGS[1]) for m in range(-most,most+1) for n in range(-most,most+1)]
def still(a,b,g,ring,most): # lowest turn with the charges at a and b: cost of the links, and lumps that go round
    S=lights(a,b,most); ix={l:i for i,l in enumerate(S)}; H=np.zeros((len(S),)*2)
    for l,i in ix.items():
        H[i,i]=g*sum(x*x for x in l)/2+2*ring
        for r in RINGS:
            j=ix.get(tuple(np.array(l)+r))
            if j is not None: H[i,j]-=ring/2; H[j,i]-=ring/2
    w,V=np.linalg.eigh(H); return w[0]
if __name__=='__main__':
    K=np.linalg.pinv(G.T@G); cost=lambda a,b,g: g*(K[a,a]+K[b,b]-2*K[a,b])/2; a,a2,b,b2=at[0,0],at[0,2],at[1,0],at[1,2]; both=lambda f: f(a,b)+f(a2,b2)-f(a,b2)-f(a2,b)
    out=[]
    for ring in (0,.5,5,50): g=1; E={(x,y):still(x,y,g,ring,3 if ring<1 else 8 if ring<10 else 14) for x in (a,a2) for y in (b,b2)}; out.append((ring,round(float(both(lambda x,y:E[x,y])),4)))
    print('1. whole numbers on the links, cost 1 each : (how freely lumps go round, the part that hangs on both places)',out,'; by the cost of step 530',round(float(both(lambda x,y:cost(x,y,1))),4))
    g,ring=.3,1.; E={(x,y):still(x,y,g,ring,8) for x in (a,a2) for y in (b,b2)}; at_both=lambda t: abs(np.exp(-2j*t*(E[a,b]-E[a2,b]))+np.exp(-2j*t*(E[a,b2]-E[a2,b2])))/2; print('2. (round, what is left of being at both, if each way is turned by its own number)',[(t,round(float(at_both(t)),3)) for t in (0,2,4,6,8,10,12)],'; if each felt the other on the mean only : 1 in every round, for both its places are then turned by one number each')
    S=[(x,y,l) for x in range(6) for y in range(6) for l in lights(x,y,1)]; S=sorted(set(S)); ix={s:i for i,s in enumerate(S)}; H=np.zeros((len(S),)*2)
    for (x,y,l),i in ix.items():
        H[i,i]=g*sum(v*v for v in l)/2; L=np.array(l)
        for r in RINGS:
            j=ix.get((x,y,tuple(L+r)))
            if j is not None: H[i,j]-=ring/2; H[j,i]-=ring/2
        for z in range(6):
            if (x,z) in where or (z,x) in where: # the one charge steps from x to z: what ended at x has to end at z
                k,s=along(z,x); M=L.copy(); M[k]+=s; j=ix.get((z,y,tuple(M)))
                if j is not None: H[i,j]-=.2
            if (y,z) in where or (z,y) in where:
                k,s=along(y,z); M=L.copy(); M[k]+=s; j=ix.get((x,z,tuple(M)))
                if j is not None: H[i,j]-=.2
    ends=all((G.T@np.array(l)==np.eye(6,dtype=int)[x]-np.eye(6,dtype=int)[y]).all() for x,y,l in S); E1=np.eye(len(S)); R=np.linalg.solve(E1+1j*H,E1-1j*H); rng=np.random.default_rng(13); v=rng.normal(size=len(S))+0j; v/=np.linalg.norm(v); h=lambda v: float((v.conj()@H@v).real); e0=h(v)
    for _ in range(50): v=R@v
    print('3. charges that step :',len(S),'ways to be; the table is its own mirror',bool(np.allclose(H,H.T)),'; what ends at each place is the charge there, in each way',bool(ends),'; after 50 rounds size and all that is there are as before',bool(abs(np.linalg.norm(v)-1)<1e-9 and abs(h(v)-e0)<1e-9))
