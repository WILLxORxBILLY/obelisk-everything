"""Exhibit the branch swap and a componentwise dominance certificate."""
import sys,struct,json,functools
from pathlib import Path
def main(raw,file):
    Y=struct.unpack('<8192Q',raw.read_bytes())
    adj={x:sorted(set(v>>48&1023 for v in Y[8*x:8*x+8])) for x in range(1024)}
    adj={x:r for x,r in adj.items() if len(r)>1}
    keys=sorted(adj);n=len(keys)
    def edges(i):return set(adj[i])-{i}
    assert sum(len(edges(x)) for x in keys)==2*n-2
    assert all(i in adj[i] and all(i in edges(j) for j in edges(i)) for i in keys)
    # Find a vertex dividing two isomorphic rooted halves.
    @functools.cache
    def shape(i,p):return tuple(sorted(shape(j,i) for j in edges(i)-{p}))
    halves=[]
    for root in keys:
        if len(edges(root))!=2:continue
        a,b=sorted(edges(root))
        if shape(a,root)==shape(b,root):halves.append((root,a,b))
    (root,a,b),=halves
    swap={root:root}
    def match(i,j,p,q):
        swap[i]=j;swap[j]=i
        def branch(x,y):return sorted(edges(x)-{y},key=lambda z:(shape(z,x),z))
        for x,y in zip(branch(i,p),branch(j,q),strict=True):match(x,y,i,j)
    match(a,b,root,root)
    assert len(swap)==n and all(swap[swap[i]]==i and {swap[j] for j in adj[i]}==set(adj[swap[i]]) for i in keys)
    # Ordinary arbitrary-precision vectors. Check each power from 0 up to dominance.
    rows={i:[int(i==j) for j in keys] for i in keys};ai=keys.index(a);bi=keys.index(b)
    receipt=[]
    for t in range(512):
        assert rows[a][ai]==rows[b][bi]==max(map(max,rows.values()))
        loses=[i for i in keys if i!=b and any(x>y for x,y in zip(rows[i],rows[a]))]
        receipt.append(len(loses))
        if not loses:break
        rows={i:list(map(sum,zip(*(rows[j] for j in adj[i])))) for i in keys}
    assert not loses
    # Collapse rows by splitting according to successor counts into existing cells.
    colors={i:int(i==a) for i in keys};sizes=[]
    while True:
        labels={}
        nxt={i:labels.setdefault((colors[i],tuple(sorted(colors[j] for j in adj[i]))),len(labels)) for i in keys}
        sizes.append(len(labels))
        if colors==nxt:break
        colors=nxt
    Q=[]
    for c in range(len(labels)):
        row=None
        for i in keys:
            if colors[i]!=c:continue
            dest=sorted(colors[j] for j in adj[i])
            if row is None:row=dest
            assert row==dest
        Q.append(row)
    assert sum(v==colors[a] for v in colors.values())==1
    V=[int(i==colors[a]) for i in range(len(Q))];P=[];checks={}
    for d in range(4097):
        if d<=t:P.append(V[colors[a]])
        if d in [1,2,4,8,16,32,64,96,128,256,512,1024,2048,4096]:
            checks[d]=(V[colors[a]]-1).bit_length()
        if d==t:assert V[colors[a]]==rows[a][ai]
        V=[sum(V[j] for j in r) for r in Q]
    print(root,a,b,t,sizes,checks)
    file.write_text(json.dumps(dict(center=root,half=[a,b],permutation=swap,threshold=t,remaining=receipt,
              before=P,colors=colors,sizes=sizes,quotient=Q,bits=checks),indent=1)+'\n')
if __name__=='__main__':main(*map(Path,sys.argv[1:]))
