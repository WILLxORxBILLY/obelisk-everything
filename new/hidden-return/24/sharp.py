"""Rigorous extremal-ray intervals, separate from the spectral normalization."""
from switch import mat, bounds, F, isqrt, Path, json, csv
def gamma(i):
    # floor i*(3-sqrt(5))/2 by strict irrationality for positive i
    return (3*i-isqrt(5*i*i)-1)//2 if i else 0
def rays(w):
    a,b,c,d=mat(w[::-1]);assert a*d-b*c==1
    return F(c,a),F(d,b)
def sandwich(n):
    low=''.join('AB'[gamma(i+1)-gamma(i)]for i in range(n))
    up='B'+low[1:]
    r=rays(low)
    t=rays(up.translate(str.maketrans('AB','BA')))
    m=[1/(1+x*y)for x,y in zip(r[::-1],t[::-1])]
    return dict(n=n,lower=low,upper=up,r=bounds(*r),ell=bounds(*t),signal=bounds(*m),
                error=bounds(*(x/16 for x in m)),uncertainty=bounds(m[1]-m[0],m[1]-m[0],66))
def balanced(s):
    for k in range(1,len(s)):
        ns=[s[j:j+k].count('B')for j in range(len(s)-k+1)]
        if max(ns)-min(ns)>1:return False
    return True
def improvement(s,x):
    for k in range(2,len(s)+1):
        idx={}
        for i in range(len(s)-k+1):
            w=s[i:i+k];p=w.count('B')
            for u in [p-2,p+2]:
                if u not in idx:continue
                j=idx[u];v=s[j:j+k]
                assert j+k<=i and v[1:-1]==w[1:-1]==w[-2:0:-1] and v[0]==v[-1]!=w[0]==w[-1]
                t=s[:j+k-1]+s[j+k-1:i+1][::-1]+s[i+1:]
                assert (mat(t)[0]>x or (mat(t)[0]==x and t<s)) and t.count('B')==s.count('B'),(s,w,v,t,mat(s),mat(t))
                return t
            idx[p]=i
    raise AssertionError(s)
def check():
    ss=[sandwich(n) for n in [3,5,8,13,21,34,55,89,144]]
    for v,u in zip(ss,ss[1:]):
        assert v['error'][0]<=u['error'][0]<=u['error'][1]<=v['error'][1]
    assert F(ss[-1]['error'][1])-F(ss[-1]['error'][0])==F(1,10**46)
    j=json.loads(Path('data/exact.json').read_text())
    a,A=map(F,j['alpha']);r,R=map(F,j['R'])
    groups={};bad=ties=0
    for w,p,x,*_ in list(csv.reader(open('data/words.csv')))[1:]:
        n=len(w);p=int(p);x=int(x)
        if not balanced(w):ties+=mat(improvement(w,x))[0]==x;bad+=1
        if (n,p)not in groups or groups[n,p][0]<x:groups[n,p]=x,w
    rows=[]
    for n in range(15):
        scores=[]
        for p in range(n+1):
            x,w=groups[n,p];assert balanced(w)
            scores.append((x*a**p/R**n,x*A**p/r**n,w))
        l,h,w=max(scores)
        assert all(y<l for _,y,s in scores if s!=w)
        rows.append(dict(n=n,word=w,signal=bounds(l,h)))
    Path('data/minimax.json').write_text(json.dumps(dict(scales=ss,extremes=rows,improved=bad-ties,ties=ties),indent=2)+'\n')
    print(bad-ties,'strict reversal improvements,',ties,"lexical ties,",len(groups),'count classes')
    print('Uniform infimum',*ss[-1]['error'])
if __name__=='__main__':check()
