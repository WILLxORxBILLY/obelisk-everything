"""Test an equivariant policy on the exact 128 archived presentations."""
import sys,time,random,json,hashlib,statistics,itertools,os,collections,tempfile
from pathlib import Path
home=Path(__file__).resolve().parent
sys.path.insert(0,str(home.parent/'discovery-cost'))
import recover as R
import discover as native
from quadratic import expr
from discover import Core,OUT,pack,dump
if not __debug__:raise RuntimeError('enable assertions')
def digest(x):return hashlib.sha256(json.dumps(x,sort_keys=True,separators=(',',':')).encode()).hexdigest()
def present(bank,seed):
    H,K,V,T,_=bank
    rng=random.Random(seed)
    rows=list(range(len(K)));rng.shuffle(rows)
    order=list(range(1,len(V)));rng.shuffle(order)
    def perm(x):return pack(x>>i&1 for i in rows)
    flips=[rng.getrandbits(1) for i in order]
    A=[V[0]]+[perm(V[i])^(V[0]*f) for i,f in zip(order,flips)]
    cols=list(range(len(T)));rng.shuffle(cols)
    return A,[perm(T[i]) for i in cols],(rows,order,flips,cols)
def normalize(V,T,c,H):
    # Only the presented truth columns enter. No original row or variable labels.
    allrows=V[0];n=allrows.bit_count()
    assert n%2
    flips=[int(v.bit_count()*2>n) for v in V[1:]]
    X=[v^(allrows*f) for v,f in zip(V[1:],flips)]
    mass=list(map(int.bit_count,X))
    blocks=sorted(set(mass))
    group=[[i for i,w in enumerate(mass) if w==b] for b in blocks]
    assert all(1<=len(g)<=2 for g in group)
    ties=[g for g in group if len(g)>1]
    probes=[];levels=[];trace=[]
    for weight in sorted(set(y.bit_count() for y in T)):
        col=[sum((x&y).bit_count() for y in T if y.bit_count()==weight) for x in X]
        levels.append(weight);probes.append(col)
        r=c('split'+str(weight),records=mass,targets=list(range(len(X))),probes=probes)
        ok=r['repair']['sufficient']
        trace.append([weight,ok])
        if ok:break
    assert ok and r['repair']['minimum']==1 and len(ties)==3
    chosen=r['repair']['probes'][0]
    z=probes[chosen]
    # Discovery alternatives are all frames still indistinguishable by minority weight.
    frames=list(itertools.product(*[list(itertools.permutations(g)) for g in group]))
    reads=[[int(z[g[0]]<z[g[1]]) for g in f if len(g)==2] for f in frames]
    assert len(set(map(tuple,reads)))==8
    source=H+''.join(f'read {s} = {list(col)}\n' for s,col in zip('uvw',zip(*reads)))+'''read ok = change(change(u,v),w)
read nil = other(u,u)
candidate = force(nil,0,ok)
law = derive([u,v,w],ok)
refute covers(nil,ok)
refute covers([u,v],ok)
refute covers([u,w],ok)
refute covers([v,w],ok)
prove covers([u,v,w],ok)
prove derive([u,v,w],ok)
'''
    result=native.native('FrameChoice',source)
    v=result['values'];law=v['law']['expr']
    answers=[expr(law,row) for row in reads]
    assert answers==v['ok'] and sum(answers)==1
    rep=c('frame',records=[0]*8,targets=answers,probes=list(map(list,zip(*reads))))['repair']
    assert rep['sufficient'] and rep['minimum']==3
    ix=v['candidate']['least_true']
    assert answers[ix] and v['candidate']['status']=='free'
    axis=sum((list(g) for g in frames[ix]),[])
    codes=[pack(X[j]>>i&1 for j in axis) for i in range(n)]
    assert len(set(codes))==n
    rows=sorted(range(n),key=codes.__getitem__)
    def norm(x):return pack(x>>i&1 for i in rows)
    A=[allrows]+[norm(X[j]) for j in axis]
    Y=list(map(norm,T));assert len(set(Y))==len(T)
    outputs=sorted(range(len(T)),key=Y.__getitem__)
    info=dict(axes=axis,flips=flips,outputs=outputs,rows=rows)
    dbg=dict(levels=trace,chosen=levels[chosen],minimum=rep['minimum'],index=ix,
             signature=[[mass[j],z[j]] for j in axis],law=law)
    return (H,sorted(codes),A,sorted(Y),{}),info,dbg
def transport(result,d,order,flips,cols):
    # Pull affine masks back to the original variables, including constant corrections.
    def convert(m):
        y=(m&1)|(m&~2047)
        for i,j in enumerate(d['axes']):
            if m>>(i+1)&1:
                y^=(1<<order[j])^flips[j]^d['flips'][j]
        return y
    def tree(x):return {a:tree(z) if a=='child' else convert(z) for a,z in x.items()}
    return [(cols[d['outputs'][i]],tree(x)) for rd in result['rounds'] for i,x in rd['solutions']]
def test(seed,bank,c,reference,canonical):
    H,K,V,T,_=bank;A,Y,oracle=present(bank,seed)
    # Charge the same native synthesis kernel to both legs. Alternate their order.
    def raw():
        saved=native.OUT;native.OUT=scratch
        start=time.perf_counter_ns()
        z=R.find((H,list(range(len(K))),A,Y,{}),c)
        end=time.perf_counter_ns();native.OUT=saved
        return z,end-start
    if seed%2==0:b,raw_ns=raw()
    start=time.perf_counter_ns()
    Q,d,proof=normalize(A,Y,c,H)
    mid=time.perf_counter_ns()
    f=R.find(Q,c)
    synth=time.perf_counter_ns()
    R.verify(Q,f)
    end=time.perf_counter_ns()
    receipt=digest([json.loads((native.OUT/(q+'.receipt.json')).read_text()) for q in ['FrameChoice','Recovered']+['Hit'+str(j) for j in range(len(f['events']))]])
    if seed%2:b,raw_ns=raw()
    rows,order,flips,cols=oracle
    # The inverse test is outside the policy and knows the original map.
    moves=transport(f,d,order,flips,cols)
    W=V[:]
    for i,obj in moves:
        assert R.evaluate(W,obj)==T[i]
        W.append(T[i])
    assert [x for x,_ in moves]==[1,0] and f['paid']==4
    assert reference[seed]==[seed,b['paid'],len(b['events'])]
    key=digest([Q[1:4],f,moves])
    canonical.setdefault(key,dict(result=f,moves=moves,signature=proof['signature'],rule=proof['law']))
    return dict(seed=seed,nativeTrace=receipt,raw=b['paid'],rawChecks=len(b['events']),paid=f['paid'],checks=len(f['events']),
                witness=proof['index'],weight=proof['chosen'],digest=key,frame=digest([A,Y]),
                originalColumns=[order[j] for j in d['axes']]),[raw_ns,mid-start,synth-mid,end-synth]
def main():
    global scratch
    td=tempfile.TemporaryDirectory();scratch=Path(td.name)
    c=Core();bank=R.inputs(c)
    reference=json.loads((home.parent/'discovery-cost/evidence/stress.json').read_text())
    tests=[];times=[];can={}
    for seed in range(128):
        row,t=test(seed,bank,c,reference,can)
        tests.append(row);times.append(t)
        row['swiftEnd']=len(c.log)
        if seed==0:
            # Keep the first canonical native trace separately. Scratch files for other
            # seeds are overwritten, with invocation hashes retained.
            native.OUT=scratch
        if seed%32==31:print('tested',seed+1,flush=True)
    native.OUT=OUT
    c.close();td.cleanup()
    assert len(can)==1 and len(set(row['frame'] for row in tests))==128
    obj=next(iter(can.values()))
    dump('canonical.json',obj)
    dump('trials.json',tests)
    print(collections.Counter(r['raw'] for r in tests),obj['moves'],obj['signature'])
    costs={'columns':['raw','normalize','synthesis','verify'],'ns':times,
          'medians':[statistics.median(v) for v in zip(*times)],'medianCombined':statistics.median(sum(v[1:]) for v in times)}
    dump('timing.json',costs);print(costs['medians'],costs['medianCombined'])
if __name__=='__main__':main()
