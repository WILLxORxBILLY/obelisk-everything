"""Compile the chosen quotient codes for minimum simultaneous recipient range.
A command must be a permutation of the full cube extending the supplied action.
Usage: python3 -B peak.py design.json compact.json
"""
from itertools import permutations
from pathlib import Path
from functools import lru_cache
import json,sys
from compile import route
from capacity import shortest,narrow,test
from pulse import word_eval,chart
@lru_cache(None)
def template(k):
    if k==0:return '3'
    if k<=2:return shortest(k,2+k)
    return narrow(k)
def prepare(rows,d):
    # Partial injection to a translation, then to an affine map if possible.
    assert rows and len(set(rows.values()))==len(rows)
    N=1<<d
    assert all(0<=x<N and 0<=y<N for x,y in rows.items())
    u=next(iter(rows));v=rows[u]
    if all(x^y==u^v for x,y in rows.items()):
        return 2 if d else 1,[x^u^v for x in range(N)],[(j,[]) for j in range(d) if (u^v)>>j&1]
    M={0:0}
    def extend(x,y):
        M.update({a^x:b^y for a,b in M.items()})
    for x,y in rows.items():
        a,b=x^u,y^v
        if a in M:
            if M[a]!=b:break
        elif b in M.values():break
        else:extend(a,b)
    else:
        for j in range(d):
            if (1<<j) not in M:extend(1<<j,next(1<<i for i in range(d) if (1<<i) not in M.values()))
        assert len(M)==len(set(M.values()))==N
        p=[M[x^u]^v for x in range(N)]
        A=[sum(((M[1<<i]>>j)&1)<<i for i in range(d)) for j in range(d)]
        ops=[]
        def add(t,c):
            ops.append((t,[c]));A[t]^=A[c]
        for j in range(d):
            if not (A[j]>>j&1):add(j,next(i for i in range(j+1,d) if A[i]>>j&1))
            for i in range(d):
                if i!=j and A[i]>>j&1:add(i,j)
        assert A==[1<<i for i in range(d)]
        return 3,p,ops[::-1]+[(j,[]) for j in range(d) if p[0]>>j&1]
    p=dict(rows)
    p.update(zip(sorted(set(range(N))-rows.keys()),sorted(set(range(N))-set(rows.values()))))
    p=[p[i] for i in range(N)]
    return 4,p,route(p)
def seal(p,w,d,b):
    Z={k:template(k) for k in sorted({len(c) for _,c in w})}
    assert word_eval(w,d,Z)==p
    assert word_eval(w[::-1],d,{k:t[::-1] for k,t in Z.items()})==[p.index(x) for x in range(1<<d)]
    assert max([2 if d else 1]+[max(test(k,t)) for k,t in Z.items()])==b
    return dict(state=p,route=w,letters=Z,turns=sum(len(Z[len(c)]) for _,c in w),peak=b)
def compact(P):
    L=sorted(set(P['labels']));d=P['width']
    out=[]
    for c in P['commands']:
        rows={v:c['state'][v] for v in L}
        b,p,w=prepare(rows,d)
        assert all(p[x]==y for x,y in rows.items())
        out.append(seal(p,w,d,b))
    return {**{k:v for k,v in P.items() if k!='products'},'commands':out}
if __name__=='__main__':
    if len(sys.argv)>1:
        P=compact(json.loads(Path(sys.argv[1]).read_text()))
        Path(sys.argv[2]).write_text(json.dumps(P,indent=2)+'\n')
    else:
        from itertools import combinations
        from collections import Counter
        def check(rows,d):
            b,p,w=prepare(rows,d)
            z=list(range(1<<d))
            for j,c in w:z=[x^(1<<j if all(x>>i&1 for i in c) else 0) for x in z]
            assert z==p and all(z[x]==y for x,y in rows.items())
            return b
        A=Counter(check(dict(enumerate(p)),3) for p in permutations(range(8)))
        assert A=={2:8,3:1336,4:38976}
        # All nonempty partial injections on two wires.
        B=Counter(check(dict(zip(s,p)),2) for n in range(1,5) for s in combinations(range(4),n) for p in permutations(range(4),n))
        assert sum(B.values())==208 and set(B)=={2,3}
        print('Peak histogram by command',dict(A),'partial',dict(B))
        result=compact(json.loads(Path('design.json').read_text()))
        assert result['commands'][0]['turns']==38
        Path('compact.json').write_text(json.dumps(result,indent=2)+'\n')
        Q=chart();p=[0]*512
        for x,y in zip(Q,Q[1:]+Q[:1]):p[x]=y
        assert prepare(dict(enumerate(p)),9)[0]==4
        P=seal(p,json.loads(Path('program.json').read_text())['circuit'],9,4)
        Path('compact-packet.json').write_text(json.dumps(dict(width=9,commands=[P]),separators=(',',':'))+'\n')
        print('Four-value packet, all forward and inverse starts',P['turns'])
