"""Exact tests on supplied sign correlations. Use None for unspecified rows."""
from verify import *
import importlib.util
spec=importlib.util.spec_from_file_location('old',Path('../06/decide.py'))
old=importlib.util.module_from_spec(spec);spec.loader.exec_module(old)
def unpack(c):
    values=[None if a is None else F(a) for a in c]
    assert len(values)==10 and values[0] is not None and all(abs(v)<=1 for v in values if v is not None)
    return values
def solve(c):
    x=unpack(c)
    active=[j for j,z in enumerate(x) if z is not None]
    books=read('certificates')
    mask=[j for j in active if j>=3]
    opts=list(options(mask,x[0]==0,books))
    # Necessary projection tests are valid on larger menus as well.
    best=None
    for code,C in books.items():
        T=C['tests']
        if 0 not in T and x[0]!=0:continue
        for f,_ in C['facets']:
            for op in ops:
                g=transform(f[1:],op)
                if any(v and x[j] is None for j,v in enumerate(g)):continue
                y=f[0]+dot(g,[v or 0 for v in x])
                if y<0 and (not best or y<best['value']):
                    best=dict(status='no',code=code,cut=[f[0]]+g,value=y)
    if best:return best
    if not opts:return radial(x) or box(x) or dict(status='outside templates')
    code,s=opts[0]
    C=books[code];T=C['tests']
    exp={}
    for v,w in C['vertices']:
        for o in group(T):
            vec=transform(transform(v[1:],o),s)
            assert all(i in {perm(s)[j] for j in T} or (i==0 and x[0]==0) for i in active)
            proj=tuple(F(vec[i],v[0]) for i in active)
            exp[proj]=[[p,*move(move(a,o),s)] for p,*a in w]
    cols=list(exp)
    M=[[1]*len(cols)]+[[1+v for v in row] for row in zip(*cols)]
    rhs=[F(1)]+[1+x[i] for i in active]
    law,y=old.simplex(M,rhs)
    if y:return dict(status='no',code=code,dual=y,rows=active)
    mix=[[p,exp[cols[i]]] for i,p in law.items()]
    for j in active:
        assert sum(p*mixture(w)[j] for p,w in mix)==x[j]
    assert all(all(z==mixture(w)[0] for z in mixture(w)[10:]) for p,w in mix)
    return dict(status='yes',code=code,plans=mix,order=lcm(*(len(w[0][1]) for p,w in mix)),
                points=sum(2*len(a) for p,w in mix for q,a,c,b in w))
def radial(x):
    # An exact segment on a full sign ray, or the monotone interpolation
    # chain in the cube. The all-zero point uses fair independent constants
    # for cross moments and independent slots (period two) for self steps.
    from radial import key,rep
    rays=read('rays')
    def corner(v,limit):
        s=key(rep(v))
        op=next(o for o in ops if transform(signs(s),o)==list(v))
        r,b,z,w,g,m=rays[s]
        if limit<=F(r):return F(r),b,op,None
        if limit<=F(z):return F(z),w,op,None
        return None,None,None,[g[0]]+transform(g[1:],op)
    mix=[]
    def put(v,limit,mass):
        if not mass:return
        r,w,op,g=corner(v,limit)
        if g:return g
        mix.append([mass*limit/r,[[p,*move(word,op)] for p,*word in w]])
    y=[v or F(0) for v in x]
    r=max(map(abs,y))
    if r<=F(1,5):
        prob=[(1+5*v)/2 for v in y]
        a=F(0)
        for b in sorted(set(prob+[F(1)])):
            put([1 if p>=b else -1 for p in prob],F(1,5),b-a);a=b
    elif len(set(map(abs,y)))==1:
        g=put([1 if v>0 else -1 for v in y],r,F(1))
        if g:
            value=g[0]+dot(g[1:],y)
            if value<0:return dict(status='no',code='ray',cut=g,value=value)
            return
    else:return
    slack=1-sum(p for p,w in mix)
    if slack:
        mix.append([slack,[[F(1,32),'+'+a,b+c,d+e] for a,b,c,d,e in product('+-',repeat=5)]])
    assert all(sum(p*mixture(w)[j] for p,w in mix)==v for j,v in enumerate(y))
    assert all(all(z==mixture(w)[0] for z in mixture(w)[10:]) for p,w in mix)
    return dict(status='yes',code='ray',plans=mix,order=lcm(*(len(w[0][1]) for p,w in mix)),
                points=sum(2*len(a) for p,w in mix for q,a,c,b in w))

def box(x):
    # C5 and its projections. Require all entries used by the lower proof.
    if any(x[j] is None for j in [0,1,2,3,4,6,8,9]):return
    w=read('five')['w']
    r=mixture(w)
    if all(z is None or z==r[j] for j,z in enumerate(x)):
        plans=[[F(1),w]]
    else:
        y=[F(0) if z is None else 2000*z-1999*r[j] for j,z in enumerate(x)]
        if max(map(abs,y))>F(1,30):return
        axes=read('axes')
        plans=[[F(1999,2000),w]]
        for j,z in enumerate(y):
            if z:plans.append([3*abs(z)/2000,axes[str(j)+('+' if z>0 else '-')]])
        missing=1-sum(p for p,_ in plans)
        assert missing>=0
        if missing:plans.extend([[missing/2,axes[k]] for k in ['0+','0-']])
    values=[(p,mixture(row)) for p,row in plans]
    assert sum(p for p,_ in plans)==1 and all(z==v[0] for p,v in values for z in v[10:])
    assert all(z is None or sum(p*v[i] for p,v in values)==z for i,z in enumerate(x))
    return dict(status='yes',code='box',plans=plans,order=18,minimum=18,
                points=sum(2*len(a) for p,row in plans for q,a,c,b in row))

if __name__=='__main__':
    import sys
    print(json.dumps(solve(json.loads(sys.argv[1])),default=str))
