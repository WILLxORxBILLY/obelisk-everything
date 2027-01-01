"""Force and repair. Invoke with Python 3.11+, OBL and CORE as in README."""
import ast, collections, hashlib, itertools, json, os, pathlib, re, subprocess, time
from pathlib import Path
if not __debug__: raise RuntimeError("checks require assertions")
OUT=Path(os.getenv("OUT","evidence"))
OUT.mkdir(exist_ok=True,parents=True)
PIN="5a8f616930531aa8a045c90148ec1ff682c5fbce"
def read(path):
    return subprocess.check_output(["git","show",PIN+":new/blueprint-derive/"+path])
def dump(name,value):
    (OUT/name).write_text(json.dumps(value,sort_keys=True,separators=(",",":"))+"\n")
def digest(b):return hashlib.sha256(b).hexdigest()
def pack(values):return sum(int(b)<<i for i,b in enumerate(values))
def bits(x,n):return [(x>>i)&1 for i in range(n)]
def column(x,n):return json.dumps(bits(x,n),separators=(",",":"))
def classes(xs):
    d={}
    return [d.setdefault(x,len(d)) for x in xs]
def sub(a,b):return a & ~b
def native(tag,s,negative=False):
    f=OUT/(tag+'.obl')
    f.write_text(s)
    p=subprocess.run([os.environ['OBL'],'run',str(f)],capture_output=True)
    if p.returncode and not negative:raise RuntimeError(p.stderr.decode()[-1000:])
    data=json.loads(p.stdout)['payload']
    assert data['input']['source_sha256']==digest(f.read_bytes())
    r=data['result']
    assert r['judgments'] and r['all_satisfied']!=negative
    dump(tag+'.receipt.json',dict(exit=p.returncode,source=digest(f.read_bytes()),payload=digest(p.stdout),
        checks=[(j['head'],j['mode'],j['verdict'],j['satisfied']) for j in r['judgments']]))
    return r

class Core:
    def __init__(self):
        self.p=subprocess.Popen([os.environ['CORE']],stdin=subprocess.PIPE,stdout=subprocess.PIPE)
        self.log=[]
    def __call__(self,name,op='finite',**data):
        payload=json.dumps(dict(op=op,input=data),separators=(',',':')).encode()+b'\n'
        self.p.stdin.write(payload);self.p.stdin.flush()
        response=self.p.stdout.readline()
        self.log.append([name,len(payload),len(response),digest(payload),digest(response)])
        return json.loads(response)
    def close(self):
        self.p.stdin.close()
        assert self.p.wait()==0
        dump('core.json',self.log)

def finite_source(c):
    # Only the extensional problem and the held input interface enter here.
    source=read('native/DeriveControl.obl').decode()
    data={a:json.loads(z) for a,z in re.findall(r'^read ([ra]\d+) = (\[.*\])$',source,re.M)}
    keys=[pack(r) for r in zip(*(data[f'r{i}'] for i in range(10)))]
    outputs=[pack(r) for r in zip(*(data[f'a{i}'] for i in range(47)))]
    assert len(keys)==len(set(keys))==231 and len(outputs)==231 and all(outputs)
    meta=json.loads(read('evidence/atlas.json'))
    rows=meta['rows'];n=len(rows)
    moves=[[z['next'][j] if z['next'][j]>=0 else n for z in rows]+[n] for j in range(5)]
    grades=[z['g'] for z in rows]
    terminals=[0 if z['p'] is None else 1+z['p'] for z in rows]
    def close(tag,start,actions):
        state=c(tag,records=start+[max(start)+1],targets=grades+[999],actions=actions)['memory']
        assert state['ids'][-1]==max(state['ids']) and state['ids'].count(state['ids'][-1])==1
        return state['ids'][:-1]
    signed=close('forward',terminals,moves)
    assert signed==[r['q'] for r in rows]
    pop=close('pop',[z['last']+1 for z in rows],[[n if i==0 else z['parent'] for i,z in enumerate(rows)]+[n]])
    assert pop==list(range(n))
    def pair(x,y):
        return sum((x>>i&1)*(y&v).bit_count() for i,v in enumerate(meta['form']))%2
    gs=list(dict.fromkeys(grades))
    repair=c('grade',records=[0]*len(gs),targets=gs,probes=[[pair(g,a) for g in gs] for a in meta['axes']])['repair']
    probes=repair['probes']
    assert repair['minimum']==4
    K=[pack([pair(g,meta['axes'][j]) for j in probes])+16*z['c'] for g,z in zip(grades,rows)]
    assert set(K)==set(keys)
    # Reconstruct all outputs from the declared play and code, including misses.
    target=dict(zip(keys,outputs))
    for i,z in enumerate(rows):
        v=[int(z['p']!=None),int(z['p']==1)]
        for j in z['next']:v+=[int(j>=0)]+bits(rows[j if j>=0 else i]['c'],6)
        v+=([1]+bits(z['last'],3)+bits(rows[z['parent']]['c'],6)) if i else [0]*10
        assert target[K[i]]==pack(v)
    check=c('history-collision',records=grades,targets=pop,probes=[bits_col for bits_col in zip(*(bits(r['c'],6) for r in rows))])
    assert check['repair']['minimum']==6
    return source.split('read r0')[0],target,dict(forward=len(set(signed)),pop=len(set(pop)),
        grade=probes,gradeTies=repair['optimal_count'],codeBits=check['repair']['minimum'],
        conflict=check['current']['collision'],targetClasses=len(set(outputs)),inputSHA=digest(source.encode()))

class Net:
    def __init__(self,k):
        self.k=k;self.nodes=[];self.index={};self.roots=[]
    def op(self,op,a,b):
        a,b=sorted((a,b))
        if a==0:return b if op=='other' else 0
        if a==b:return 0 if op=='other' else a
        if a==1 and op=='change':return b
        key=(op,a,b)
        if key not in self.index:
            self.index[key]=self.k+2+len(self.nodes);self.nodes.append(key)
        return self.index[key]
    def formula(self,node):
        assert isinstance(node,ast.Call)
        op=node.func.id
        if op in ('read','bit'):return node.args[0].value+2*(op=='read')
        assert op in ('other','change')
        return self.op(op,*(self.formula(a) for a in node.args))
    def parity(self,xs):
        if len(xs)<2:return xs[0] if xs else 0
        m=len(xs)//2
        return self.op('other',self.parity(xs[:m]),self.parity(xs[m:]))
    def result(self):return dict(k=self.k,nodes=self.nodes,roots=self.roots,ands=sum(op=='change' for op,a,b in self.nodes))
    def cost(self):return self.result()['ands']

def full(c,header,target):
    keys=sorted(target); m=len(keys)
    bank=[pack(x>>i&1 for x in range(1024)) for i in range(10)]
    support=pack(x in target for x in range(1024))
    rec='['+','.join('r'+str(i) for i in range(10))+']'
    src=header+''.join(f'read r{i} = {column(v,1024)}\n' for i,v in enumerate(bank))
    src+=f'read live = {column(support,1024)}\nform = derive({rec},live)\nprove covers({rec},live)\n'
    f=native('Domain',src)['values']['form']
    net=Net(10)
    mask=net.formula(ast.parse(f['expr'],mode='eval').body)
    stats=dict(nativeTree=f['tree_change_cost'],domainChanges=net.cost(),domainSize=len(net.nodes))
    # One actual Core probe minimization per unresolved cell. Select the first
    # probe in Core's first minimum. Any splitting probe gives the same count.
    cells=[];replies=[];solved=[];events=[]
    def visit(I,v):
        idx=len(cells);cells.append(v)
        if len(I)==1:
            replies.append(target[I[0]]);solved.append(None);return idx
        rep=c('cut'+str(idx),records=[0]*len(I),targets=I,probes=[[x>>i&1 for x in I] for i in range(10)])
        assert 'collision' in rep['current'] and rep['repair']['sufficient']
        probe=rep['repair']['probes'][0]; bit=1<<probe
        hi=net.op('change',v,probe+2);lo=net.op('other',v,hi)
        events.append([idx,len(I),probe,rep['repair']['minimum'],rep['repair']['optimal_count'],I[0],I[1]])
        replies.append(None);solved.append(None)
        a=visit([x for x in I if not x&bit],lo)
        b=visit([x for x in I if x&bit],hi)
        solved[idx]=(a,b)
        return idx
    root=visit(keys,mask)
    assert len(events)==m-1 and net.cost()==stats['domainChanges']+m-1
    dump('cuts.json',events)
    # Free readout. For each cell and incoming bit, both possible XOR
    # coefficients are considered. Prefer 0 when equally short.
    sums=[]
    count=0
    for j in range(47):
        opt={}
        for i in reversed(range(len(cells))):
            for p in range(2):
                if solved[i] is None:
                    val=(replies[i]>>j&1)^p
                    opt[i,p]=(val,val)
                else:
                    a,b=solved[i]
                    opt[i,p]=min((e+opt[a,p^e][0]+opt[b,p^e][0],e) for e in (0,1))
        def emit(i,p):
            e=opt[i,p][1]
            if e:yield cells[i]
            for ch in solved[i] or ():yield from emit(ch,p^e)
        terms=list(emit(root,0));count+=len(terms)
        assert len(terms)==opt[root,0][0]
        sums.append(set(terms))
    # F11 sharing. In the canonical list of operands, name a repeated
    # XOR once. No choice of scoring function or trial circuits.
    sharing=0
    checks=0
    while True:
        pairs=collections.defaultdict(list)
        for j,row in enumerate(sums):
            for pair in itertools.combinations(sorted(row),2):
                pairs[pair].append(j)
        checks+=sum(map(len,pairs.values()))
        used=set()
        for (a,b),js in pairs.items():
            if len(js)<2 or a in used or b in used: continue
            z=net.op("other",a,b)
            for j in js:sums[j].symmetric_difference_update([a,b,z])
            used.update((a,b))
            sharing+=len(js)-1
        if not used:break
    net.roots=[net.parity(sorted(s)) for s in sums]
    stats.update(pairOccurrencesChecked=checks,sharedXorsSaved=sharing)
    stats.update(splitChanges=len(events),readoutTerms=count,coreSplits=len(events),
        probeMasks=len(events)*1024,cutRowVisits=sum(e[1] for e in events))
    return net.result(),stats

class Span:
    """Basis with dual parity witnesses. Each reduction is an XOR of case columns."""
    def __init__(self,initial=()):
        self.basis={}; self.xors=0
        for x in initial:self.add(x)
    def residual(self,x):
        while x:
            k=x.bit_length()-1
            if k not in self.basis:break
            x^=self.basis[k];self.xors+=1
        return x
    def add(self,v):
        u=self.residual(v)
        if not u:return False
        self.basis[u.bit_length()-1]=u
        return True
    def witness(self,v):
        i=self.residual(v).bit_length()-1
        assert i>=0
        w=1<<i
        for k in sorted(self.basis):
            w|=((w&self.basis[k]).bit_count()&1)<<k
        assert (v&w).bit_count()%2 and not any((w&u).bit_count()%2 for u in self.basis.values())
        return w
    def __len__(self):return len(self.basis)

def universal(target,reverse=False):
    # Every later Boolean question about the admitted key must be free
    # in the sense of zero paid gates, i.e. readable by XOR and constants.
    keys=sorted(target);m=len(keys)
    vectors=[0,2**m-1]+[pack((x>>i)&1 for x in keys) for i in range(10)]
    S=Span(vectors);r=len(S);net=Net(10)
    checks=0;rows=[]
    order=list(range(2,12))
    if reverse:order.reverse()
    pending=order[:]
    for i in pending:
        for j in order:
            if len(S)==m:break
            checks+=1
            v=vectors[i]&vectors[j]
            if not S.residual(v):continue
            w=S.witness(v)
            rows.append([i,j,hex(w)])
            assert S.add(v) and net.op('change',i,j)==len(vectors)
            vectors.append(v);pending.append(len(vectors)-1)
    assert len(S)==m and net.cost()==m-r and checks<=10*(m-1)
    net.roots=list(range(1,len(vectors)))
    dump('reverse.json' if reverse else 'universal.json',dict(net=net.result(),trades=rows,keys=keys))
    return dict(rank=r,changes=net.cost(),attempts=checks,basisXors=S.xors,first=rows[0])

def bounds(target,full_cube):
    keys=list(range(1024)) if full_cube else sorted(target)
    ins=[pack(x>>i&1 for x in keys) for i in range(10)]
    T=[pack(target.get(x,0)>>i&1 for x in keys) for i in range(47)]
    V=[2**len(keys)-1]+ins
    W=Span(V+T);r=len(W)-len(Span(V))
    # All affine products modulo the target span. For each left factor,
    # solve linearly in the right factor without enumerating every pair.
    tests=0;found=None
    for a in range(1,1024):
        left=0
        for i,u in enumerate(ins):
            if a>>i&1:left^=u
        piv={}
        for j,u in enumerate(ins):
            tests+=1
            z=left&u; b=1<<j
            while True:
                y=W.residual(z)
                if not y:
                    if Span(V).residual(z):
                        found=(a,b)
                    break
                p=y.bit_length()-1
                if p not in piv:
                    piv[p]=(z,b);break
                zz,bb=piv[p];z^=zz;b^=bb
            if found:break
        if found:break
    result=dict(rankDeficit=r,firstProduct=found,tests=tests,lower=r+int(not found and r>0))
    if full_cube:
        # Degree histogram by rank of projection above each degree.
        coeff=T[:]
        for u,i in zip(ins,range(10)):
            coeff=[z^((z&~u)<<(1<<i)) for z in coeff]
        ranks=[len(Span(z&pack(x.bit_count()>d for x in keys) for z in coeff)) for d in range(1,11)]
        first=next(d for d,z in enumerate(ranks,1) if z<r)
        result.update(highRanks=ranks,minDegree=first,lower=r+first-2)
    return result

def controls(c):
    frame=c('frame',op='comparison',comparison=['01','10'],terms=[0,1,[0,1],[0,0]],probes=[0,1])
    assert frame['records']==['01','10','11','00']
    x,y=zip(*frame['records'])
    b=[[int(v) for v in row] for row in (x,y)]
    pre="model Frame {\n port [a,b]\n compare = [2,1]\n}\n"
    s=pre+f"read x = {b[0]}\nread y = {b[1]}\n"+"""d = other(x,y)
t = change(x,y)
prove force(d,0,t,"free")
prove force(d,1,t,0)
refute covers(d,t)
refute derive([d],t)
prove covers([d,x],t)
prove derive([d,x],t)
prove perp([d,x])
prove build([x,y],[d,t],1)
refute build([x,y],[d,t],0)
"""
    r=native('Frame',s)
    flipped=native('FrameFlip',s.replace('refute covers','prove covers'),True)
    assert [i for i,z in enumerate(flipped['judgments']) if not z['satisfied']]==[2]
    # A declared target bank (F11), with no candidate factors in the request.
    s=pre+"""read x = [0,0,0,0,1,1,1,1]
read y = [0,0,1,1,0,0,1,1]
read z = [0,1,0,1,0,1,0,1]
read u = [0,0,0,1,0,1,1,1]
read s = [0,1,1,0,1,0,0,1]
read t = [0,0,0,0,0,0,0,1]
prove covers([x,y,z],[s,u])
prove cancel([x,y,z],[0,1,2,3])
refute build([x,y,z],[s,u],0)
prove build([x,y,z],[s,u],1)
refute build([x,y,z],[t],1)
prove build([x,y,z],[t],2)
"""
    v=native('Prices',s)
    dump('prices.json',[q['evidence'] for q in r['judgments']+v['judgments']])
    return frame['records']

def verify(net,target):
    A=[0,(1<<1024)-1]+[pack(x>>i&1 for x in range(1024)) for i in range(10)]
    depth=[0]*12
    for op,a,b in net['nodes']:
        assert op in ('other','change')
        A.append(A[a]^A[b] if op=='other' else A[a]&A[b])
        depth.append(1+max(depth[a],depth[b]))
    assert len(net['roots'])==47
    for i,y in enumerate(net['roots']):
        assert A[y]==pack(target.get(x,0)>>i&1 for x in range(1024))
    return dict(change=net['ands'],other=len(net['nodes'])-net['ands'],depth=max(depth[i] for i in net['roots']))

def apply_native(net,h,target):
    src=[h,'read zero = '+column(0,1024),'read one = '+column(2**1024-1,1024)]
    names=['zero','one']
    for i in range(10):
        names.append('r'+str(i))
        src.append(f'read r{i} = '+column(pack(x>>i&1 for x in range(1024)),1024))
    for i,(op,a,b) in enumerate(net['nodes']):
        src.append(f'read n{i} = {op}({names[a]},{names[b]})')
        names.append('n'+str(i))
    for j,y in enumerate(net['roots']):
        t=column(pack(target.get(x,0)>>j&1 for x in range(1024)),1024)
        src.append(f'read err{j} = other({names[y]},{t})')
        src.append(f'prove force(zero,0,err{j},0)')
    native('Apply', '\n'.join(src)+'\n')

def run():
    t0=time.perf_counter()
    c=Core()
    frame=controls(c);t1=time.perf_counter()
    h,t,source=finite_source(c)
    t2=time.perf_counter()
    net,stats=full(c,h,t)
    c.close();dump('circuit.json',net)
    t3=time.perf_counter()
    v=verify(net,t);baseline=verify(json.loads(read('generated/circuit.json')),t)
    apply_native(net,h,t)
    t4=time.perf_counter()
    aux=dict(live=universal(t),reverse=universal(t,True),liveBounds=bounds(t,False),cubeBounds=bounds(t,True))
    t5=time.perf_counter()
    result=dict(frame=frame,contract=source,coreCalls=len(c.log),synthesis=stats,compiled=v,baseline=baseline,**aux)
    dump('results.json',result)
    print(json.dumps(result,indent=2))
    print('Timing seconds',json.dumps(dict(controls=t1-t0,source=t2-t1,discovery=t3-t2,verification=t4-t3,aux=t5-t4,total=t5-t0)))
if __name__=='__main__':run()
