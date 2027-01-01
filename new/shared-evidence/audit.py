"""Independent minimax audit for partial evidence. A rival-free proposal needs no extra calls."""
from square import *
from math import ceil
def finite():
    # All two-bit query menus on three alternatives. Include unequal sunk costs.
    @cache
    def solve(Q,res):
        if res[0]<0 or max(res[1:])<0:return 0
        best=100
        for x in Q:
            L=tuple(max(-1,a-(i>0 and (x>>(i-1))&1)) for i,a in enumerate(res))
            R=tuple(max(-1,a-int(i==0 or not(x>>(i-1)&1))) for i,a in enumerate(res))
            if L==res or R==res:continue
            best=min(best,1+max(solve(Q,L),solve(Q,R)))
        return best
    @cache
    def cover(Q,res):
        if max(res)<0:return 0
        return min([100]+[1+cover(Q,v) for q in Q if
                          (v:=tuple(max(-1,a-(q>>i&1)) for i,a in enumerate(res)))!=res])
    cases=0
    for m in range(128):
        Q=tuple(i+1 for i in bits(m))
        for res in itertools.product(range(-1,3),repeat=4):
            K=cover(Q,res[1:])
            price=0 if res[0]<0 or not K else min(100,res[0]+K)
            assert solve(Q,res)==price
            cases+=1
    return cases
def panel(d):
    rows=list(range(1,16))*((d-1)//8)
    k=(d-1)%8+1
    short={1:[1,2,4,8],2:[1,2,4,8,15],3:code4(1)[0],4:list(range(8,16)),
           5:list(range(4,15)),6:list(range(4,16)),7:list(range(2,16)),8:list(range(1,16))}
    rows+=short[k]
    assert min(sum(dot(q,x) for q in rows) for x in range(1,16))==d
    assert len(rows)==sum((d+i-1)//i for i in [1,2,4,8])
    return rows
def verify(t,ask):
    miss=0
    for q in panel(t+1):
        while ask(q):
            miss+=1
            if miss>t:return False
    return True
def noisy():
    rows=[]
    for t in range(5):
        n=t+len(panel(t+1));trials=peak=0
        for a in range(16):
            for k in range(t+1):
                for I in itertools.combinations(range(n),k):
                    used=[]
                    def issue(q):
                        used.append(q)
                        return dot(a,q)^int(len(used)-1 in I)
                    assert verify(t,issue)==(a==0)
                    peak=max(peak,len(used));trials+=1
        assert peak==n
        rows.append([t,n,trials])
    for d in range(1,49):panel(d)
    return rows
def seeds():
    Z=[z for z in range(256) if all(not dot(B(x),z) for x in G)]
    z0=extend(Z);assert len(z0)==4
    # A complement sensor is explicitly mounted. Bit coordinates refer to z0.
    probes={pack(dot(B(v),k) for k in z0):v for v in Z}
    assert len(probes)==16
    edges=list(map(grade,S));axes5=[36,67,96,99,100]
    rows=[];stats=Counter()
    def closure(a):
        K=set(edges+[a])
        while True:
            v=len(K)
            K.update(x^y for x,y in itertools.combinations(sorted(K),2) if dot(B(x),y))
            if len(K)==v:return K
    for z in Z:
        for w in [0]+axes5+edges:
            if not z and w not in axes5:continue
            v=w^z
            kind='silent' if not w else 'shifted edge' if w in edges else 'shifted axis' if z else 'true axis'
            K=closure(v)
            hit=sum(dot(B(x),v) for x in edges)
            assert [len(K),len(K&set(axes5)),hit]=={'true axis':[15,5,4],'shifted axis':[15,0,4],'shifted edge':[20,0,6],'silent':[11,0,0]}[kind]
            sep=dot(3,z)
            assert cube(A,3,4,v)==0 and cube(U,3,4,v)==sep
            stats[kind,sep]+=1
            rows.append(dict(value=v,z=z,kind=kind,hits=hit,size=len(K),separates=sep))
    assert len(rows)==245
    # Constraining the pulse to the proposed seed is external. Native expressions price comparisons.
    names=['p'+str(i) for i in range(8)]+['seed']+['z'+str(i) for i in range(1,16)]
    commands=[];captures=[]
    with tempfile.TemporaryDirectory() as td:
        f=Path(td)/'Query.obl'
        for v in (36,45,10,9):
            L=A+[v]+[probes[i] for i in range(1,16)]
            body=['model Seed {',' port ['+','.join(names)+']',' compare = '+json.dumps([[dot(B(x),y) for y in L] for x in L]),'}']
            # Assemble four declared marks in the public coefficient chart for this numerical control.
            for i in edges:
                expr='p'+str(next(bits(i)))
                for k in list(bits(i))[1:]:expr='other('+expr+',p'+str(k)+')'
                body.append('e'+str(i)+' = '+expr)
            log=['compare(seed,e'+str(i)+')' for i in edges]+['compare(seed,z'+str(i)+')' for i in range(1,16)]
            expect=[dot(B(v),x) for x in edges+[probes[j] for j in range(1,16)]]
            body.extend(['read hits = ['+','.join(log)+']','prove force('+json.dumps([0]*25)+',0,other(hits,'+json.dumps(expect)+'),0)'])
            path=Path(f'native/Seed{v}.obl');path.write_text('\n'.join(body)+'\n')
            packet=json.loads(subprocess.check_output([os.environ['B'],'run',path]))['payload']['result']['values']['hits']
            assert packet==expect
            def ask(q):
                commands.append(q)
                # Fresh mounted incidence per visit, learner receives one bit.
                f.write_text('\n'.join(body[:4]+['read release = [compare(seed,z'+str(q)+')]'])+'\n')
                paid=json.loads(subprocess.check_output([os.environ['B'],'run',f]))['payload']
                assert paid['input']['source_sha256']==sha256(f.read_bytes()).hexdigest()
                x,=paid['result']['values']['release']
                assert x==packet[q+9]
                return x^(len(commands) in (1,3))
            commands=[]
            ok=verify(2,ask)
            assert ok==(v==36)
            shots=[transport.call(f,F,[3,4,v],'data')['packet'] for F in [A,U]]
            captures.append(dict(v=v,inside=ok,packet=packet,reads=commands,data=shots))
    assert captures[0]['packet'][:10]==captures[1]['packet'][:10]
    return dict(basis=z0,probes=probes,stats=sorted([k,a,b]for (k,a),b in stats.items()),controls=captures,all=rows)
if __name__=='__main__':
    N=finite();costs=noisy();D=seeds()
    print('exact proposal minimax checks',N,'linear verification T, depth, trials',costs)
    print('seed acquisition split',D['stats'])
    Path('data/seeds.json').write_text(json.dumps(dict(**D,prices=costs,minimax=N),separators=(',',':'))+'\n')
