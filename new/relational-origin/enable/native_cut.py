"""Native local proposals, substituted actuator, actual profile products and signed monomial tests."""
from closure import *
from native_mark import ports,store,emit,combine,vec,read,extract,diff
import tempfile,os,subprocess
def contact():
    J,E,U=bank(8)
    roles=lambda k:[k+str(i)for i in range(8)]
    z=ports(J,['x','t','spare','shadow']+roles('e')+roles('u')+['v'+str(i) for i in E],
            (7,3,1,64)+E+U+E)
    z[1]=z[1].replace('[x,t,spare,shadow,e0,e1,e2,e3,e4,e5,',
        '[x=[1,0],t=[1,1],spare=[1,2],shadow,e0,e1,e2,e3,e4,e5=[0,1],')
    z+=['line xa = line(x,e5)','line at = line(e5,t)','line ad = line(e5,spare)',
        'line xd = line(x,spare)','line xt = compose(xa,at)',
        'prove witness(ad,xa,at)','refute witness(xd,xa,at)','zero = other(x,x)']
    put=lambda s:emit(z,s)
    plus=lambda *xs:put(combine(xs))
    delta=lambda u,v:put(diff(u,v))
    turn=lambda u,v:put(f'turn({u},{v})')
    prod=lambda u,v:put(f'produce({u},{v})')
    flags=[];held=[];starts=[];stops=[];fires=[];legs=[];pres=[];roots=[];matrix=[];checks=[]
    for label in 'eu':
        P=roles(label)
        y=turn(P[5],'x');T=turn(P[5],'t')
        checks.extend([prod(P[5],'x'),prod(P[5],'t'),prod('x',y),prod('t',T)])
        def qualify(l,r):
            a=plus(l,r)
            tests=[plus(t,delta(l,delta(a,t)))for t in ['t',T]]
            parts=[]
            for u in P:
                p=delta(delta(u,l),r)
                for h in tests:p=delta(p,h)
                parts.append(p)
            return plus(*parts)
        # At a pending cut the complete proposed frame is already computable.
        v=qualify('x',y)
        pred=turn(v,y)
        # Symmetric production. Exactly one term is positive in each pair.
        def star(j):
            return plus(prod(j,'t'),prod(j,T))
        H=star(y);K=star(pred)
        quiet=plus(y,'t');quiet2=plus(pred,'t')
        checks.extend([v,H,K,prod(H,K),prod(y,'t'),quiet,quiet2,prod(quiet,quiet2)])
        for pair2 in [(H,K),(y,pred),(quiet,quiet2)]:
            for u in ['t',T]:
                for r in pair2:matrix.append(delta(u,r))
        l,r='x',y;route=[(l,r)]
        for i in range(4):
            u=qualify(l,r)
            nextval=turn(u,r)
            flags.append(u);roots.append(star(nextval))
            route.append((r,nextval));l,r=r,nextval
        # Same initial residents and same qualified proposal in each alternative.
        real=turn(P[6],y)
        copy=turn('shadow',y)
        for j,(l,r) in enumerate([route[0],(y,real),(y,copy),route[4],('x',turn(P[6],real))]):
            # Last case rolls back both held versions. Ground truth is supplied only to the tests.
            starts.append(plus('x',y));stops.append(plus(l,r));held.extend([l,r])
            fires.append(int(j in (1,3,4)));legs.append(int(j==1))
            pres.append(int(j!=2))
    for name,L in [('gate',flags),('retained',held),('roots',roots),('prep',checks),('mtx',matrix)]:read(z,name,L,J)
    z+=['case inputs = '+vec(starts),'case outputs = '+vec(stops),'read pre = compare(t,inputs)',
        'read post = compare(t,outputs)','read changeSeen = other(pre,post)',
        'read payment = '+vec(fires),'read single = '+vec(legs),'read sealed = '+vec(pres),
        'read locked = change(changeSeen,sealed)',
        'prove force(changeSeen,1,payment,"free")','prove force(changeSeen,0,payment,"free")',
        'refute covers(changeSeen,payment)','prove force(locked,1,payment,1)',
        'prove force(locked,1,single,1)','refute covers(locked,payment)',
        'prove covers(locked,single)']
    d=store('Cut',z)
    for name,row in [('gate',[64,32,64,32]),('retained',[7,39,39,103,39,103,7,39,7,39]),
        ('roots',[68,68,4,4]),('prep',[39,35,32,32,64,4,68,64,0,36,100,64]),
        ('mtx',[3,3,35,35,0,0,35,35,0,0,0,0])]:
        assert extract(d,name,8)==row*2,(name,extract(d,name,8))
        print(name,'in E and U',row)
    assert d['changeSeen']==[0,1,1,0,0]*2
    print('E and U in stop, genuine, substitute, lap, undo | change',d['changeSeen'],'designated payment',fires)
    # Replacing an installed port by a produced profile is a type error.
    bad=z[:z.index('zero = other(x,x)')]+['alias = produce(e5,t)','line bad = line(x,alias)']
    s='\n'.join(bad)+'\n';save('NoPort.obl',s)
    q=subprocess.run([os.environ['B'],'run','NoPort.obl'],capture_output=True,text=True)
    assert q.returncode!=0 and 'port' in (q.stdout+q.stderr).lower(),q
    print('Generated operand rejected as line end',q.returncode,(q.stderr+q.stdout)[:180].strip())
    print('Cut program totals',[(w,sum(s.count(w+'(') for s in z)) for w in ['turn','produce','other','compare','change']])
def monomials():
    z=['model Lift {',' port [p,q]',' compare = [[0,1],[1,0]]','}']
    checks=[];expect=[];pairs=[]
    def word(s):return emit(z,f'word("{s}")')
    def cat(a,b):return emit(z,f'enact({a},{b})')
    def sign(c):return emit(z,f'enact({c},"sign")')
    def case(P,Q,M):
        for i,j in times(range(2),repeat=2):
            a=cat(P[i],Q[j]);b=cat(Q[j],P[i])
            pairs.append((a,b,M[i*2+j]))
            checks.append(emit(z,f'other({sign(a)},{sign(b)})'))
            expect.append(int(M[2*i+j]))
    # Triangular embedding into the nondegenerate four-cell word algebra.
    for n in range(16):
        M=f'{n:04b}'
        lower=['','1',M[0]+M[2],M[1]+M[3]+'1']
        w=[word(''.join('Z' if x=='1'else 'I' for x in s)+'X'+'I'*(3-i))for i,s in enumerate(lower)]
        case(w[:2],w[2:],M)
    # Independent chart of the actual rank-four span. Site strings are an explicit audit quotation.
    g=[word(s) for s in ['XI','YI','ZX','ZY']]
    def lift(n):
        subset=next(c for k in range(1,5) for c in combinations(range(4),k) if add([3,35,4,68][i] for i in c)==n)
        factors=[g[i] for i in subset];q=factors[0]
        for r in factors[1:]:q=cat(q,r)
        return cat(word('iII'),q) if len(subset) in (2,3) else q
    for u,v in [(4,68),(39,103),(36,100)]:case(g[:2],[lift(u),lift(v)],cross((3,35),(u,v)))
    z+=['read signs = '+vec(checks),'read expected = '+vec(expect),
        'prove covers(signs,expected)','prove force(signs,0,expected,0)','prove force(signs,1,expected,1)',
        'refute force(signs,0,expected,1)']
    d=store('Terms',z)
    assert d['signs']==expect
    for a,b,c in pairs:
        u,v=d[a],d[b]
        assert (u['x'],u['z'])==(v['x'],v['z']) and (u['phase']-v['phase'])%4==2*int(c)
    assert all(len({(d[a]['x'],d[a]['z'])for a,b,c in pairs[i:i+4]})==4 for i in range(0,len(pairs),4))
    print(len(pairs),'ordered-product comparisons, terminal signs for actual charts',d['signs'][-12:])
    print('All 16 cross matrices x 16 sign choices')
    for m in range(16):
        for factors in times([1,-1],repeat=4):
            u=[factors[i]*factors[j+2]for i,j in times(range(2),repeat=2)]
            v=[a*(-1)**b for a,b in zip(u,d['signs'][4*m:4*m+4])]
            assert (u==v)==(m==0) and (u==[-x for x in v])==(m==15)
if __name__=='__main__':contact();monomials()
