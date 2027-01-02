"""Synthesize a common menu and check every fusion reader by replaying both programs."""
from audit import matrix,move,unit,hit,row,dot,save,product,Counter
import json
from pathlib import Path
def insert(S,x):
    if x in S:return False
    S.update([x^u for u in S])
    return True
def solve(M,N):
    n=len(M)
    domain=range(1<<n)
    C=tuple(x^y for x,y in zip(M,N))
    assert any(C)
    D={0}; menu=[]
    for i,x in enumerate(C):
        if insert(D,x):menu.append((0,unit(i)))
    direct=len(menu)
    b=unit(next(i for i,x in enumerate(C) if x))
    for u in domain:
        if not dot(row(C,u),b):continue
        if insert(D,row(M,u)):menu.append((u,b))
    # Calculate answers from the actual output masks, independently of column selection.
    def answer(A,u,v):
        return row(A,v^(u if dot(row(A,u),v) else 0))
    cols=[answer(M,u,v)^answer(N,u,v) for u,v in menu]
    W={0}
    for x in cols:assert insert(W,x)
    assert W==D
    L=set(); joint=0
    for w in domain:
        old,new=row(M,w),row(N,w)
        responses=[dot(w,x) for x in cols]
        if old==new:
            L.add(old)
            assert not any(responses[:direct])
            assert any(responses[direct:])==bool(old)
        joint+=int(not(old or new))
        assert any(responses)==bool(old or new)
    assert len(L)==1<<(len(menu)-direct)
    assert len(D)*joint==len(domain)
    return dict(raw=direct,turns=len(menu)-direct,menu=menu,zeroPairs=joint)
if __name__=='__main__':
    def test(n):return [matrix(n,c)for c in range(1<<(n*(n-1)//2))]
    X=test(4)
    counts=Counter()
    for M,N in product(X,repeat=2):
        if M==N:continue
        s=solve(M,N)
        counts[s['raw'],s['turns']]+=1
    p=(2,5,10,4)
    S=solve(p,move(p,1,0))
    assert (S['raw'],S['turns'])==(2,2)
    records=[]
    for rec in json.loads(Path('evidence/audit.json').read_text())['banks']:
        s=solve(rec['M'],rec['N'])
        assert (s['raw'],s['turns'])==(2,6)
        records.append([rec['name'],rec['actor'],rec['target'],s])
    print('Common menu, unequal four-label pairs by (raw,turns)',sorted(counts.items()))
    print('All',len(records),'eight-grade hits require 2 raw + 6 turned probes at joint optimum')
    save('common',dict(four=sorted([*k,v]for k,v in counts.items()),path=S,banks=records))
