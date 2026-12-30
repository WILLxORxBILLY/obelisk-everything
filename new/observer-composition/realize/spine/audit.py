"""Separate finite checks. All enumerations are deterministic."""
from itertools import product, combinations
from pathlib import Path
from collections import Counter
import json,re
def maximal_sets(n,edge_mask):
    pairs=list(combinations(range(n),2))
    bad=[(1<<a)|(1<<b) for k,(a,b) in enumerate(pairs) if edge_mask>>k&1]
    ind={i for i in range(1<<n) if all(i&e!=e for e in bad)}
    return [i for i in ind if not any((i|1<<k) in ind and not i>>k&1 for k in range(n))]
def graph_check():
    out={}
    for n in range(1,7):
        top=0
        for bits in range(1<<(n*(n-1)//2)):
            sets=maximal_sets(n,bits)
            assert len(sets)**3<=3**n
            for i in sets:
                assert all((j&~i !=0)==(j!=i) for j in sets)
            top=max(top,len(sets))
        out[n]=top
    assert list(out.values())==[1,2,3,4,6,9]
    print('Extremal counts on every graph through six slots:',out)
    return out

def demand_check():
    D=json.loads(re.search(r'compare = (.*)',Path('Compatibility.obl').read_text()).group(1))
    assert D==[[int(i!=j and (1 in (i,j) or (min(i,j)>=2 and (i-2)//3==(j-2)//3))) for i in range(8)] for j in range(8)]
    # Test every product of every possible closed part containing both return codes.
    safe=[]
    for mask in range(64):
        ids=[0,1]+[i+2 for i in range(6) if mask>>i&1]
        if all(D[i][j]==(D[0][i]^D[0][j]) for i in ids for j in ids):safe.append(mask)
    maximal=[i for i in safe if all(i&j!=i or i==j for j in safe)]
    words=list(product(range(3),repeat=2))
    assert set(maximal)=={(1<<a)|(8<<b) for a,b in words}
    allowed=[[2+3*i+j for i in range(2) for j in range(3) if j!=w[i]] for w in words]
    assert all(len(a)==4 for a in allowed)
    # Search every subfamily, pruning only on a violated pair.
    good=Counter()
    def visit(k,used,mask):
        if k==len(words):
            good[mask]+=1
            return
        visit(k+1,used,mask)
        for i in allowed[k]:
            if all(not D[i][j] for j in used):visit(k+1,used+[i],mask|1<<k)
    visit(0,[],0)
    assert len(good)==511
    for mask in range(512):
        candidates=[sid for sid,(a,b) in enumerate(words) if all(not (mask>>k&1) or {2+a,5+b}.intersection(row) for k,row in enumerate(allowed))]
        assert candidates==[i for i in range(9) if not mask>>i&1]
        assert bool(candidates)==bool(good[mask])
    print('Simultaneous recursive evaluations: 511 proper families work, all nine fail.')
    return dict(words=words,permissions=allowed,table=D,solutions=[good[k] for k in range(512)])

def check_realizations():
    # All symmetric instructions on three codes. Two low, one high.
    pairs=list(combinations(range(3),2))+[(i,i) for i in range(3)]
    counts=Counter()
    for vec in product(range(3),repeat=len(pairs)):
        d=dict(zip(pairs,vec))
        def op(i,j):return d[min(i,j),max(i,j)]
        def v(i):return int(i==2)
        for low in (0,1):
            now={low,2}
            stages=0
            while True:
                stages+=1
                if any(v(op(i,j))!=(v(i)^v(j)) for i in now for j in now):
                    counts['first failure '+str(stages)]+=1
                    break
                new=now|{op(i,j) for i in now for j in now}
                if new==now:
                    counts['works']+=1
                    stages=0
                    break
                now=new
            ok=False
            for S in [{low,2},{0,1,2}]:
                if all(op(i,j) in S and v(op(i,j))==(v(i)^v(j)) for i in S for j in S):
                    ok=True
            assert ok==(stages==0)
    assert sum(counts.values())==1458
    print('All symmetric binary code operations with fixed two-label loading:',dict(counts))
    return counts

if __name__=='__main__':
    data=dict(graph=graph_check(),choices=demand_check(),ops=check_realizations())
    Path('data.json').write_text(json.dumps(data,sort_keys=True,indent=1)+'\n')
