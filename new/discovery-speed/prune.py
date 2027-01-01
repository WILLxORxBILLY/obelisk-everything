"""Delete parities precisely when all demanded values can still be derived."""
from boundary import *
def prune(g):
    vals=[0]+[1<<i for i in range(14)]
    P={};A={}
    for op,a,b in g['nodes']:
        x,y=vals[a],vals[b]
        if op=='change':
            z=1<<(14+len(P));P[z]=(x,y)
        else:z=x^y;A[z]=[x,y]
        vals.append(z)
    required={vals[r] for r in g['roots']}|{w for t in P.values() for w in t}
    # Evaluate every available XOR whose result is already in the program.
    vertices=list(dict.fromkeys(vals[1:]));bank=set(vertices)
    tri=[]
    for i,u in enumerate(vertices):
        for v in vertices[:i]:
            z=u^v
            if z>u and z>v and z in bank:tri.append((z,u,v))
    # Repeated closure in this finite language, with all product outputs
    # treated as basis variables. Acyclicity is checked again at emission.
    from collections import defaultdict
    graph=defaultdict(list)
    for a,b,c in tri:
        for x,y,z in ((a,b,c),(b,a,c),(c,a,b)):
            graph[x].append((y,z))
    def proof(excluded):
        queue=[1<<i for i in range(14)];facts={v:None for v in queue}
        for z,(x,y) in list(P.items())+[(None,(0,0))]:
            while queue:
                a=queue.pop()
                for b,c in graph[a]:
                    if b in facts and c not in facts and c not in excluded:
                        facts[c]=(a,b);queue.append(c)
                    elif c in facts and b not in facts and b not in excluded:
                        facts[b]=(a,c);queue.append(b)
            if z==None:break
            if x not in facts or y not in facts:return None
            facts[z]=None;queue.append(z)
        if required-facts.keys():return None
        return facts
    # A vertex whose removal is already fatal in a single equation can be skipped.
    import collections
    count=collections.Counter(u for row in tri for u in row)
    possible={a for a in A if a not in required and count[a]>1}
    for t in tri:
        if any(a in A and a in required and count[a]==1 for a in t):possible.difference_update(t)
    excluded=set()
    for a in sorted(possible,key=lambda a:(-a.bit_count(),a)):
        if proof(excluded|{a}):excluded.add(a)
    D=proof(excluded)
    net=Net(13);wire={1<<i:i+1 for i in range(14)}
    def get(x):
        if x not in wire:
            u,v=D[x];wire[x]=net.op('other',get(u),get(v))
        return wire[x]
    for z,(x,y) in P.items():wire[z]=net.op('change',get(x),get(y))
    net.roots=[get(vals[r]) for r in g['roots']]
    return trim(net.result()),dict(triangles=len(tri),probes=len(possible),removed=len(excluded))
if __name__=='__main__':
    Y=struct.unpack('<8192Q',Path(sys.argv[1]).read_bytes())
    for path in sys.argv[2:]:
        a,s=prune(readnet(path));print(path,verify_all(a,Y),s,flush=True)
        dump(Path(path).stem+'pruned.json',a)
