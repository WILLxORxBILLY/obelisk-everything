"""Exact path lengths of paired columns, plus native use with disjoint words."""
from prices import *
from calls import run as rooted
from functools import lru_cache
from collections import defaultdict
from hashlib import sha256

@lru_cache(None)
def column(i,j):
    if i+j<=1:return {0:Fraction(1)}
    m=(1<<i)-1;k=(1<<j)-1
    R=defaultdict(Fraction)
    for a,b,c in [(1,0,m),(0,1,k),(1,1,m*k)]:
        if c:
            for t,p in column(i-a,j-b).items():R[t+i+j-1]+=Fraction(c,m+k+m*k)*p
    assert sum(R.values())==1
    return dict(R)
@lru_cache(None)
def tree(s,mode='original'):
    if s<4:return {0:Fraction(1)}
    R=defaultdict(Fraction)
    sizes=[a for a in range(1,s)if mode!='even' or a%2==0]
    for a in sizes:
        wt=Fraction(comb(s,a),sum(comb(s,a0) for a0 in sizes))
        for i,p in column(a-1,s-a-1).items():
            for j,q in tree(a).items():
                for k,r in tree(s-a).items():R[i+j+k]+=wt*p*q*r
    assert sum(R.values())==1
    return dict(sorted(R.items()))
def stats(n):
    f=tree(n);e=tree(n,'even');limit=((1<<n)-1)//n
    assert max(f)==comb(n-1,3) and max(e)==comb(n-2,2)+comb(n-3,3)
    assert max(e)<=limit
    assert [s for s in range(4,128) if s*comb(s-1,3)>(1<<s)-1]==[7,8]
    assert (max(f),max(e),sum(p for k,p in f.items()if k>limit))==(
        (10,7,0) if n==6 else (35,25,Fraction(88,35433)))
    if n==6:assert sum(k*p for k,p in f.items())==Fraction(1320,217)
    out={}
    for name,R in [('all',f),('even',e)]:
        mean=sum(k*p for k,p in R.items())
        over=sum(p for k,p in R.items() if k>limit)
        print(n,name,'range',min(R),max(R),'mean',mean,'over capacity',over)
        out[name]={str(k):[str(p),float(p)]for k,p in R.items()}
    return out
def replay():
    records=[]
    for row in json.loads(Path('peer/paired.json').read_text()):
        n=row['n'];F=tuple(row['frame']);tr=row['requests']
        assert F in bank(n)[1:] and row['answer']==sorted(F)
        d=(len(tr)*n).bit_length()
        schedule=history(n,d);assert len(schedule)>=len(tr)
        used=set();tally=0
        for i,(sha,x,y,z,b,observed)in enumerate(tr):
            W=schedule[i];batch=[W[v]for v in F]
            assert len(set(batch))==n and used.isdisjoint(batch)
            used.update(batch)
            bit,raw=rooted(n,(F,x,y,z),W)
            assert bit==b==observed
            tally+=raw.count('turn(')
            records.append([row['name'],i+1,x,y,z,bit,d,batch,sha,sha256(raw.encode()).hexdigest()])
        assert len(used)==n*len(tr)
        print(row['name'],len(tr),'actual paired calls with no repeats | d',d,'| distinct words',len(used),'| turns',tally)
    assert len(records)==30
    save('fresh.jsonl',''.join(json.dumps(v,separators=(',',':'))+'\n'for v in records))
if __name__=='__main__':
    save('lengths.json',json.dumps([stats(n)for n in (6,8)],separators=(',',':'))+'\n')
    replay()
