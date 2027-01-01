"""Observer 47. Run python3 -I audit-32e6b3d1.py. No files or third-party packages."""
from itertools import permutations, combinations, product
from collections import Counter
if not __debug__: raise RuntimeError('Assertions required')
R=(22,41,73,134,97,146,148,104)
def B(x,y):
    return sum((x>>i&1)*(R[i]&y).bit_count()for i in range(8))%2
ops=dict(zip('ABCDXY',((0,2),(1,2),(0,3),(1,3),(3,2),(2,3))))
swap=dict(zip(ops,'DCBAYX'))
H='XBAXADXAYABYBAYA'
Z='ADYCXBYCXABXAYBXCYD'
U='YBYBAYXDAXABXAYAY'
one='DXCXYXBXBYBYAXCDY'
zero='ABXCXBYXDYAYDXCXYXA'
def run(n,base):
    def step(g,a):
        u,v=ops[a]
        out=list(g)
        if B(g[u],g[v]):out[v]^=g[u]
        return tuple(out)
    S=[base]
    for g in S:
        for a in ops:
            if (h:=step(g,a)) not in S:S.append(h)
    assert len(S)==54
    # Permutations on actual eight-grade rosters, with no trit or tail coordinates.
    T={a:bytes(S.index(step(g,a))for g in S).ljust(256)for a in ops}
    identity=bytes(range(54))
    def action(w):
        x=identity
        for a in w:x=x.translate(T[a])
        return x
    assert action(U)==action(zero)==action(one)
    def trace(w):
        out=[0]
        for a in w:out.append(T[a][out[-1]])
        return out
    def d(j):
        q=lambda u,v:B(S[j][u],S[j][v])
        if n=='E':x,y=q(3,6),q(2,5)^q(3,5)
        else:x,y=q(1,3)^q(3,5),1^q(0,3)^q(1,2)^q(2,6)
        return x*(1-2*y)
    f=lambda i:(d(i),-d(action(U)[i]),d(action(Z+U)[i]))
    live=[0]
    for i in live:
        x,y,z=f(i)
        for word,expected in [(H,(-x,-y,z)),(Z,(-x,-z,-y)),(U,(-y,x,z))]:
            j=action(word)[i]
            assert f(j)==expected
            if j not in live:live.append(j)
    assert len(live)==48 and len(set(map(f,live)))==12
    assert f(0)==(0,-1,1) and f(action(U)[0])==(1,0,1)
    # Compare the marking directly under every class-preserving permutation.
    edges=[(i,j)for i,j in combinations(range(8),2)if i//2!=j//2 and i<4]
    assert len(edges)==20
    P=[a+b+h for a,b,h in product(permutations(range(2)),permutations(range(2,4)),permutations(range(4,8)))]
    def graph(g):return [[B(x,y)for y in g]for x in g]
    matrices=list(map(graph,S))
    def images(i,j,a):
        V,W=matrices[i],matrices[j]
        x,y=ops[a]
        return {b for p in P if all(V[u][v]==W[p[u]][p[v]]for u,v in edges)
                  for b in ops if (p[x],p[y])==ops[b]}
    seam={i for i in range(54)if len(images(i,i,'Y'))>1}
    assert len(seam)==6
    order=(1,0,3,2,5,4,7,6)
    names={0:0}
    for j in range(8):
        for z in list(names):names[z^base[j]]=names[z]^base[order[j]]
    r=[S.index(tuple(names[g[j]]for j in order))for g in S]
    assert seam=={i for i in range(54)if i==r[i]}
    for i,a in product(range(54),ops):
        assert images(i,i,a)==({a,swap[a]}if i in seam else {a})
        assert swap[a]in images(i,r[i],a)and r[T[a][i]]==T[swap[a]][r[i]]
    print(n,'actual states',len(S),'occupied',len(live),'symmetric',len(seam))
    for w,want in [(U,[3,4,16,30,42,43]),(one,[16,30]),(zero,[])]:
        out=w+'BABDCD';cmd=out+out[::-1];path=trace(cmd)
        junctions=[j for j in range(1,len(cmd))if path[j]in seam]
        assert junctions==want
        counts=Counter()
        for mask in range(1<<len(want)):
            alt=''.join(swap[a] if sum(mask>>k&1 for k,t in enumerate(want)if t<=j)%2 else a
                        for j,a in enumerate(cmd))
            other=trace(alt)
            assert other[-1]==0
            assert all(alt[k]in images(path[k],other[k],a) for k,a in enumerate(cmd))
            for k,t in enumerate(want):
                m=matrices[other[t]]
                actual=m[ops[alt[t-1]][1]][ops[alt[t]][1]]
                intended=int(ops[cmd[t-1]][1]!=ops[cmd[t]][1])
                assert actual^intended==(mask>>k&1)
            counts[d(other[len(w)])]+=1
        assert counts==({1:1}if not want else {1:1<<(len(want)-1),0:1<<(len(want)-1)})
        print(n,w,'links',want,'target multiplicities',dict(counts))
    # A meet of balls in the Cayley graph on the full 54-entry permutations.
    def ball(origin,depth,restrict):
        seen={origin};shell={origin}
        for _ in range(depth):
            nxt={z for t in T.values()for p in shell
                   if (z:=p.translate(t))not in seen and (not restrict or z[0]not in seam)}
            seen.update(nxt);shell=nxt
        return seen
    goal=action(U)
    assert not ball(identity,8,False)&ball(goal,8,False)
    L=ball(identity,9,True);K=ball(goal,9,True)
    # A shortest path through length nine is also tested directly in L.
    assert goal not in L and not L&K
    print(n,'no path through 16. No internally unambiguous route through 18.',len(L),len(K))
for bank,seed in [('E',(1,2,4,8)),('U',(14,13,11,7))]:
    run(bank,seed+(16,32,64,128))
print('Both lower bounds and both attaining routes verified.')
