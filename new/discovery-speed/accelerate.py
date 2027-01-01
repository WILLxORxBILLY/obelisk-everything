"""Test many hypothetical wire removals in a single closure."""
from audit import *
import prune as original
def screen(P,tri,possible,required,graph):
    # A set bit is a universe with that one candidate deleted.
    deny={a:1<<i for i,a in enumerate(sorted(possible))}
    unit=(1<<len(deny))-1
    may={1<<i:unit for i in range(14)}
    queue=list(may)
    selected=unit
    for z,(x,y) in list(P.items())+[(None,(0,0))]:
        while queue:
            a=queue.pop()
            for b,c in graph[a]:
                for u,v in ((b,c),(c,b)):
                    update=(may[a]&may.get(u,0))&~(deny.get(v,0)|may.get(v,0))
                    if update:
                        may[v]=may.get(v,0)|update;queue.append(v)
        if z is None:break
        selected &= may[x]&may[y]
        may[z]=unit;queue.append(z)
    for v in required:selected&=may[v]
    return {v for v,b in deny.items() if b&selected}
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
    total=len(possible)
    possible=screen(P,tri,possible,required,graph)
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
    return trim(net.result()),dict(triangles=len(tri),probes=total,retained=len(possible),removed=len(excluded))
def run(path,file):
    Y=struct.unpack('<8192Q',Path(path).read_bytes());g=readnet(file)
    H,F,Z,r,b=extract(g)
    costs=[];best=None
    for i,h in enumerate(H):
        if len(h)<2:continue
        a=factor(g,split=i)
        pre=verify_all(a,Y);out,details=prune(a);z=verify_all(out,Y)
        costs.append(dict(index=i,raw=pre['xor'],after=z['xor'],products=z['products'],**details))
        if best==None or z['xor']<best[0]:
            best=z['xor'],i,out
    dump('net.json',best[2]);dump('choices.json',dict(costs=costs,selected=best[1]))
    print('Sequential probes',sum(t['retained'] for t in costs))
if __name__=='__main__':run(*sys.argv[1:])
