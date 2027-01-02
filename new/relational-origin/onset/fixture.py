"""Finite signed terms on the pinned Rust core. Prove the hit and return vectors.
Explicitly separate the 8-port grade model, signed words and installed roles."""
from diamond import *
from gate import ports,names,J,run,emit,spell,vec,coords

def check(bank):
    t=names(8);z=ports(J,t,ROSTER[bank]);memo={}
    def put(expr):
        if expr not in memo:memo[expr]=emit(z,expr)
        return memo[expr]
    def cat(a,b):return put(f'enact({a},{b})')
    def cmp(a,b):return put(f'compare({a},{b})')
    def bit(a):return put(f'enact({a},"sign")')
    def xor(a,b):return put(f'other({a},{b})')
    v=[(p,put(f'word("{spell(g)}")'),(g,s))for p,g,s in zip(t,ROSTER[bank],SIG)]
    a,b,y=v[:3];c=(put(f'produce({a[0]},{b[0]})'),cat(a[1],b[1]),mul(a[2],b[2]))
    start=(a,b,c,y)
    checks={};actual=[];expected=[]
    def step0(s,i,j,r=False):
        p,w,x=s[i];q,l,u=s[j];h=dot(x,u)
        actual.append(cmp(p,q));expected.append(h)
        w1=cat(cat(w,w),w)if r else w
        row=(put(f'turn({p},{q})'),cat(l,w1)if h else l,mul(u,x,r)if h else u)
        checks[row[:2]]=row[2]
        return s[:j]+(row,)+s[j+1:]
    def follow(w):
        s=start
        for a in w:s=step0(s,*a)
        return s
    def diff(s):
        return [d for (p,w,_),(q,l,_) in zip(start,s)
                for d in [xor(cmp(p,a),cmp(q,a))for a in t]+[xor(bit(w),bit(l))]]
    one=cmp(t[0],t[1])
    exact=[];classes=[]
    s=start
    for act in win:
        rows=[]
        x=tuple(r[2]for r in s)
        for (i,j),_ in productive(x):
            k,d=next((k,d)for k,d in orders if len({i,j,k,d})==4 and not dot(x[j],x[k]))
            p=xor(xor(s[i][0],s[k][0]),s[d][0])
            w=cat(cat(s[i][1],s[k][1]),s[d][1])
            r=mul(mul(x[i],x[k]),x[d])
            checks[p,w]=r
            assert r[0] in (0,6)
            exact.extend(cmp(p,u[0])for u in s)
            exact.append(xor(cmp(p,t[5]),cmp(p,t[6])))
            rows.append([cmp(p,t[5]),bit(w)])
            classes.extend(rows[-1])
            assert (r==(0,0))==((i,j)==act)
        s=step0(s,*act)
    exact+=diff(s)
    # All 104 comparison circuits. Compare each final grade via all eight readers.
    flags=[];expected_flags=[]
    for w in find(seed(bank))[0]:
        u=follow(w);d=diff(u)
        for k,(_,_,x) in enumerate(u):
            a=start[k][2]
            expected_flags.extend([B[a[0]^x[0]][p]for p in ROSTER[bank]]+[(a[1]^x[1])&1])
        flags.extend(d)
    alt=follow(win[::-1])
    for p in orders:
        if p not in [a for a,_ in productive(seed(bank))]:continue
        exact+=diff(follow([p]*4))+diff(follow([p,(*p,True)]))
    exact+=diff(follow(bad))
    m=follow([(0,3),(1,3),(0,3,True),(1,3),(0,3)])
    exact+=diff(m)
    # Audit the first parent vs the product.
    exact.append(xor(cmp(t[0],c[0]),one))
    for k,x in [('hits',actual),('wanted',expected),('test',classes),('errors',exact),
                ('opposite',diff(alt)),('returns',flags),('spec',expected_flags)]:
        z.append('read '+k+' = '+vec(x))
    z+=['prove force(hits,0,wanted,0)','prove force(hits,1,wanted,1)',
        'prove force(returns,0,spec,0)','prove force(returns,1,spec,1)',
        'prove force(other(errors,errors),0,errors,0)',
        'refute force(other(opposite,opposite),0,opposite,0)']
    out=run(z,'First'+bank)
    assert not any(out['errors'])and out['hits']==expected and out['returns']==expected_flags
    assert out['opposite']==[0]*35+[1]
    for n in (0,8,16):
        assert sorted(zip(out['test'][n:n+8:2],out['test'][n+1:n+8:2]))==[(0,0),(0,1),(1,0),(1,1)]
    for (p,w),(g,s)in checks.items():
        assert out[p]['answers']==[B[g][r]for r in ROSTER[bank]]
        assert (out[w]['x'],out[w]['z'])==coords(g) and out[w]['sign']==(s&1)
    print(bank,'calls',len(actual),'checked terms',len(checks),'return bits',len(flags),'zero differences',len(exact),'guard',''.join(map(str,out['test'])))

for bank in ROSTER:check(bank)
