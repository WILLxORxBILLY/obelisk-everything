"""Decide H_t = 0 for arbitrary repeat rates in 34678. Canonical extension on the other two steps."""
from drift import F,M,vector,local,decide as minimum,mixture,save
import sys,json
def vmax(p):
    t=F(1,p)
    # sum |p-2j| for j=1,...,p-1
    h=(p-1)//2
    return 1-3*t+2*t*t-2*h*(p-h-1)*t*t

def full(p,b,v):
    x=vector(F(1,p),b)
    for i,s in ((3,-1),(4,1),(6,-1),(8,1)):x[i]+=s*v
    return x
def reverse(rows,p):
    # Reverse rank on alternate paired starts within each group of equal initial spin.
    groups={1:[],-1:[]}
    for q,a,c,b in rows:groups[1 if a[0]==b[0] else -1].append((q,a,c,b))
    for group in groups.values():
        for (q,a,c,b),(_,u,_,w) in zip(group,reversed(group)):
            X=[1 if i==j else -1 for i,j in zip(a,b)]
            assert X==[1 if i==j else -1 for i,j in zip(u,w)]
            y=list(a)
            for i,s in enumerate(X):
                r=i%p
                if s<0 and r and (r//2)%2:
                    y[i]=u[i];y[(i+1)%len(a)]=u[(i+1)%len(a)]
            z=''.join(h if s==1 else ('-' if h=='+' else '+') for h,s in zip(y,X))
            yield [q,''.join(y),c,z]

def decide(x):
    k,b,c,d,a,f,g,j=map(F,x)
    s,delta,t=local([k,b,c,d,a,0,f,g,j,0])
    if not 0<t<F(1,4) or delta!=2*t*t:return dict(status='outside equality')
    p=1//t
    v=a-2*t+1
    if t*p!=1:return dict(status='no',reason='window',window=p)
    if s!=t or [k,b,c,d,a,f,g,j]!=[full(p,b,v)[i] for i in M]:
        return dict(status='no',reason='forced identities')
    if abs(b)>(p%2)*t*t:return dict(status='no',reason='even window',window=p-p%2)
    if not 0<=v<=vmax(p):return dict(status='no',reason='repeat interval',v=v,limit=vmax(p))
    def endpoint(high):
        for sign in ((1,-1) if p%2 else (0,)):
            r=(1+sign*b*p*p)/2 if sign else F(1)
            if not r:continue
            z=full(p,sign*t*t,0)
            w=minimum([z[i] for i in M])['plans']
            for q,*row in (reverse(w,p) if high else w):
                yield [r*q,*row]
    rows=[]
    for flag,w in enumerate((1-v/vmax(p),v/vmax(p))):
        if w:rows.extend([[w*q,*row] for q,*row in endpoint(flag)])
    return dict(status='yes',minimum=p if p%2 else 2*p,v=v,limit=vmax(p),plans=rows)
def tests():
    demo=[]
    for p in range(5,26):
        t=F(1,p)
        for b in ([-t*t,F(2,3)*t*t,t*t] if p%2 else [F(0)]):
            assert vmax(p)==1-3*t+2*t*t-sum(abs(t+b-2*j*t*t) for j in range(1,p))
            for r in (0,F(1,3),1,F(1001,1000),-1):
                x=full(p,b,r*vmax(p))
                z=decide([x[i] for i in M])
                assert (z['status']=='yes')==(0<=r<=1)
                if z['status']=='yes':
                    w=z['plans']
                    y=mixture(w)
                    assert list(y[:10])==x,(p,b,r,y,x)
                    assert all(u==x[0] for u in y[10:])
                    assert len(w[0][1])==z['minimum']
                    assert len(w)<=4*p
                if p<=8 and r in (0,1,F(1,3)) and b in (t*t,0):
                    demo.append(dict(x=x,p=p,r=r,**z))
    save('boundary',demo)
    print('Complete parabolic boundary p=5..25, both extremes and mixtures. One part per thousand beyond upper bound rejected.')
if __name__=='__main__':
    if len(sys.argv)==1:tests()
    else:print(json.dumps(decide(json.loads(sys.argv[1])),default=str))
