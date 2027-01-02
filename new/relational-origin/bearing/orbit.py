"""A signed, angle-free recoding with one controller for both entrances.
Exhaustive lower bounds use rows for equivariance and the actual signed lift."""
from charge import *
H=[66,5,10,20,40,80,33]
LAUNCH={'E':[6,5,7,2],'U':[7,3]}
W=[4,1,6,1]
def roll(h,b):
    b%=7
    return (h<<b | h>>(7-b))&127
def cls(h):return min(roll(h,i)for i in P)
def cod(h,g):
    return min((roll(a,b),roll(c,b))for b in P for a,c in ((h,g),(g,h)))
def moves(h,g):
    # Allow every hot route, even returning to a previous rotation class.
    def rec(j,w):
        if w and j==g:yield w
        if len(w)==4:return
        for i in bits(j):yield from rec(j^H[i],w+[i])
    return list(rec(h,[]))
def dirty(A,v,w):
    z=v
    for b in P:
        for i in w:z=hot(A[(i-4*b)%7],z)
    assert z[0]==v[0]
    return z==inv(v)
def lengths(t):
    _,A,R,x,y,*_=prepare(t)
    v=hot(x,hot(A[0],y) if t=='E' else y)
    states=orbit(A,v)
    T=Counter()
    for u in states:
        h=row(A,u)
        if cls(h)!=h:continue
        for w in moves(h,roll(h,-4)):T[h,len(w),dirty(A,u,w)]+=1
    print(t,'order by canonical row, length, local negation',sorted(T.items()))
    assert {n for _,n,neg in T if neg}=={4}and min(n for _,n,neg in T)==2
def calibration(A,x,y,v,s):
    b=x
    for i in range(s):b=hot(A[(4*i+3)%7],b)
    T=mul(inv(mul(v,b)),y)
    for m in range(1,64):
        z=reduce(mul,[A[(4*s+i)%7]for i in bits(m)])
        if T[0]==z[0]:
            assert (T[1]^z[1]) in [0,2**256-1]
            return m,T==z
    assert False
def entries(t):
    _,A,R,x,y,*_=prepare(t);s=D[t]['u']
    def rec(v,w,q,p):
        h=row(A,v);j=cod(77,h)
        if q and h:
            yield roll(h,-4*s),w,p,calibration(A,x,y,v,s)
        if len(w)>=4 or j in p or h==77:return
        for i,a in enumerate(A+[x]):
            if dot(a,v)and not (q and i==7):yield from rec(hot(a,v),w+[i],q or i==7,p|{j})
    return list(rec(y,[],False,set()))
def policy(g,w,E,U):
    # key is ordered incidence supplied in arbitrary order. Output is
    # destination and actual actor (7 = use opposite resident).
    S={}
    def add(h,y,i,e):
        for b,j in cross(P,range(2)):
            a=roll(h,b);c=roll(y,b)
            K=(a,c) if not j else (c,a)
            v=e^j,(i+b)%7 if i<7 else 7
            if v!=S.setdefault(K,v):raise ValueError
    for d in P:
        y=g
        if d in [1,6]:
            for i in w:
                add(roll(77,4*d),y,i,1);y^=H[i]
        else:add(roll(77,4*d),g,(4*d+3)%7,0)
    for t,o in [('E',E),('U',U)]:
        h=roll(77,4*D[t]['u'])
        for i in o:
            add(77,h,i,1);h^=H[i] if i<7 else 77
        assert h==roll(g,4*D[t]['u'])
    return S
def price():
    E=entries('E');U=entries('U')
    pairs=sorted((max(len(w),len(z)),len(w)+len(z),g,w,z,m,n)for g,w,d,m in E
                 for f,z,k,n in U if g==f and not d&k)
    assert pairs[0][:2]==(3,5)
    print('minimal grade agreement',pairs[0])
    pair2=[(max(len(w),len(z)),len(w)+len(z),g,w,z,m)for g,w,d,m in E
           for f,z,k,n in U if g==f and m==n]
    print('minimum common signed calibration, even allowing collisions',min(pair2))
    feasible=[]
    for a,b,g,w,z,m in pair2:
        if (a,b)>(4,6):continue
        for u in moves(g,roll(g,-4)):
            L,A,R,x,y,*_=prepare('E')
            for i in w:y=hot((A+[x])[i],y)
            if not dirty(A,y,[(i+4)%7 for i in u]):continue
            try:policy(g,u,w,z)
            except ValueError:continue
            feasible.append((a,b,g,w,z,m,u))
    print("minimum deterministic compatible launches",feasible)
    def distinct(g,w):
        seen=set()
        for i in w:seen.add(cls(g));g^=H[i]
        return len(seen)==len(w)
    assert min(feasible)[:2]==(4,5)
    assert [r[:2]for r in feasible if distinct(r[2],r[-1])]==[(4,6)]
    assert (4,6,126,LAUNCH['E'],LAUNCH['U'],(25,False))in pair2
def snapshot(F,x,y,cut,j,a,old,stage='work'):
    return dict(h=row(F,x),g=row(F,y),b=dot(x,y),x=literal(x),y=literal(y),
                at=cut,part=j,actor=a,old=old,stage=stage)
def run_orbit(t,short=False):
    w,l,g,dec=( [2,6,0,2],{'E':[4,0,7,3],'U':[7]},86,[0,3]) if short else (W,LAUNCH,126,[0,3,4])
    d=D[t];L,A,R,x,y,*_=prepare(t);start=x;v=y
    assert [row(A,a)for a in A]==H
    S=policy(g,w,l['E'],l['U'])
    hist=[];opens=[];work=[]
    def record(i,e,j,n):
        assert S[row(A,x),row(A,v)]==(e,i)
        a=(A+[x])[i]
        hist.append((a,e))
        f=snapshot(A,x,v,n,j,i,literal(y),'open'if n<0 else'work')
        f['owner']=e
        (opens if n<0 else work).append(f)
        return hot(a,v if e else x)
    for j,i in enumerate(l[t]):v=record(i,1,j,-1)
    first=v
    for n,c in enumerate(d['cuts']):
        r,s,e=c['r'],c['s'],c['owner']
        assert (literal(x),literal(y))==(c['x'],c['y'])
        assert row(A,v)==roll(g,4*s) and row(A,x)==roll(77,4*r)
        assert e==int((r-s)%7 in (1,6))
        b=x
        for k in range((s-r)%7):b=hot(A[(4*(k+r)+3)%7],b)
        assert inv(reduce(mul,[v,b]+[A[(4*s+i)%7]for i in dec]))==y
        if e:
            for j,i in enumerate(w):v=record((4*s+i)%7,1,j,n)
            y=hot(L[c['k']],y)
        else:
            assert A[(4*r+3)%7]==L[c['k']]
            x=record((4*r+3)%7,0,0,n)
    assert (x,v,y)==(start,first,prepare(t)[4])
    assert len(set((f['h'],f['g'])for f in work))==len(work)==91
    assert not set((f['h'],f['g']) for f in opens)&set((f['h'],f['g']) for f in work)
    for a,e in hist[::-1]:
        if e:v=mul(v,a,True)
        else:x=mul(x,a,True)
    assert (x,v)==(start,y)
    print(t,len(opens),'opening,',len(work),'effective,',len(S),'oriented inputs, signed decoder, return, inverse OK')
    return dict(actors=list(map(literal,A)),open=opens,work=work)
if __name__=='__main__':
    for t in D:lengths(t)
    price()
    for t in D:run_orbit(t,True)
    save('orbit.json',json.dumps({k:run_orbit(k)for k in D},separators=(',',':'))+'\n')
