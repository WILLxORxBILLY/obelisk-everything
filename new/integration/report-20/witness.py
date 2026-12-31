"""All 17 breakpoints of the fixed cell. Pure arithmetic of complex Fourier modes."""
from frontier import *
# Coordinates are (frequency mod 8, multiplicity). Orbit seed coefficients are
# positive square roots of the rational weights. A special sign effect on mode
# zero is the scaled projection onto the negative seed's normalized zero part.
def make(k,d,e):
    start=[{(0,0):1},{(0,1):1}]
    if k<=2:
        pos={(j,2):Q(1,4)for j in range(0,8,2)}
        t=8 if k<=1 else 4
        r=6+t-d;M=[0,2,4,6][:r]
        neg={(j,3):Q(1,t)for j in range(t)if j not in M}
        for j in M:
            if j:neg[j,2]=Q(1,t)
            else:
                neg[0,0]=neg[0,1]=Q(1,t*(6 if r==1 else 2))
                if r==1:neg[0,2]=Q(4,t*6)
        z=(6 if r==1 else 2)*e
        y=Q(4,r-1)*e if r>1 else 0
    elif k<=4:
        pos={(j,0):Q(1,4)for j in (0,2,4,6)}if k==3 else {(j,0):Q(1,2)for j in (0,2)}
        share=d==(6 if k==3 else 4)
        neg={(1,3):Q(1,2),(2,0 if share else 3):Q(1,2)}
        z=0;y=(4 if k==3 else 2)*e
    elif k==5:
        pos=start[0];neg={(0,0):Q(1,2),(0,1):Q(1,2)}if d==2 else {(0,3):1}
        z=2*e;y=0
    else:
        start[1]=start[0];pos=start[0]
        neg=start[0] if d==1 else {(0,3):1}
        z=e;y=0
    return [start[0],pos,neg,start[1]],z,y

def test(seq,k,d,e):
    seeds,z,y=make(k,d,e)
    S=set().union(*seeds);assert len(S)==d and 0<=z<=1 and 0<=y<=1
    for i,(v,word)in enumerate(zip(seeds,seq)):
        assert sum(v.values())==1
        assert all(j*len(word)%8==0 for j,h in v)
        for u in range(i):
            if set(word)&set(seq[u]):assert not set(v)&set(seeds[u])
        for a,b in it.combinations(range(len(word)),2):
            if word[a]!=word[b]:continue
            # 1,z,z²,z³ independent for primitive eighth root z.
            m=[0]*4
            for (j,h),p in v.items():
                t=j*(a-b)%8;m[t%4]+=p*(1 if t<4 else -1)
            assert not any(m)
    neg=seeds[2];zero=sum(p for (j,h),p in neg.items()if not j and h!=3)
    def bad(i,v):
        # Positive vectors hit at most one zero coordinate each. For a negative
        # vector the whole zero part lies on the associated projective line.
        prob=0
        for (j,h),p in v.items():
            if h==3:t=1
            elif j==0:t=z if i==2 else z*neg.get((j,h),0)/zero if zero else 0
            elif (j,h) in neg:t=y
            else:t=0
            prob+=p*t
        return 1-prob if i==2 else prob
    errors=[bad(i,v)for i,v in enumerate(seeds)]
    assert max(errors)==e,(k,d,errors,e)
    return dict(k=k,d=d,e=str(e),freq=[[[j,h,str(p)]for (j,h),p in sorted(v.items())]for v in seeds],loss=list(map(str,errors)))

if __name__=='__main__':
    obj=json.load(open('data/audit.json'))
    trials=[test(obj['cell'][k],k,d,Q(e))for k,r in enumerate(obj['small'])for e,d in r]
    save('vectors',trials)
    print(len(trials),'small-cell constructions checked with exact cyclotomic zeros and rational worst losses')
