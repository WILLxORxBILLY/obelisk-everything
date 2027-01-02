"""Replay with Python 3.11+, historical Git objects and the two ../.. /native binaries."""
from pathlib import Path
import subprocess as sp
import json, sys, os, hashlib, tempfile, itertools
from collections import Counter

assert __debug__
HOME=Path(__file__).resolve().parent
BIN=Path(sys.argv[1]).resolve()
PIN='b0761fbac05249d664614a5c432d8fd80f851dd0'
TREE='new/correspondences/18/'
h=lambda b:hashlib.sha256(b).hexdigest()
def pack(v):
    return sum(b<<i for i,b in enumerate(v))
def colnames(cols):
    return '['+','.join(cols)+']'
def string(x):
    return json.dumps(x,separators=(',',':'),sort_keys=True)
def seq(tag,n):
    return [tag+str(i+1) for i in range(n)]
def ids(rows):
    rep={}
    return [rep.setdefault(tuple(x),len(rep)) for x in rows]
def matrix(v,keys):
    return list(zip(*(v[k] for k in keys)))
def labels(v,keys):
    return ids(matrix(v,keys))
def git_blob(name):
    return sp.check_output(['git','-C',str(HOME),'show',PIN+':'+TREE+name])
def import_core(folder):
    print('Historical compiler',PIN)
    for name in ('core.py','orbit.py','words.json','gate.json'):
        obj=git_blob(name)
        print(name,h(obj))
        (folder/name).write_bytes(obj)
    # Run a copy of the reviewed Python in a clean working directory.
    print(sp.check_output([sys.executable,'-I','core.py'],cwd=folder,text=True).strip())
    sys.path.insert(0,str(folder))
    import core
    os.chdir(HOME)
    return core

# Actual hit table from the source compiler's masks, independent of the native expressions.
def simulation(n,g,commands,x):
    state=[C.encode(n,x),2]
    trace=[]
    for i,k in commands:
        a=state[1-i] if k<0 else 1<<k
        trace.append(C.B(g,a,state[i]))
        state[i]=C.turn(g,a,state[i])
    return tuple(trace),tuple(state)
def touched(n,commands):
    r=(len(commands)-34)//2
    assert commands[r:r+34]==C.cc() and commands[:r]==list(reversed(commands[r+34:]))
    perm=list(range(n+2))
    supp=set()
    for k in range(0,r,8):
        j=commands[k][1]//2
        assert commands[k:k+8]==C.swap(j)
        supp.update(perm[j:j+2])
        perm[j:j+2]=perm[j:j+2][::-1]
    return sorted(supp)
def census():
    for n in (3,4,5,6):
        histogram=Counter()
        cases=[]
        X=range(1<<n)
        g=C.comb(n+2)
        for a in range(-1,n):
            for t in range(n):
                if a==t:continue
                commands=C.gate(n,[] if a<0 else [a],t)
                traces=[simulation(n,g,commands,x)[0] for x in X]
                assert len(set(traces))==len(X)
                cases.append((ids(traces),[x^((1 if a<0 else x>>a&1)<<t) for x in X],None,set()))
        forms=[1<<k for k in range(n)]+[(1<<n)-1,0]
        for a,b,t in itertools.permutations(range(n),3):
            commands=C.gate(n,[a,b],t)
            support=touched(n,commands)
            V0={forms[i] for i in support}|{forms[a]}
            V1=V0|{forms[b],forms[t],forms[n]}
            d0,d1=[C.span(V)[0] for V in (V0,V1)]
            raw=[]; prediction=[]; safe=[]
            for x in range(1<<n):
                u=x>>a&1
                y=x^(u*(x>>b&1)<<t)
                trace,state=simulation(n,g,commands,x)
                assert state==(C.encode(n,y),2)
                raw.append(trace)
                prediction.append((u,*(C.par(f&x) for f in sorted(V1 if u else V0))))
            assert ids(raw)==ids(prediction)
            for x in range(1<<n):
                y=x^(((x>>a)&(x>>b)&1)<<t)
                safe.append(min(raw[x],raw[y]))
            L=(1<<(d0-1))+(1<<(d1-1))
            assert len(set(raw))==L and len(set(safe))==L-(1<<(d1-3))
            assert d1==n
            if n>=5:
                d=n-2 if (a,b,t)==(0,2,3) else n-1 if (a,b)==(0,2) and t>=4 or (a,b,t)==(1,2,3) else n
                assert d==d0
            cases.append((ids(raw),[x^(((x>>a)&(x>>b)&1)<<t) for x in X],a,V0))
            histogram[d0,d1,L,len(set(safe))]+=1
        # Compare the predicted whole-transcript partition to direct concatenation.
        for (left,A,a,U),(right,B,b,V) in itertools.product(cases, repeat=2):
            obs=ids([(left[x],right[A[x]]) for x in X])
            if a is None or b is None:
                assert len(set(obs))==len(X)
            else:
                k=n-C.span(sorted(U|V))[0]
                r=len({a,b})
                expected=len(X)-(1<<(n-r))+(1<<(n-r-k))
                assert len(set(obs))==expected
                if expected<len(X):
                    prediction=ids([(0,x) if (x>>a|x>>b)&1 else (1,*(C.par(x&f) for f in sorted(U|V))) for x in X])
                    assert obs==prediction
                    nums=Counter(obs)
                    assert all(A[x]==x and B[x]==x for x in X if nums[obs[x]]>1)
        print('n',n,'macro pairs',len(cases)**2,'input paths',len(cases)**2*len(X))
        print('Ordered CCX census n',n,'(d0,d1,labels,safe),number',sorted(histogram.items()))

# Native profile terms. Each call reads current actors and computes B directly.
ports=[f'{c}{i}' for i in range(6) for c in 'LS']
def term(x):
    out='other(L0,L0)'
    for i in C.bits(x):
        out=f'other({ports[i]},{out})'
    return out
def read(name,xs):
    return 'read '+name+' = '+colnames(list(map(str,xs)))
def issue(n,entries,commands,tag,inverse):
    source=['# '+tag+' issued word, '+str(len(commands))+' turns']
    stages=[(tag,commands)]
    if inverse: stages.append(('i',commands[::-1]))
    cols={}
    def put(name,expr):cols.setdefault(name,[]).append(expr)
    for j,x in enumerate(entries):
        state=[tag+'p'+str(j),'S0']
        source.append(state[0]+' = '+term(C.encode(n,x)))
        for i in range(n):put(tag+'x'+str(i),f'compare(S{i},{state[0]})')
        for label,cmds in stages:
            for k,(r,actor) in enumerate(cmds,1):
                a=state[1-r] if actor<0 else ports[actor]
                b=state[r]
                put(label+str(k),f'compare({a},{b})')
                state[r]=f'{label}r{j}t{k}'
                source.append(f'{state[r]} = turn({a},{b})')
            # Read all coordinates via basis comparisons of the two residents.
            for i in range(n):put(label+'z'+str(i),f'compare(S{i},{state[0]})')
            for i in range(6):put(label+'leaf'+str(i),f'compare(L{i},{state[0]})')
            for i in range(n,6):put(label+'spine'+str(i),f'compare(S{i},{state[0]})')
            for p in ports:put(label+'work'+p,f'compare({p},other({state[1]},S0))')
    source.extend(read(k,v) for k,v in cols.items())
    for label,_ in stages:
        for p in ports:source.append(f'prove force(one,1,{label}work{p},0)')
        for i in range(6):source.append(f'prove force(one,1,{label}leaf{i},0)')
        parity=label+'z0'
        for i in range(1,n):parity='other('+parity+','+label+'z'+str(i)+')'
        source.append(f'prove force(one,1,other({label}spine{n},{parity}),0)')
        source.append(f'prove force(one,1,{label}spine{n+1},1)')
        for i in range(n+2,6):source.append(f'prove force(one,1,{label}spine{i},0)')
    return source

def native(name,src,code=0):
    data=('\n'.join(src)+'\n').encode()
    file=tmp/(name+'.obl')
    file.write_bytes(data)
    proc=sp.run([BIN/'obelisk-lang','run',file],capture_output=True)
    if proc.returncode!=code:raise RuntimeError((proc.returncode,proc.stdout[-500:],proc.stderr[-500:]))
    result=json.loads(proc.stdout)
    assert result['payload']['input']['source_sha256']==h(data)
    out=result['payload']['result']
    failed=[j['index'] for j in out['judgments'] if not j['satisfied']]
    print(name,'rc',code,'judgments',len(out['judgments']),'failures',failed,'source',h(data),'receipt',result['sha256'])
    assert bool(failed)==bool(code)
    return out

def swift(op,**items):
    request=string(dict(op=op,input=items))+'\n'
    out=json.loads(sp.check_output([BIN/'finite'],input=request,text=True))
    frames.append([json.loads(request),out])
    return out
def run(program,ids):
    return swift('apply',program=program,ids=ids)['outputs']

def selected():
    base=['# Routed historical CCX(2,0;3) and its actual reverse. Inputs in little-endian order.',
          'model Routed {','  port '+colnames(ports),'  case 16',
          '  compare('+colnames([f'[L{i},S{i}]' for i in range(6)]+
                             [f'[S{i},S{i+1}]' for i in range(5)])+')','}',read('one',[1]*16)]
    base+=issue(4,range(16),gate,'h',True)
    for j in range(4):
        val='hx'+str(j)
        if j==3:val='other(hx3,change(hx2,hx0))'
        base+= [f'prove force(one,1,other(hz{j},{val}),0)',
                f'prove force(one,1,other(iz{j},hx{j}),0)']
    full=seq('h',82)
    # Native force, covers and inverse, before any choice of panel.
    base+=['prove force(one,1,other(h'+str(j)+',i'+str(83-j)+'),0)' for j in range(1,83)]
    base+=['refute covers(one,'+colnames(full)+')','refute perp('+colnames(full)+')']
    first=native('Discovery',base)
    v=first['values']
    rows=matrix(v,full)
    for i,row in enumerate(rows):
        assert row==simulation(4,C.comb(6),gate,i)[0]
    raw=ids(rows)
    successor=list(map(pack,matrix(v,['hz'+str(j) for j in range(4)])))
    assert all(successor[x]==x^((x&5==5)<<3) for x in range(16))
    projected={}
    for key in full:projected.setdefault(tuple(v[key]),key)
    probes=list(projected.values())
    assert len(probes)<=12
    repair=swift('finite',records=[0]*16,targets=raw,probes=[v[k] for k in probes])['repair']
    keep=[probes[k] for k in repair['probes']]
    assert run(repair['decoder'],repair['record_ids'])==raw
    assert repair['minimum']==4
    prefix=next(j for j in range(1,83) if labels(v,full[:j])==raw)
    print('First collision',first['judgments'][-2]['evidence']['collision'],'raw sizes',sorted(Counter(raw).values()))
    print('Distinct columns',probes,'Core minimum',keep,'optimal subsets',repair['optimal_count'],'first sufficient prefix',prefix)
    tests=['prove covers('+colnames(keep)+','+colnames(full)+')']
    tests+=['refute covers('+colnames([k for k in keep if k!=i])+','+colnames(full)+')' for i in keep]
    tests+=[m+' covers('+colnames(full[:j])+','+colnames(full)+')' for m,j in [('refute',prefix-1),('prove',prefix)]]
    # Obtain the product and recorded target by XOR-search on native hit columns.
    w=[u*v for u,v in zip(v['hx2'],v['hx0'])]
    T=[u*t for u,t in zip(v['hx2'],v['hx3'])]
    def xor_find(goal):
        for size in range(1,len(probes)+1):
            for keys in itertools.combinations(probes,size):
                if [sum(row)%2 for row in matrix(v,keys)]==goal:
                    expr=keys[0]
                    for k in keys[1:]:expr=f'other({expr},{k})'
                    return expr
        raise ValueError('no affine observation found')
    tests+=['read w = '+xor_find(w),'read tag = '+xor_find(T),'read negout = other(one,hz3)',
            'prove force(one,1,other(w,change(hx2,hx0)),0)',
            'prove force(one,1,other(tag,change(hx2,hx3)),0)',
            'prove covers([hx2,hx0,hx1,tag],'+colnames(full)+')',
            'prove covers('+colnames(full)+',[hx2,hx0,hx1,tag,w])',
            'read safeT = other(tag,change(w,negout))',
            'prove force(one,1,other(safeT,change(tag,other(one,hx0))),0)',
            'refute covers([hx2,hx0,hx1],safeT)',
            'refute covers([hx2,hx0,hx1,safeT],tag)',
            'prove force(w,1,safeT,0)']
    mid=native('Selection',base+tests)
    v=mid['values']
    print('Chosen product and stored tag',xor_find(w),xor_find(T))
    print('Puncture collisions and last prefix failure',[j['evidence']['collision'] for j in mid['judgments'][len(first['judgments'])+1:len(first['judgments'])+6]])
    print('Failure without product, necessary merger',*[j['evidence']['collision'] for j in mid['judgments'][-3:-1]])
    # One-price repair's actual logical control values come from the selected native results.
    inputs=list(map(pack,matrix(v,['w','negout','tag'])))
    extra=issue(3,inputs,clean,'k',False)
    for j,target in enumerate(['w','negout','tag']):
        extra+= [f'prove force(one,1,other(kx{j},{target}),0)']
    extra+=['prove force(one,1,other(kz0,w),0)','prove force(one,1,other(kz1,negout),0)',
            'prove force(one,1,other(kz2,safeT),0)',
            'refute covers([hx2,hx0,hx1,kz2],k9)',
            'refute covers('+colnames(full)+',k1)',
            'prove perp('+colnames(keep+['k1'])+')',
            'prove perp([hx2,hx0,hx1,kz2,k1,k9])']
    src=base+tests+extra
    out=native('Route',src)
    assert out['judgments'][-4]['evidence']['collision']==[5,13]
    assert out['judgments'][-3]['evidence']['collision']==[0,8]
    print('Cleaner collisions',*[j['evidence']['collision'] for j in out['judgments'][-4:-2]])
    mutant=[s.replace('refute covers','prove covers') if s in extra[-4:-2] else s for s in src]
    neg=native('FalseClean',mutant,2)
    assert [j['satisfied'] for j in neg['judgments'][-4:]]==[False,False,True,True]
    v=out['values']
    cleanrows=matrix(v,seq('k',82))
    for i,row in enumerate(cleanrows):
        assert row==simulation(3,C.comb(5),clean,inputs[i])[0]
    safe=labels(v,['hx2','hx0','hx1','kz2'])
    public=labels(v,['hx2','hx0','hx1','kz2']+seq('k',82))
    assert safe==ids([(min(raw[i],raw[successor[i]]),) for i in range(16)])
    assert len(set(safe))==10 and len(set(public))==16
    print('New, old, safe labels',len(set(public)),len(set(raw)),len(set(safe)))
    for title,record,actions in [('raw gate',raw,[successor]),('safe gate',safe,[successor]),
                           ('raw gate and flip u',raw,[successor,[i^4 for i in range(16)]])]:
        target=list(range(16)) if len(actions)==2 else record
        result=swift('finite',records=record,targets=target,actions=actions,probes=[v['hx'+str(k)] for k in range(4)])
        m=result['memory'];rep=result['repair']
        assert m['ids']==target and run(m['observe'],target)==record and run(m['target']['decoder'],target)==target
        assert run(rep['decoder'],rep['record_ids'])==target
        for act,p in zip(actions,m['actions']):
            new=run(p,target)
            assert new==[target[i] for i in act] and run(p,new)==target
        print('Swift closure',title,m['states'],'minimum extra data probes',rep['probes'])
    # Explicit first collision for each candidate transcript access policy.
    print('Rows, target after issue, raw label, gate-safe label, cleaner input, cleaner prefix')
    for i in range(16):
        print(i,successor[i],raw[i],safe[i],inputs[i],''.join(map(str,cleanrows[i][:17])))
    print('Swift frames',len(frames),h(string(frames).encode()))
    return (tmp/'Route.obl').read_bytes()

with tempfile.TemporaryDirectory() as d:
    tmp=Path(d)
    frames=[]
    C=import_core(tmp)
    gate=C.gate(4,[2,0],3)
    clean=C.gate(3,[0,1],2)
    assert len(gate)==len(clean)==82
    census()
    program=selected()
    if len(sys.argv)==3:
        (Path(sys.argv[2])/'Route.obl').write_bytes(program)
    print('PASS')
