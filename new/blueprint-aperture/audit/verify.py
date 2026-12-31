"""Pin the complete source audit and exercise native calls including polarity controls."""
import hashlib,json,re,subprocess as sp,sys,tempfile
from pathlib import Path
from routes import HERE,program,NAMES,b

ROOT=HERE.parents[2]
def sha(s):return hashlib.sha256(s).hexdigest()
def check_sources(exe):
    manifest=ROOT/'new/blueprint-dec21/archive/engine.sha256'
    sources={}
    for line in manifest.read_text().splitlines():
        digest,path=line.split('  ',1)
        src=(ROOT/path).read_bytes()
        assert sha(src)==digest,path
        if 'fundamental' in path:sources[Path(path).name]=src.decode()
    dic=(ROOT/'new/blueprint-exterior/evidence/dictionary.json').read_bytes()
    if exe!='-':assert sp.check_output([exe,'dict'])==dic
    entries=json.loads(dic)['payload']['result']['entries']
    assert [e['index'] for e in entries]==list(range(1,33))
    tokens=[e['token'] for e in entries]
    rust=sources['dictionary.rs']
    assert re.findall(r'^        token: "([^"]+)"',rust,re.M)==tokens
    variants=re.findall(r'^    ([A-Z][A-Za-z]+),',sources['ast.rs'].split('pub enum DictWord {')[1].split('}')[0],re.M)
    assert [v.lower() for v in variants]==[s.replace('_','') for s in tokens]
    lines=sources['engine.rs'].splitlines()
    def scan(i,j):return {v:n+1 for n in range(i-1,j) for v in re.findall(r'DictWord::(\w+)',lines[n])}
    dispatch=scan(1103,1651)
    judgments=scan(2071,2924)
    assert set(dispatch)==set(variants) and set(judgments)<=set(variants)
    assert len(judgments)==14
    checker=sources['checker.rs']
    assert 'env.bindings.contains_key(&decl.name)' in checker
    for n,key in [(1105,'for a in args'),(1106,'ev.push(self.eval_term(a)?)'),(3503,'for decl in &prog.declarations'),
                  (3627,'prog.judgments.iter().enumerate()'),(3698,'run_once()?'),(3699,'run_once()?')]:
        assert key in lines[n-1]
    print('14 pinned engine inputs',sha(manifest.read_bytes()),'dictionary',sha(dic))
    print('word | engine.rs expression dispatch (including refusals) | judgment dispatch')
    for token,v in zip(tokens,variants):print(token,dispatch[v],judgments.get(v,'-'),sep=' | ')

def evaluate(exe,file,src):
    lines=src.splitlines(keepends=True)
    markers=[i for i,line in enumerate(lines) if line.startswith((b'prove ',b'refute '))]
    values=None
    for j in [-1]+list(range(len(markers))):
        text=src
        if j>=0:
            n=markers[j]
            head,rest=lines[n].split(b' ',1)
            text=b''.join(lines[:n]+[(b'prove ' if head==b'refute' else b'refute ')+rest]+lines[n+1:])
        file.write_bytes(text)
        proc=sp.run([exe,'run',file],capture_output=True)
        assert proc.returncode==(0 if j==-1 else 2),(proc.returncode,proc.stderr)
        report=json.loads(proc.stdout)['payload']
        assert report['input']['source_sha256']==sha(text)
        rs=report['result']
        assert len(rs['judgments'])==len(markers)
        assert rs['all_satisfied']==(j==-1)
        assert [x['index'] for x in rs['judgments'] if not x['satisfied']]==([] if j==-1 else [j])
        if j==-1:values=rs['values']
        else:assert values==rs['values']
    return values,len(markers)

def route(data,world,address,values):
    assert data['pick']['name']==NAMES[address] and data['bad']['name']==NAMES[address^1]
    assert data['allowed']==data['awake']==[1,0,0,0]
    assert data['activity']==[1,1,1,0]
    codes=[[1,0,0],[0,1,0],[0,0,1],[1,1,0]]
    def row(x):return [b(x,z) for z in values]
    for tag,idx in [('real',address),('wrong',address^1),('copy',8),('silent',9)]:
        v=values[idx]
        assert data[tag+'ID']==(codes[idx] if idx<4 else [0,0,0])
        assert data[tag+'Match']==int(idx==address)
        for f,u,t in [('Head',3,'Back'),('L',16,'Lback'),('R',64,'Rback')]:
            assert data[tag+f][0]['answers']==row(u^(b(v,u)*v))
            assert data[tag+f][1]['answers']==row(v)
            assert data[tag+t][0]['answers']==row(u)
        lo=b(v,16)*b(v,32)
        hi=b(v,64)*b(v,128)
        assert data[tag+'Low']==lo and data[tag+'High']==hi
        nxt=(lo^hi) if tag=='real' else 9
        assert data[tag+'Out']['id']==nxt
        assert data[tag+'Next'][0]['answers']==row(3^values[nxt])
        assert data[tag+'Undo'][0]['answers']==row(3)
    if address==0:assert all(data['real'+n]==data['copy'+n] for n in ['Head','Back','L','R','Low','High'])
    assert data['realLow']^data['realHigh']==int(world=='U')

def main(exe,d):
    check_sources(exe)
    stop=(HERE/'Stop.obl').read_bytes()
    cont=(HERE/'Labels.obl').read_bytes()
    assert cont.startswith(stop)
    assert all(program(w,0)[0]==(HERE/f'Route{w}.obl').read_bytes() for w in 'EU')
    assert len({program(w,i)[0].split(b'}\n',1)[1] for w in 'EU' for i in range(4)})==1
    if exe=='-':
        print('Native replay omitted. Source pins and common bodies verified.')
        return
    tmp=d/'check.obl'
    s,n=evaluate(exe,tmp,stop)
    c,m=evaluate(exe,tmp,cont)
    assert s.items()<=c.items() and 'called' not in s
    assert c['chosen']['name']=='c' and c['atA']==[1,0] and c['atChosen']==c['atC']==[0,1]
    assert c['viaValue']==[1,1] and c['answer']==1 and c['checkundo']==0
    print('Stopped and continued',sha(stop),sha(cont),'common bindings',len(s),'flips',m+n)
    for expr,msg in [('line(chosen,p)','expects two Port endpoints'),('turn(chosen,p)','expects Port/Profile'),
        ('turn(chosen,p,compare)','expects Port at arg 1'),('turn(other(a,c),p,compare)','cannot implicitly cast Profile'),
        ('branch(hit,1,read([0],1))','read index 1 out of bounds')]:
        tmp.write_bytes(stop+f'attempt = {expr}\n'.encode())
        proc=sp.run([exe,'run',tmp],capture_output=True)
        assert proc.returncode!=0 and msg in proc.stderr.decode()
        print('Refused',expr,proc.returncode,proc.stderr.decode().strip())
    total=m+n
    for w in 'EU':
        for i in range(4):
            src,vals=program(w,i)
            v,z=evaluate(exe,tmp,src)
            route(v,w,i,vals)
            total+=z
            print(w,i,sha(src),v['realID'],v['realLow'],v['realHigh'],v['realOut']['name'],z)
    print('10 positive runs and',total,'single flips. 5 additional expected refusals.')
if __name__=='__main__':
    if not __debug__:raise RuntimeError('Use Python assertions')
    with tempfile.TemporaryDirectory() as tmp:main(sys.argv[1],Path(tmp))
