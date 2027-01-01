"""Compile the free linear forms in a product program with shared XORs."""
from compact import *
from collections import defaultdict
import heapq
def flatten(g):
    k=g['k'];ids=[0]+[1<<i for i in range(k+1)]
    rows=[];n=k+1
    for op,a,b in g['nodes']:
        if op=='other':ids.append(ids[a]^ids[b])
        else:
            rows.extend([ids[a],ids[b]])
            ids.append(1<<n);n+=1
    return rows+[ids[j] for j in g['roots']],n
def bitlist(r):
    while r:
        v=r&-r;yield v.bit_length()-1;r^=v
def share(g):
    # A target is an unordered parity. Factor the most frequent common
    # wire pair in all expressions at once. Never cross a nonlinear dependency.
    rows,n=flatten(g);k=g['k']
    uses=defaultdict(set);steps=[]
    wires=[set(bitlist(r)) for r in rows]
    for i,row in enumerate(wires):
        for pair in itertools.combinations(sorted(row),2):uses[pair].add(i)
    pushes=sum(map(len,uses.values()));queue=[(-len(v),p) for p,v in uses.items() if len(v)>1]
    heapq.heapify(queue)
    while queue:
        cost,pair=heapq.heappop(queue)
        if len(uses[pair])!=-cost:continue
        a,b=pair;c=n+len(steps);steps.append(pair);new=set()
        for i in list(uses[pair]):
            row=wires[i];row.remove(a);row.remove(b)
            for v in row:
                for p in (a,b):uses[tuple(sorted((p,v)))].remove(i)
                uses[v,c].add(i);new.add((v,c));pushes+=1
            row.add(c)
        uses[pair].clear()
        for p in new:
            if len(uses[p])>1:heapq.heappush(queue,(-len(uses[p]),p))
        # Stale entries have lower priority values than their current count.
        # Refresh them when popped, below.
        while queue and len(uses[queue[0][1]])!=-queue[0][0]:
            _,p=heapq.heappop(queue)
            if len(uses[p])>1:heapq.heappush(queue,(-len(uses[p]),p))
    net=Net(k)
    emitted={i:i+1 for i in range(k+1)}
    levels=[0]*(k+2)
    def gate(op,x,y):
        v=net.op(op,x,y)
        if v==len(levels):levels.append(1+max(levels[x],levels[y]))
        return v
    def use(i):
        if i not in emitted:
            assert i>=n
            a,b=steps[i-n];emitted[i]=gate('other',use(a),use(b))
        return emitted[i]
    def parity(r):
        a=[(levels[j],j) for i in sorted(wires[r]) for j in [use(i)]]
        heapq.heapify(a)
        while len(a)>1:
            x,y=heapq.heappop(a)[1],heapq.heappop(a)[1]
            z=gate('other',x,y)
            heapq.heappush(a,(levels[z],z))
        return a[0][1] if a else 0
    for i in range(n-k-1):
        emitted[k+1+i]=gate('change',parity(2*i),parity(2*i+1))
    net.roots=[parity(i) for i in range(2*(n-k-1),len(wires))]
    return net.result(),dict(pairs=pushes,factored=len(steps))
def main():
    T,(R,K,acc,m),M=contract()
    out={}
    from route import step
    from fusion import layers
    base=Path(sys.argv[1])
    nets={d:json.loads((base/d/'net.json').read_text()) for d in ['compact','fusion','rebase']}
    nets['prior']=json.loads((here.parent/'discovery-marker/route/rank0.json').read_text())
    g=json.loads((base/'pairs/static527.json').read_text())
    nets['split']=step(g,m,False)[0]
    v=Net(10);v.nodes=g['nodes'];v.roots=g['roots']
    v.op('change',g['roots'][38],g['roots'][39])
    nets['paired']=layers(v.result(),M,m)[0]
    for d,net in nets.items():
        z,info=share(net)
        assert z['ands']==net['ands']
        stats=validate(z,T,R,K,acc)
        print(d,stats,info)
        dump(d+'.json',z);out[d]=dict(**stats,**info)
    dump('results.json',out)
if __name__=='__main__':main()
