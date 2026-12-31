"""Verify the reductions for the complete 12-position exclusion, without optimization software."""
from audit import *
from itertools import permutations
from collections import Counter
import tempfile,subprocess

def cliques(columns,groups):
    def good(x):return all(2*(x&g).bit_count()==g.bit_count()for g in groups)
    c=[v for v in columns if good(v)]
    adj=[sum(1<<j for j in range(i+1,len(c))if good(v^c[j]))for i,v in enumerate(c)]
    def extend(avail):
        mx=0
        while avail.bit_count()>mx:
            low=avail&-avail
            avail-=low
            mx=max(mx,1+extend(avail&adj[low.bit_length()-1]))
        return mx
    return extend((1<<len(c))-1)

def main():
    data=json.loads(Path('certificates/verify6.json').read_text())
    F=data['frames']+[axes(6)]
    assert set(map(tuple,F))==set(map(tuple,frames(6)))
    def col(t):return sum((cubic(A,*t)^cubic(F[-1],*t))<<i for i,A in enumerate(F))
    C=[w for w,*q in data['columns']if w]
    assert set(C)=={col(q)for q in combinations(range(1,32),3)}-{0}
    full=2**32-1
    ba=[w for w in C if w.bit_count()==16]
    un=[w if w.bit_count()==24 else w^full for w in C if w not in ba]
    assert all(w.bit_count()==24 for w in un)
    first=Counter(cliques(C,[w])for w in un)
    assert len(un)==60 and max(first)<11
    second=Counter()
    for v,w in combinations(ba,2):
        parts=[x&y for x in (v,v^full)for y in (w,w^full)if (x&y).bit_count()==12]
        if parts:
            assert len(parts)==2
            second[cliques(ba,parts)]+=1
    assert max(second)<10
    # Expected pair order J, standard basis in last two positions.
    assert sorted(F[30])==sorted(63^x for x in axes(6))
    even=[w for w in ba if not (w>>30)]
    odd=[w for w in ba if w>>30]
    assert (len(even),len(odd))==(15,80)
    ids={tuple(A):j for j,A in enumerate(F)}
    orbit={}
    for A in F:
        for U in permutations(A):
            P=[mix(U,v)for v in range(64)]
            image=[ids[tuple(sorted(P[f]for f in H))] for H in F]
            w=sum(((odd[0]>>k)&1)<<i for i,k in enumerate(image))
            if w>>31:w^=full
            orbit.setdefault(w,U)
        if len(orbit)==80:break
    assert set(orbit)==set(odd)
    panel=[[3,5,17],[2,8,21],[5,9,17],[2,4,8],[5,9,18],[3,9,20],[1,6,10],
           [6,10,16],[5,10,17],[4,10,19],[3,5,24],[3,12,17],[3,9,17]]
    words=[sum(cubic(A,*t)<<j for j,t in enumerate(panel)) for A in F]
    ds=Counter((u^v).bit_count()for u,v in combinations(words,2))
    assert min(ds)==5 and sum(ds.values())==496
    with tempfile.TemporaryDirectory()as d:
        exe=Path(d)/'fixed'
        subprocess.run(['g++','-O3','-std=c++20','fixed.cpp','-o',exe],check=True)
        cols=''.join(str(x)+'\n'for x in even+odd)
        out=subprocess.run([exe],input=cols,text=True,check=True,capture_output=True)
        stages=[list(map(int,x.split()))for x in out.stdout.splitlines()]
    assert [row[0]for row in stages]==list(range(5,13)) and all(row[-1]==0 for row in stages)
    cert=dict(first=first,second=second,orbit=orbit,stages=stages,panel=panel,words=words,distances=ds)
    print('Length 12 groups',dict(first),dict(second),'canonical sets',sum(x[1]for x in stages),'viable',sum(x[3]for x in stages),'length 13 distances',dict(ds))
    save('fixed',cert)
if __name__=='__main__':main()
