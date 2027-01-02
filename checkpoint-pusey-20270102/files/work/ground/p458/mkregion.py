# two squares of links, 2 by 3 points, and f, which touches the border of three points of one colour. Find a made thing other to three that are silent and told apart, all with few acts, and write the .obl
import itertools, sys
sys.dont_write_bytecode=True
sys.path.insert(0,'/tmp/claude-0/s/503938981348/scratchpad/work/ground/run478')
import EvenRingScan as E, RegionScan as R
net=E.grid(2,3); S=((0,0),(1,1),(0,2)); adj=R.world(net,R.border(net,S)); n=len(adj); A=E.bits(adj); P='abcdefgh'[:n]
names={i:P[i] for i in range(n)}
om=lambda x,y: bin(sum(0 for _ in ())|__import__('functools').reduce(lambda p,q:p^q,[A[i] for i in range(n) if x>>i&1],0)&y).count('1')&1
how={1<<i:P[i] for i in range(n)}; cost={1<<i:0 for i in range(n)}; go=True
while go:
    go=False
    for u in list(how):
        for v in list(how):
            if om(u,v) and cost[u]+cost[v]+1<cost.get(u^v,99): how[u^v]='turn(%s, %s)'%(how[v],how[u]); cost[u^v]=cost[u]+cost[v]+1; go=True
ans=lambda x: tuple(om(x,1<<i) for i in range(n)); best=None; M=sorted(how,key=cost.get)[:60]
for c in M[:n]:
    N=[a for a in M if om(a,c)]
    for a,b,d in itertools.combinations(N,3):
        if om(a,b) or om(a,d) or om(b,d): continue
        if len({ans(a),ans(b),ans(d),ans(a^b^d)})<4 or ans(a^b^d)==(0,)*n: continue
        k=cost[a]+cost[b]+cost[d]+cost[c]
        if best is None or k<best[0]: best=(k,c,a,b,d)
k,c,a,b,d=best
squares=[]
for s in ((0,0),(0,1)):
    pts={(s[0]+i,s[1]+j) for i in (0,1) for j in (0,1)}; squares.append([i for i,l in enumerate(net) if set(l)<=pts])
nest=lambda q: P[q[0]] if len(q)==1 else 'other(%s, %s)'%(P[q[0]],nest(q[1:]))
t='''# Step 482. Two squares of links side by side, six points, and one thing f that is no link. The points are coloured like a chess board, and f is other to just the links that cross the border of the three points of one colour.
# The links: %s. Region: %s. The thing f is called %s here.
model Region {
  port [%s]
  compare = [%s]
}
case all = [%s]
zero = other(a, a)
read none = compare(zero, all)
# each square as a whole is silent to everything, to f as well: f turns no ring sign
'''%(', '.join('%s is %s-%s'%(P[i],''.join(map(str,l[0])),''.join(map(str,l[1]))) for i,l in enumerate(net)),', '.join(''.join(map(str,s)) for s in S),P[n-1],', '.join(P),', '.join('['+', '.join(str(A[i]>>j&1) for j in range(n))+']' for i in range(n)),', '.join(P))
for i,q in enumerate(squares): t+='read s%d = compare(%s, all)\nprove force(none, 0, s%d, 0)\n'%(i+1,nest(q),i+1)
t+='# a record can be kept: c0 is other to three made things that are silent to each other\nc0 = %s\nx1 = %s\nx2 = %s\nx3 = %s\nread r1 = [compare(c0, x1), compare(c0, x2), compare(c0, x3)]\nread r2 = [1, 1, 1]\nprove force(r1, 1, r2, 1)\nprove force(r2, 1, r1, 1)\nread r3 = [compare(x1, x2), compare(x1, x3), compare(x2, x3)]\nread r4 = [0, 0, 0]\nprove force(r4, 0, r3, 0)\n'%(how[c],how[a],how[b],how[d])
t+='# and they are told apart\n'
m=1
for (p,q),(x,y) in zip(itertools.combinations((a,b,d),2),itertools.combinations(('x1','x2','x3'),2)):
    i=next(i for i in range(n) if ans(p)[i]!=ans(q)[i]); t+='read t%d = [compare(other(%s, %s), %s)]\nread u%d = [1]\nprove force(t%d, 1, u%d, 1)\nprove force(u%d, 1, t%d, 1)\n'%(m,x,y,P[i],m,m,m,m,m); m+=1
open(sys.argv[1],'w').write(t)
print('cost',k,how[c],'|',how[a],'|',how[b],'|',how[d])
