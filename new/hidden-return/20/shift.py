"""Independent variant of D5. Local silence, ambient carriers and joint prices."""
from contact import *
from native import Job,vec
import sys,subprocess
from collections import deque

def frame(n):
    b=B[n];p=(1,33,38,54) if n==6 else (3,35,36,100)
    assert table(b,p)==[[int(i^j==1)for i in range(4)]for j in range(4)]
    z=[x for x in range(1<<n) if all(not hit(b,u,x) for u in p)]
    basis=[]
    for x in z:
        if x not in span(basis):basis.append(x)
    assert len(z)==1<<(n-4)
    return b,p,z,basis

def capsule(b,g):
    (x,u,v),=g[1]
    assert g[0]==0
    return [x,[(1,0),(0,1),(-1,0),(0,-1)].index((u,v))]
def scan(n):
    b,p,z,basis=frame(n)
    U,V=[edge(b,unit(b,i),unit(b,j))for i,j in [p[:2],p[2:]]]
    H=[unit(b,x)for x in z]
    ops=[times(b,h,V)for h in H]
    assert all(times(b,t,t)==I for t in ops)
    # Direct action on every signed generator.
    assert len({str(action(b,[w]))for w in ops})==len(z)
    assert len({tuple(x for x,e in action(b,[w]))for w in ops})==1
    for i,j in product(range(len(z)),repeat=2):
        a,d=ops[i],ops[j]
        assert run(b,[U,a])==run(b,[a,U])
        assert run(b,[a,d])==(neg if hit(b,z[i],z[j]) else lambda x:x)(run(b,[d,a]))
    if n==8:
        from packet import A,travel,D
        assert all(travel(6,x,A*8)==x for x in range(1024))
        for M in D,B[8]:
            for x in range(1<<len(M)):
                y=x
                for _ in range(8):y=lin(M,y)
                assert y==x
        for i,op in enumerate(ops):
            assert run(b,[op]+[V]*7)==H[i]
        print('A^8 checked on all three numerical spaces and all 16 single-shift insertions')
    cases=[]
    for name,M in [('One bank',[0]),('Single shift',[0,basis[0]]),('Basis',[0]+basis),('All shifts',z)]:
        seen={I};q=deque([I])
        while q:
            g=q.popleft()
            for w in [U]+[ops[z.index(a)] for a in M]:
                u=times(b,w,g)
                if u not in seen:seen.add(u);q.append(u)
        scalars=[g for g in seen if len(g[1])==1 and g[1][0][0]==0]
        k=len(scalars)
        assert len(seen)==4*len(span(M))*k and k==[1,1,2,4][len(cases)]
        cases.append(dict(name=name,menu=M,grade=4,signed=len(seen)//k,literal=len(seen),
                          joint=[7956,7956*len(span(M)),7956*len(span(M))*k] if n==8 else []))
    a,c=next((a,c)for a,c in combinations(basis,2) if hit(b,a,c))
    routes=[[a,c],[c,a],[a,c,a,c],[a,c,a^c,0],[0,0,0,0]]
    def r(w):return run(b,[ops[z.index(x)]for x in w])
    assert r(routes[0])==neg(r(routes[1])) and r(routes[2])==neg(I)
    assert times(b,r(routes[3]),r(routes[3]))==neg(I)
    assert r(routes[4])==I
    print('Shift',n,'directions',basis,'A shifts',routes[:4], 'literal sizes',[i['literal']for i in cases])
    return dict(parents=p,shifts=z,basis=basis,cases=cases,orders=routes,
        cross=table(b,z),cocycle=[[2*cap(b,u,v)for v in z]for u in z],powers=[cap(b,u,u)for u in z],
        paths=[[capsule(b,run(b,[unit(b,x)for x in w[:k]]))for k in range(len(w)+1)]for w in routes])

# Kept apart from the original native audit so that its original 133 controls replay unchanged.
def check(n,d):
    b,p,z,basis=frame(n)
    j=Job(n,'Shift'+str(n));X=j.val(7)
    P,Q,R,S=map(j.val,p)
    hits=[];wants=[];act=[];rev=[];ambient=[];codes=[]
    for i,u in enumerate(z):
        first=j.plus(R,j.val(u));second=j.plus(S,j.val(u))
        assert all(not hit(b,f,g^u)for f in p[:2]for g in p[2:])
        assert hit(b,p[2]^u,p[3]^u)
        actor=j.plus(first,second)
        for x,y in [(P,first),(P,second),(Q,first),(Q,second),(first,second)]:
            hits.append(j.delta(x,y));wants.append(0 if x!=first else p[2]^u)
        y=j.step(actor,X);act.append(y);rev.append(j.plus(X,j.step(actor,y)))
        ambient.append(first);codes.append(i)
    j.init(len(z))
    bits=j.read('grade',act,[7^p[2]^p[3]]*len(z))
    j.read('undo',rev,[0]*len(z))
    j.out.append('read shiftIndex = '+vec(codes))
    j.proofs.append('refute covers(gradeb0,shiftIndex)')
    j.out.append('case seed = '+vec(ambient))
    cols=[]
    for i,v in enumerate(basis):
        name='probe'+str(i);cols.append(name)
        j.out.append('read '+name+' = compare('+j.val(v)+',seed)')
        j.proofs.append('prove force(live,1,other('+name+','+vec([hit(b,v,x)for x in z])+'),0)')
    assert len({tuple(hit(b,v,x) for v in basis) for x in z})==len(z)
    for col in cols:j.proofs.append('refute derive('+vec(bits)+','+col+')')
    for k in range(len(basis)):
        tag='indexBit'+str(k)
        j.out.append('read '+tag+' = '+vec([(i>>k)&1 for i in codes]))
        j.proofs.append('prove derive('+vec(cols)+','+tag+')')
    for i in range(len(cols)):
        j.proofs.append('refute derive('+vec(cols[:i]+cols[i+1:])+','+cols[i]+')')
    # Same width per native table.
    for i in range(5):
        j.read('hit'+str(i),hits[i::5],wants[i::5])
    f=Path('shifts',j.name+'.obl')
    text='\n'.join(j.out+j.proofs)+'\n'
    f.write_text(text)
    def test(txt,e):
        trial=Path(d,'shift20.obl');trial.write_text(txt)
        r=subprocess.run([Path(d,'work/fund/rust/target/debug/obelisk-lang'),'run',trial],capture_output=True)
        assert r.stdout,r.stderr
        body=json.loads(r.stdout)['payload']['result']
        assert bool(r.returncode)==bool(e) and body['all_satisfied']==(not e)
        assert [i for i,row in enumerate(body['judgments']) if not row['satisfied']]==e
        return [row['verdict']for row in body['judgments']]
    v=test(text,[])
    for i,prop in enumerate(j.proofs):
        a,r=prop.split(' ',1)
        assert test(text.replace(prop,('refute'if a=='prove'else 'prove')+' '+r),[i])==v
    print(f, len(v),'judgments and single reversals,',text.count('turn('),'turn expressions')
if __name__=='__main__':
    write('shift',{n:scan(n)for n in B})
    for n in B:check(n,sys.argv[1])
