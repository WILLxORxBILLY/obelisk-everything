"""Actual four-mark source, all chart restrictions, optimal local trees, signed lifts kept separate."""
from installation import *
from contacts import M,signed
from certificate import chart
from split import extend
import square_tree as st
import re
G=[3,35,4,68]
A=axes(8);U=[14,13,11,7]+A[4:]
B=lambda x:total(M[8][i] for i in bits(x))
H=list(map(B,G))
I=list(itertools.combinations(range(4),3))
S=[v for v in range(1,16) if v.bit_count()<=2]
grade=lambda i:total(G[j] for j in bits(i))
def inmenu():
    plan={}
    for q in itertools.combinations(S,3):
        a=pack(det(q,k) for k in I)
        if a:plan.setdefault(a,list(map(grade,q)))
    assert len(plan)==15
    return plan
def atlas():
    F=chart(8)[0]
    assert len(F)==4608 and len(extend(G+[255],H))==8
    shapes=[list(itertools.product(itertools.combinations(G,3-j),itertools.combinations(H,j))) for j in range(4)]
    code=[[pack(cube(f,*a,*b)^cube(A,*a,*b) for a,b in l) for l in shapes] for f in F]
    local=Counter(v[0] for v in code)
    rows=[]
    for mask in range(1,16):
        C={}
        for f,v in zip(F,code):C.setdefault(tuple(v[i] for i in bits(mask)),[]).append(f)
        m=max(C.values(),key=len)
        rows.append(dict(mask=mask,classes=len(C),peak=len(m),twins=m[:2]))
    assert len(local)==16 and [r['classes'] for r in rows]==[16,3272,3296,3272,4128,4576,4592,16,228,4128,4152,3296,4152,4592,4608]
    counts=[]
    for j in range(4):
        n=0
        for q in itertools.product(map(grade,S),repeat=3):
            z=list(map(B,q[:j]))+list(q[j:])
            n+=cube(A,*z)^cube(U,*z)
        counts.append(n)
    assert counts==[0,240,240,0]
    assert len(extend(G+[255,1,8,16]))==8
    assert all(cube(A,3,4,z)==cube(U,3,4,z) for z in [16,32,64,128])
    # Independent arithmetic of the new reversed pool separator.
    pools=[]
    for n in (6,8):
        for u in (0,1):
            R=transport.m.frame(n,u)
            d=lambda y:total(M[n][k] for k in bits(y))
            l=lambda y:total(v for v in R if dot(v,d(y)))
            K=total(v for v in R if dot(v,d(7)) and dot(v,d(39)))
            assert [l(7),l(39),K]==([59,58,[58,48][u]] if n==6 else [118,228,[100,109][u]])
            assert dot(d(l(39)),K)==u
            pools.append([n,u,l(7),l(39),K])
    assert all(dot(B(a),b)==int(a!=b) for a in G for b in G)
    assert set(map(grade,S))=={3,4,7,32,35,39,64,68,71,103}
    return dict(counts=counts,modes=rows,local=[local[i] for i in range(16)],pools=pools,
        lifts=[signed(v,lambda x,y:dot(B(x),y),8,t) for v,t in [(G,15),([3,35,36,100],0),([3,35,39,103],12)]])
def trees(plan):
    out=[]
    for t in range(3):
        q=4+3*t
        s=tuple(65535 if i==2-t else 0 for i in range(3))
        assert st.count(s,q-1)>2**(q-1)
        tree=[]
        def visit(state,d):
            i=st.find(state,d);assert i
            j=len(tree);tree.append(None)
            if i<0:
                v=sum(state)
                tree[j]=[0,v.bit_length()-1]
                return j
            tree[j]=[i,visit(st.step(state,st.col[i]),d-1),visit(st.step(state,~st.col[i]),d-1)]
            return j
        visit(s,q)
        for a in range(16):
            for k in range(t+1):
                for err in itertools.combinations(range(q),k):
                    j=0
                    for p in range(q):
                        i=tree[j][0]
                        if not i:break
                        j=tree[j][1+(dot(i,a)^(p in err))]
                    assert tree[j]==[0,a]
        out.append(tree)
    return out
def play(tree,plan,issue):
    j=0
    while tree[j][0]:
        q=plan[tree[j][0]]
        bit=issue(q)^cube(A,*q)
        j=tree[j][1+bit]
    return tree[j][1]
def run():
    D=atlas();plan=inmenu();T=trees(plan)
    print('selected square classes', [v['classes'] for v in D['modes']],'E/U contrasts',D['counts'])
    print('optimal square depths 4 7 10, nodes',list(map(len,T)))
    m=transport.m
    _,b,l=transport.compile_job(8,'data')
    assert l['turns']==105
    gen=['g3 = reader','g35 = produce(g3,p5)','g4 = produce(g3,ask)','step = turn(p6,arg)','g68 = produce(g35,step)']
    for i,j in itertools.combinations(G,2):gen.append(f'g{i^j} = produce(g{i},g{j})')
    # Same motor and undo. Change only the comparator tap on the last leg.
    shots=[]
    with tempfile.TemporaryDirectory() as td:
        w=Path(td)/'Square.obl'
        def job(F,q,mix,j):
            body=b.decode()
            if mix:
                assert 's329 = compare([s328],[s296])' in body
                body=body.replace('s329 = compare([s328],[s296])','s329 = compare([reader],[s296])')
            names=dict(zip(['ask','arg','reader'],['g'+str(v) for v in q]))
            body=re.sub(r'\b(ask|arg|reader)\b',lambda t:names[t[1]],body)
            raw=m.header(8,F,[7,39,3])+('\n'.join(gen)+'\n'+body).encode()
            w.write_bytes(raw)
            out=json.loads(subprocess.check_output([os.environ['B'],'run',w]))['payload']
            assert out['input']['source_sha256']==m.sha(raw)
            vals=out['result']['values']
            assert vals['g3']['name']=='reader'
            for v in map(grade,S[1:]):assert transport.decode(vals,'g'+str(v),8)==v
            for x,y in [('s314',q[0]),('s300',q[1]),('s333',q[2])]:
                assert transport.decode(vals,x,8)==y
            seq=vals['packet']
            assert seq==[1,cube(F,q[0],q[1],B(q[2]) if mix else q[2])]
            if j in (0,99):
                # Same public claim for two observed classes. Separate specimens for hostile inversion.
                name='Square'+('Raw' if mix else 'Same' if j==99 else 'Lift')+('E' if F==A else 'U')
                extra=f'prove force([0,0],0,other(packet,{seq}),0)\n'
                Path('native',name+'.obl').write_bytes(raw+extra.encode())
            shots.append(dict(u=int(F==U),q=q,raw=mix,idx=j,answer=seq[1],seen=seq[1]^(j in (0,2)),sha=m.sha(raw)))
            return shots[-1]['seen']
        for F in (A,U):
            transport.call(w,F,[0]*3,'setup')
            i=iter(range(10))
            assert play(T[2],plan,lambda q:job(F,q,False,next(i)))==0
            # Opposite scalar outputs with the same two generated inputs and same reader grade.
            assert sum(job(F,[3,4,4],True,j) for j in range(5))>=3 if F==U else sum(job(F,[3,4,4],True,j) for j in range(5))<3
            job(F,[3,4,4],False,99)
    print('selected native data launches plus two setup',len(shots),'fixed reader changes only the observed tap')
    D.update(plan=plan,trees=T,shots=shots)
    Path('data/square.json').write_text(json.dumps(D,separators=(',',':'))+'\n')
if __name__=='__main__':run()
