"""Independent small star motion checks and full-roster lower bounds."""
from carry import *
def permute(z,j):return (z[j],)+z[1:j]+(z[0],)+z[j+1:]
def loops(m,b):
    # Positions 1,...,b start black. All others white.
    n=m+1;c=n-b;start=tuple(range(n))
    def black(i):return 1<=i<=b
    seen={start:0};q=deque([start]);closed=Counter()
    while q:
        z=q.popleft();phase=seen[z]
        if all(black(j)==black(i) for i,j in enumerate(z)):
            assert signs(z[1:b+1])==signs(z[:1]+z[b+1:])==phase
            closed[phase]+=1
        left=0
        for i in range(1,n):
            if black(z[i])!=black(z[0]):
                v=permute(z,i)
                # Inversion increment using previous letter parity.
                sign=phase^left
                if v in seen:assert seen[v]==sign
                else:seen[v]=sign;q.append(v)
            left^=black(z[i])^black(i)
    assert closed=={0:factorial(b)*factorial(c)//4,1:factorial(b)*factorial(c)//4}
    assert len(seen)==factorial(n)//2
    print(m,b,c,'reachable token permutations',len(seen),'closed signs',sorted(closed.items()))
def equivariant():
    # A single F18 rail is determined by its value at P={A,C}, mark at the hub.
    # Extend each of the sixteen possible grade projections. Reject inconsistent loops.
    valid={}
    for v in range(16):
        seen={(128,100):v};q=deque(seen);ok=True;pattern=[]
        while q:
            x,l=q.popleft();z=seen[x,l]
            for i,a in enumerate(H[:4]):
                if not B[a][x]:continue
                y=(x^a,turn(a,l));h=(z.bit_count()-(z>>i&1))&1
                d=z^(h<<i);pattern.append(h)
                if y in seen:ok&=seen[y]==d
                else:seen[y]=d;q.append(y)
        assert len(seen)==30
        if ok:valid[v]=pattern
    assert set(valid)=={0,5,10,15}
    assert [p for p in combinations(valid,2) if all(x^y for x,y in zip(*(valid[i]for i in p)))]==[(0,5),(10,15)]
    print('Single-valued grade projections',list(valid),'complementary pairs (0,5) forgets mark, (10,15) keeps it')
def near(g):
    # BFS at radius one; split at 1 + 2 to rule out up to three arbitrary writes.
    return {g}|{v for v,e in positive1(g)}
def close(g,h):
    if g==h:return 0
    p=near(g);q=near(h)
    if g in q:return 1
    if p&q:return 2
    if any(v in p for u in q for v,e in positive1(u)):return 3
    return 4
def prices():
    def gr(v):return tuple(a for a,b in v)
    for t in ROSTER:
        done=set();prices=Counter()
        for w in WIDE:
            v,(entry,packed,exposed,ref)=carry(t,w)
            for name,src,dst,cost in [('pack',entry,entry[:X]+[mul(inv(entry[port(t)[-1]]),entry[X])]+entry[X+1:],4),
                                      ('expose',packed,exposed,len(v['out'])),('restore',packed,ref,4)]:
                key=name,gr(src),gr(dst)
                if key in done:continue
                done.add(key)
                assert close(*key[1:])==cost
                assert not spectrum(src[:X]+src[X+1:])
                prices[name,cost]+=1
        print(t,'all ten-role transfers, cost ≤3 searched both ways, four attained by actual scripts',sorted(prices.items()))
if __name__=='__main__':
    for m in [4,6,8]:
        for b in range(2,m,2):loops(m,b)
    equivariant()
    prices()
