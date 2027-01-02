"""Evaluate the action classifier on native profiles as case vectors.
Compare to an independent unrolled .obl trace. Branch issuance stays outside."""
from fixtures import *
from fork import V
from orbit import LAUNCH,W
def guards(p,F,states):
    z=p.z
    states=states+[(b,a,1-e,i)for a,b,e,i in states]
    for j,n in enumerate(('own','remote')):
        z.append('case '+n+' = '+vec(s[j][0]for s in states))
        for i in P:z.append(f'read {n}{i} = compare({F[i][0]},{n})')
    def fold(key,x):return reduce(lambda u,v:key+'('+u+','+v+')',x)
    z.append('read full = '+vec([1]*len(states)))
    by=[set()for _ in range(8)]
    for a,b,e,i in states:
        if not e:by[i].add((row([q[2]for q in F],a[2]),row([q[2]for q in F],b[2])))
    def cond(h,g):
        return fold('change',[s if hit(y,i)else 'other(full,'+s+')' for y,n in ((h,'own'),(g,'remote'))
                             for i in P for s in [n+str(i)]])
    for i,m in enumerate(by):
        if not m:continue
        cells=[]
        for j,(h,g) in enumerate(sorted(m)):
            name=f'cell{i}k{j}';z.append('read '+name+' = '+cond(h,g));cells.append(name)
        z+=['read gate'+str(i)+' = '+fold('other',cells),
            'read want'+str(i)+' = '+vec(int(not e and k==i)for a,b,e,k in states)]
        for b in (0,1):z.append(f'prove force(gate{i},{b},want{i},{b})')
def test(t,bank):
    p=Program(t);A=p.A;x=p.x;y=p.y
    Z=[];states=[];logical=y
    def stage(i,e):
        nonlocal x,y
        states.append((x,y,e,i))
        a=(F+[x])[i]
        Z.append((a,e))
        if e:y=p.call(a,y)
        else:x=p.call(a,x)
    if bank:
        m1=p.call(x,A[0]);m=p.call(A[2],m1);F=A[1:]+[m]
        # Relative word test for the second contact.
        for j in (0,1):
            u=F[:6]+[x]
            if j:u[1]=m1
            z=reduce(p.cat,[a[1] for a in u])
            v=(m1,A[2])[j]
            assert reduce(mul,[a[2]for a in u])==(inv(v[2]) if j else v[2])
            d=p.xor(p.bit(z),p.bit(v[1]));p.err.append(p.xor(p.one,d)if j else d)
    else:
        F=A
        for i in LAUNCH[t]:stage(i,1)
    first=y;R=prepare(t)[2]
    for c in D[t]['cuts']:
        r,s,e=c['r'],c['s'],c['owner'];i=R.index(c['k'])
        if bank:
            for Is,z in enumerate((x,y)):
                b=p.xor(p.cmp(F[0][0],z[0]),p.cmp(F[6][0],z[0]))
                p.err.append(p.xor(b,p.one)if Is else b)
            z=p.call(A[i],y if e else x)
            for a in ([i-1]if i else V[e]):stage(a,e)
            p.same(y if e else x,z)
        else:
            b=x
            for j in range((s-r)%7):b=p.call(A[(4*(r+j)+3)%7],b)
            u=[y,b]+[A[(4*s+i)%7]for i in (0,3,4)]
            sign=p.bit(reduce(p.cat,[a[1]for a in u]))
            p.err.append(p.xor(p.one,p.xor(sign,p.bit(logical[1]))))
            p.same((reduce(p.xor,[a[0]for a in u]),logical[1],
                    inv(reduce(mul,[a[2]for a in u]))),logical)
            if e:
                for a in W:stage((a+4*s)%7,1)
                logical=p.call(A[i],logical)
            else:stage(i,0)
    p.same(x,p.x);p.same(y,first)
    for a,e in reversed(Z):
        if e:y=p.call(a,y,True)
        else:x=p.call(a,x,True)
    p.same(x,p.x);p.same(y,p.y)
    if bank:p.same(p.call(x,p.call(A[2],m,True),True),A[0])
    guards(p,F,states)
    out=p.finish('Fork'if bank else'Ring')
    assert all(out[n]==out['want'+n[4:]]for n in out if n.startswith('gate'))
if __name__=='__main__':
    for k in D:
        for bank in [False,True]:test(k,bank)
