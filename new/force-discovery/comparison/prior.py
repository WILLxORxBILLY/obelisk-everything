"""Compare Blueprint 25 to simple shared Boolean decision diagrams.
Run with Python 3 from the obelisk-everything Git checkout containing 5a8f6169.
Only reads data via git show. Every gate is a two-input AND or XOR.
"""
import json, re, subprocess
from collections import Counter

def source(path):
    return subprocess.check_output(['git','show','5a8f616930531aa8a045c90148ec1ff682c5fbce:new/blueprint-derive/'+path],text=True)

circuit=json.loads(source('generated/circuit.json'))
bank={name:json.loads(row) for name,row in re.findall(r'^read ([ra]\d+) = (\[.*\])$',source('native/DeriveControl.obl'),re.M)}
k=circuit['k']
N=2**k
pack=lambda col:sum(b<<i for i,b in enumerate(col))
keys=[pack(row) for row in zip(*(bank['r'+str(i)] for i in range(k)))]
assert len(keys)==len(set(keys))==231
valid=sum(1<<key for key in keys)
def evaluate(nodes,roots):
    words=[0,(1<<N)-1]+[pack([(x>>i)&1 for x in range(N)]) for i in range(k)]
    depth=[0]*len(words)
    for op,a,b in nodes:
        assert op in ['change','other']
        words.append(words[a]&words[b] if op=='change' else words[a]^words[b])
        depth.append(1+max(depth[a],depth[b]))
    return [words[i] for i in roots], max(depth[i] for i in roots)

def stats(nodes,roots):
    result,d=evaluate(nodes,roots)
    assert len(result)==47
    for j,t in enumerate(result):
        assert [(t>>x)&1 for x in keys]==bank['a'+str(j)]
    print('total',len(nodes),dict(Counter(op for op,a,b in nodes)),'max depth',d)
    return result

print('Blueprint 25')
truth=stats(circuit['nodes'],circuit['roots'])
def synthesize(order,domain):
    nodes=[]
    index={}
    def gate(op,a,b):
        a,b=sorted([a,b])
        if a==b:return a if op=='change' else 0
        if a==0:return 0 if op=='change' else b
        if a==1 and op=='change':return b
        if (op,a,b) not in index:
            index[op,a,b]=2+k+len(nodes)
            nodes.append([op,a,b])
        return index[op,a,b]
    ones=[pack([(x>>i)&1 for x in range(N)]) for i in range(k)]
    def split(mask,t,level):
        t &= mask
        if not t:return 0
        if t==mask:return 1
        i=order[level]
        lo=mask&~ones[i]
        hi=mask&ones[i]
        if not lo or not hi:return split(mask,t,level+1)
        a=split(lo,t,level+1)
        b=split(hi,t,level+1)
        return gate('other',a,gate('change',i+2,gate('other',a,b)))
    roots=[split(domain,t,0) for t in truth]
    return nodes,roots
for order in (list(range(k)),list(reversed(range(k)))):
    print('Decision order',order,'all inputs')
    nodes,roots=synthesize(order,(1<<N)-1)
    result=stats(nodes,roots)
    assert result==truth

def predecode(split):
    """Shared minterms, then greedy factoring of pairs in the XOR outputs."""
    from itertools import combinations
    nodes=[]
    memo={}
    def emit(op,a,b):
        a,b=sorted([a,b])
        if (op,a,b) not in memo:
            memo[op,a,b]=k+2+len(nodes)
            nodes.append([op,a,b])
        return memo[op,a,b]
    def indicator(x,lo,hi):
        if hi-lo==1:
            return lo+2 if (x>>lo)&1 else emit('other',1,lo+2)
        mid=(lo+hi)//2
        return emit('change',indicator(x,lo,mid),indicator(x,mid,hi))
    terms={}
    for x in range(N):
        if any(t>>x&1 for t in truth):
            terms[x]=emit('change',indicator(x,0,split),indicator(x,split,k))
    sums=[{v for x,v in terms.items() if t>>x&1} for t in truth]
    while True:
        freq=Counter(pair for s in sums for pair in combinations(sorted(s),2))
        if not freq:break
        n=max(freq.values())
        if n<2:break
        a,b=min(p for p,v in freq.items() if v==n)
        z=emit('other',a,b)
        for s in sums:
            if a in s and b in s:
                s.symmetric_difference_update((a,b,z))
    def finish(s):
        if not s:return 0
        if len(s)==1:return s[0]
        m=len(s)//2
        return emit('other',finish(s[:m]),finish(s[m:]))
    roots=[finish(sorted(s)) for s in sums]
    return nodes,roots

nodes,roots=predecode(4)
print('Shared 4+6 decoder, all inputs')
result=stats(nodes,roots)
assert result==truth
print('All 47 outputs agree on all 1024 keys.')

# Optional output path. Keeps the input, output and probe conventions of the pinned file.
import sys
if len(sys.argv)==2:
    reduced=dict(circuit,nodes=nodes,roots=roots,ands=sum(op=='change' for op,a,b in nodes))
    reduced.pop('tree',None)  # This circuit was not synthesized from a formula tree.
    with open(sys.argv[1],'x') as f:
        json.dump(reduced,f,separators=(',',':'))
        f.write('\n')

