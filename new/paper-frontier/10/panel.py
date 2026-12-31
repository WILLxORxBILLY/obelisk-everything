"""Independent calibrated quotient, rank-six cubic search and common late tap design."""
from pathlib import Path
import sys,json
sys.path.insert(0,str(Path(__file__).resolve().parent))
from core import *
from functools import lru_cache,reduce
def tensor(r,word):
    free=list(combinations(range(r-1),3))
    hits=set()
    for t,T in enumerate(free):
        if word>>t&1:
            hits.symmetric_difference_update(combinations(T+(r-1,),3))
    return [[(1<<i if i==j else 0) ^ sum(1<<k for k in range(r)if tuple(sorted((i,j,k))) in hits)
             for j in range(r)]for i in range(r)]
def at(M,x):
    return xor(col for i,col in enumerate(M) if x>>i&1)
def check(r):
    pairs=cells(r)
    good=[];bad=[];allMatrices=[]
    for w in range(1<<len(list(combinations(range(r-1),3)))):
        M=tensor(r,w)
        assert all(at(A,(1<<r)-1)==1<<i for i,A in enumerate(M))
        allMatrices.append(M)
        if any(at(A,x)!=x for A in M for x in A):continue
        fail=sum(1<<k for k,(i,j)in enumerate(pairs)if any(at(M[i],x)!=at(M[j],y)
             for x,y in zip(M[j],M[i])))
        if fail:bad.append([w,fail])
        else:good.append(w)
    for d in range(len(pairs)+1):
        wins=[J for J in combinations(range(len(pairs)),d)if all(any(mask>>k&1 for k in J)for w,mask in bad)]
        if wins:break
    return dict(r=r,total=len(allMatrices),frames=len(good),bad=len(bad),pairs=d,panels=len(wins)),allMatrices,good,bad
def search(records,questions):
    # Full raw integer differences on a common denominator, fixed pair order.
    pairs=list(combinations(range(len(records)),2))
    diffs=[[abs(records[a][j]-records[b][j])for a,b in pairs]for j in range(len(questions))]
    steps=sorted(set(x for D in diffs for x in D if x))
    def cover(level,k):
        choices={}
        for i,D in enumerate(diffs):
            mask=int(''.join('1'if v>=level else '0'for v in D),2)
            if mask:choices.setdefault(mask,i)
        if not choices:return None
        full=(1<<len(pairs))-1
        if full!=reduce(int.__or__,choices):return None
        @lru_cache(None)
        def go(todo,left):
            if not todo:return ()
            if not left:return None
            anchor=todo & -todo
            for M in sorted((M for M in choices if anchor&M),key=lambda m:-(m&todo).bit_count()):
                if left==1 and todo&~M:continue
                ans=go(todo&~M,left-1)
                if ans is not None:return (choices[M],)+ans
            return None
        return go(full,k)
    assert steps
    sol=[]
    for k in range(1,7):
        lo,hi=-1,len(steps)
        while hi-lo>1:
            mid=(lo+hi)//2
            if cover(steps[mid],k) is None:hi=mid
            else:lo=mid
        if lo>=0:
            I=cover(steps[lo],k)
            sol.append(dict(k=k,gap=steps[lo],panel=[questions[i]for i in I]))
            break
    return sol[0]
def go():
    ledger=[]
    for r in range(3,7):
        log,L,good,bad=check(r)
        ledger.append(log)
    assert [v['bad']for v in ledger]==[0,0,0,20]
    assert log==dict(r=6,total=1024,frames=32,bad=20,pairs=3,panels=255)
    # offset A=8, six ages. one external setting per chosen slice and address.
    fields=[]
    for parity in [0,1]:
        times=[(t,i)for t in range(8+parity,14,2)for i in range(3)]
        R=rows(6,times)
        coord=cells(6)
        sig=[[tuple((M[u][a]>>b)&1 for a,b in coord)for u in range(6)]for M in L]
        pool=[(u,t,i)for u in range(6)for t,i in times]
        raw=[[sum(p*q for p,q in zip(R[h],S[u]))*4**(13-t)for u in range(6)for h,(t,i)in enumerate(times)]for S in sig]
        assert len(set(map(tuple,raw)))==1024
        rec={}
        for name,ids in [('frames',good),('basis',good+[w for w,k in bad])]:
            rec[name]=search([raw[j]for j in ids],pool)
        fields.append(rec)
    # Direct proof by enumeration of the reference three-pair panel.
    selected=sum(1<<cells(6).index(x)for x in [(0,1),(0,2),(0,3)])
    assert all(k&selected for _,k in bad)
    return dict(ledger=ledger,frames=good,bad=bad,den=30*4**13,late=fields)
if __name__=='__main__':print(json.dumps(go(),separators=(',',':')))
