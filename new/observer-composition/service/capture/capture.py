"""Native controller-independent receipt experiment. High nibble y, low nibble x."""
from rank import P,decode,mul,par,reads
import os,subprocess,sys,json,hashlib,tempfile
from pathlib import Path
from collections import Counter
basis=[1<<j for j in range(8)]
sites=range(1,64)
def B(u,v):return par((u>>4&v)^(v>>4&u))
def Q(u):return par(u>>4&u)
def T(a,u):return u^(a*B(a,u))
def proof(i,u):return (u>>4)+(mul(i,u>>4)<<4)
def sha(x):return hashlib.sha256(x).hexdigest()
def seal(N,V):
    assert len(N)==len(V) and len(set(N))==len(N)
    M=[[B(i,j) for i in V] for j in V]
    return ['model Sparse {',' port ['+','.join(N)+']',' compare = '+json.dumps(M,separators=(',',':')),'}']
def graph():
    lines=[];counts=Counter()
    def setval(expr,kind,read=False,tag=None):
        counts[kind]+=1
        name=tag or 'g'+str(len(lines))
        lines.append(('read ' if read else '')+name+' = '+expr)
        return name
    def plus(u,v,kind,read=False):return setval(f'other({u},{v})',kind,read)
    def fold(xs,kind,read=False):
        u,*tail=xs
        for v in tail:u=plus(u,v,kind,read)
        return u
    def turn(a,t,kind):return setval(f'turn({a},{t})',kind)
    def and_(u,v):return setval(f'change({u},{v})','consumerAnd',True)
    def bit(u):return setval(f'[{u}]','consumerConst',True)
    def read(a,x,kind,tag=None):
        key='r'+str(len(lines))
        lines.append(f'case {key} = [{x}]')
        return setval(f'compare({a},{key})',kind,True,tag)
    before={i:'t'+str(i) for i in sites}
    # The second opportunity may strike the same site again. Another live slot has
    # the very same initial value as 26. Neither gets a distinct receipt field.
    repeat={}
    for i in sites:
        u=turn('a'+str(i),before[i],'contact')
        repeat[i]=turn('b'+str(i),u,'repeat')
    clone=turn('shadowAct','shadow','shadow')
    diff={i:plus(before[i],repeat[i],'difference') for i in sites}
    back={}
    for i in sites:
        v=turn('b'+str(i),repeat[i],'restore')
        back[i]=turn('a'+str(i),v,'restore')
    shadowBack=turn('shadowAct',clone,'restore')
    # Transposed Gray walk. The edge labeled j contributes to bit cut j iff
    # the edge occurs an odd number of times up to that site's vertex.
    cuts={1<<j:[] for j in range(6)}
    s=None
    for k in range(63,0,-1):
        i=k^(k>>1)
        s=diff[i] if s is None else plus(s,diff[i],'graySuffix')
        cuts[k&-k].append(s)
    bank={a:fold(xs,'grayCuts') for a,xs in cuts.items()}
    axes={j:'e'+str(j) for j in basis}
    # Linear combinations of masks correspond to parity combinations of cuts.
    for x,y in [(2,4),(2,8),(4,10),(4,16),(1,20),(6,21),(2,20),
                (8,16),(2,24),(20,32),(8,52),(1,32),(4,33),(26,33)]:
        bank[x^y]=plus(bank[x],bank[y],'extraCuts')
    for x,y in [(1,2),(3,4),(2,8),(1,10),(7,10),(3,13),(1,14)]:
        axes[x^y]=plus(axes[x],axes[y],'probeSetup')
    Y=[read(axes[b],s,'captureReads') for b in basis[:4]]
    R=[read(axes[b],bank[a],'captureReads') for a,b in P]
    from itertools import combinations
    sets=[{j for j in range(len(R)) if mask>>j&1} for mask in decode]
    while True:
        common=Counter(p for S in sets for p in combinations(sorted(S),2))
        if not common or max(common.values())<2:break
        x,y=max(sorted(common),key=common.get)
        for S in sets:
            if x in S and y in S:
                S.remove(x);S.remove(y);S.add(len(R))
        R.append(plus(R[x],R[y],'recombine',True))
    W=[fold([R[j] for j in sorted(S)],'recombine',True) for S in sets]
    # In-place semantic handoff is the ordered bank Y+W. No later variable from
    # the capture implementation is read by the consumer.
    one=bit(1)
    def op(u,v):return plus(u,v,'consumerXor',True)
    def invert(x):return op(one,x)
    zero=invert(Y[0])
    for u in Y[1:]:zero=and_(zero,invert(u))
    valid=invert(zero)
    for j,w in enumerate(W):
        mismatch=w
        for k,v in enumerate(Y):
            if mul(26,1<<k)>>j&1:mismatch=op(mismatch,v)
        valid=and_(valid,invert(mismatch))
    counts=dict(sorted(counts.items()))
    core='\n'.join(lines)+'\n'
    # These reads test outputs. They are never available for routing or binding.
    lines=[]
    for b in basis:
        lines += [f'case origin{b} = ['+','.join(list(before.values())+['shadow'])+']',
                  f'case undo{b} = ['+','.join(list(back.values())+[shadowBack])+']',
                  f'read pre{b} = compare(e{b},origin{b})',f'read post{b} = compare(e{b},undo{b})']
    lines+=['case returned = [t26]','read privateTap = compare(e2,returned)',
            'case twin = [shadow]','read twinTap = compare(e2,twin)']
    return core,Y+W,valid,counts,lines
def emit(kind,control=False):
    u=[0]+[i for i in sites];u[26]=1
    if kind=='private':u[26]=33
    A=[0]*64;A[26]=17;D=[0]*64;C=0
    if kind in ['idle','shadow']:A[26]=0
    if kind=='shadow':C=17
    if kind=='repeat':D[26]=17
    if kind=='otherActor':A[26]=19
    if kind=='silent':A[26]=34
    if kind=='wrong':A[26]=0;A[27]=17;u[27]=1
    if kind=='illegal':A[26]=16
    if kind=='two':A[26]=0;u[1]=1;u[54]=2;A[1]=17;A[54]=34
    dynamic=['t1','t26','t27','t54','a1','a26','a27','a54','b26','shadow','shadowAct']
    N=['e'+str(x) for x in basis]+['d'+k for k in dynamic]
    V=basis+[u[1],u[26],u[27],u[54],A[1],A[26],A[27],A[54],D[26],u[26],C]
    setup=['nop = other(e1,e1)']+[k+' = d'+k for k in dynamic]
    for i in sites:
        for k in 'tab':
            key=k+str(i)
            if key not in dynamic:
                expr='nop' if k!='t' else 'e'+str(i&-i)
                if k=='t':
                    for j in basis:
                        if i&j and j!=(i&-i):expr=f'other({expr},e{j})'
                setup.append(key+' = '+expr)
    core,R,valid,counts,lines=graph()
    counts['setupSums']=sum(l.count('other(') for l in setup)
    src='\n'.join(seal(N,V)+setup)+'\n'+core+'\n'.join(lines)+'\n'
    trace=[];z=0;actual=0
    if kind=='forged':
        return emit_forged()
    for i in sites:
        v=u[i]
        for a in [A[i],D[i]]:
            if not a:continue
            w=T(a,v);trace.append([i,a,v,w,Q(a)]);v=w
            actual+=w!=trace[-1][2]
        z^=proof(i,v^u[i])
    if C:trace.append(['shadow',C,u[26],T(C,u[26]),Q(C)])
    ok=bool(z&15) and z>>4==mul(26,z&15)
    if control:
        src+='read clear = [0]\nread high = [1]\n'
        for j,x in enumerate(R+[valid]):
            src+=f'prove force(clear,0,{x},{int(bool(z>>j&1)) if j<10 else int(ok)})\n'
        for b in basis:
            src+=f'read empty{b} = other(pre{b},pre{b})\nprove force(empty{b},0,other(pre{b},post{b}),0)\n'
    return src.encode(),R,valid,dict(kind=kind,z=z,ok=int(ok),p=B(2,u[26]),trace=trace,
        effectiveInWindow=actual,core=sha(core.encode()),headerNames=len(N),rows=counts)
def emit_forged():
    src,R,valid,row=emit('shadow')
    old='g'+str(2*26-1)
    assert src.count(f'other(t26,{old})'.encode())==1
    src=src.replace(f'other(t26,{old})'.encode(),b'other(t26,g126)')
    row.update(kind='forged',z=proof(26,17),ok=1,core=sha(b'g0 = '+src.split(b'g0 = ')[1].split(b'case origin1')[0]))
    return src,R,valid,row
def run(kind,td):
    src,R,valid,row=emit(kind)
    f=Path(td)/'Capture.obl';f.write_bytes(src)
    p=subprocess.run([os.environ['B'],'run',str(f)],capture_output=True)
    assert p.returncode==0,(p.stderr[:800],p.stdout[:400])
    res=json.loads(p.stdout)['payload']
    assert res['input']['source_sha256']==sha(src)
    v=res['result']['values']
    z=sum(v[x][0]<<j for j,x in enumerate(R))
    assert z==row['z'] and v[valid]==[row['ok']] and v['privateTap']==[row['p']]
    assert all(v[f'pre{b}']==v[f'post{b}'] for b in basis)
    row['source']=sha(src)
    print(kind,z,row['ok'],row['p'])
    return row
if __name__=='__main__':
    if len(sys.argv)>1:Path(sys.argv[2]).write_bytes(emit(sys.argv[1])[0])
    else:
        with tempfile.TemporaryDirectory() as td:
            cases='hit idle otherActor private silent wrong illegal repeat shadow two forged'.split()
            ledger=[run(k,td) for k in cases]
            assert len({v['core'] for v in ledger[:-1]})==1 and ledger[0]['core']!=ledger[-1]['core']
            f=Path(td)/'Control.obl';f.write_bytes(emit('hit',True)[0])
            subprocess.run([sys.executable,'-B',str(Path(__file__).resolve().parents[2]/'boundary/native.py'),f.name],cwd=td,check=True)
            d=dict(rows=ledger[0]['rows'],headerNames=ledger[0]['headerNames'],trials=ledger)
            for v in ledger:del v['rows'],v['headerNames']
            Path('ledger.json').write_text(json.dumps(d,indent=2)+'\n')
