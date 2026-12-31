"""Exact small row samplers. These are finite hyperplanes, not an implementation of GUV."""
from pathlib import Path
from itertools import combinations,product
from collections import Counter
import sys,json
here=Path(__file__).resolve().parent
sys.path.insert(0,str(here.parent/'replace'))
from examples import Bank

def code(i,n):return tuple(map(int,format(i,f'0{n}b')))

def threshold(B,z,s):
    a=B.gate
    v=[B.n+1]+[B.n]*s
    for t in z:v=[v[0]]+[B.either(v[i],a(v[i-1],t)) for i in range(1,s+1)]
    return v[s]

def grouped(rows):
    # Truth lookup for each output coordinate of each of the four maps.
    B=Bank(4)
    a=B.gate
    selectors=[]
    for i in range(16):
        z=B.n+1
        for j,x in enumerate(code(i,4)):z=a(z,j if x else a(j))
        selectors.append(z)
    E=[]
    U=[]
    for col in range(4):
        z=[]
        for j in range(3):
            bit=B.n
            for i,row in enumerate(rows):
                if code(row[col],3)[j]:bit=B.either(bit,selectors[i])
            z.append(bit)
        E.append(z[2])
        U.append(a(a(z[0]),a(z[2]))) # exactly 0 and 2 are wrong
    e=threshold(B,E,1)
    failures=[not any(x%2 for x in row) for row in rows]
    test=B.encode(e,[(code(i,4),not fail) for i,fail in enumerate(failures)])
    # Second enable means a wrong majority (ties count as wrong).
    h=threshold(B,U,2)
    errors=[sum(x in (0,2) for x in row)>=2 for row in rows]
    rev=B.encode(h,[(code(i,4),wrong) for i,wrong in enumerate(errors)])
    print('row OR H L c',test['H'],test['L'],test['c'],'failures',sum(failures))
    print('wrong event H L c',rev['H'],rev['L'],rev['c'],'errors',sum(errors))
    return dict(failures=list(map(int,failures)),errors=list(map(int,errors)),test=test,wrong=rev)

def cap():
    N=8
    ans=[]
    for b in (1,2):
        counts=[]
        for q in range(2*b+3):
            h=sum(sum(i<4 for i in A)>b for A in combinations(range(N),q))
            t=len(list(combinations(range(N),q)))
            counts.append([h,t])
        assert 2*counts[2*b][0]<counts[2*b][1] and 2*counts[2*b+1][0]==counts[2*b+1][1]
        lo=N
        n=0
        for G in combinations(range(N),4):
            for F in combinations(sorted(set(range(N))-set(G)),b):
                n+=1
                passed=0
                for s in range(N):
                    Q=[s^j for j in range(2*b+1)]
                    false=sum(i in F for i in Q)
                    true=sum(i in G for i in Q)
                    assert false<=b
                    passed+=true>b
                lo=min(lo,passed)
        assert lo*2*(b+1)>=N
        print('blank b',b,'tables',n,'least translated-window passes',lo,'of',N)
        ans.append(dict(b=b,counts=counts,lo=lo))
    return ans

def multiplicity(rows):
    worst=0
    tests=0
    for G in combinations(range(8),4):
        missing=0
        for row in rows:
            options=[[u]+[u^x for x in row] for u in range(8)]
            chosen=[next((y for y in o if y in G),-1) for o in options]
            missing+=chosen.count(-1)
            for mask in range(16):
                A={v for i,v in enumerate(G) if mask>>i&1}
                hits=sum(x in A for x in chosen)
                anyhit=sum(any(v in A for v in o) for o in options)
                assert len(A)<=hits<=anyhit<=5*len(A)
                tests+=1
        assert missing<=16
        worst=max(missing,worst)
    print('all old half sets, all subsets, per-row checks',tests,'most missing',worst,'of 128')
    return dict(tests=tests,worst=worst)

def run():
    rows=[[x for x in range(8) if (a&x).bit_count()%2==b] for a in range(1,8) for b in range(2)]
    rows+=rows[:2]
    missed=Counter(sum(all(x not in good for x in row) for row in rows) for good in combinations(range(8),4))
    errors=Counter(sum(sum(x in bad for x in row)>=2 for row in rows) for bad in combinations(range(8),2))
    print('histograms for 70 half sets and 28 wrong pairs',dict(missed),dict(errors))
    assert max(missed)==2 and max(errors)==4
    return dict(shift=multiplicity(rows),rows=rows,missed=missed,errors=errors,fixture=grouped(rows),windows=cap())
if __name__=='__main__':
    p=here/'rows.json'
    data=json.dumps(run(),separators=(',',':'))+'\n'
    if '--write' in sys.argv:p.write_text(data)
    assert p.read_text()==data
    print('PASS')
