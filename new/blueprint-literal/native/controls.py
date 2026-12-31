"""Forward scheduler and independent replay audits. Only transport.py and
Split.obl are staged with the cold child. The oracle is for comparison."""
from pathlib import Path
from collections import Counter,defaultdict
import json
import shutil
import sys
import tempfile
import subprocess as sp
from transport import Runner, cold, fields

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT/'peers'))
import literal as ref


def output(**values):
    return dict(valid=1,**values)


def dense(run,op,rows,stage='forward'):
    results = run.call(op,rows,stage)
    for row,got in zip(rows,results,strict=True):
        try:
            if op=='Load':
                expected = output(out=ref.load(row['start'],row['actor']))
            elif op=='Join':
                expected = output(out=ref.join(row['left'],row['right']))
            elif op=='Split':
                a,b = ref.split(row['code'])
                expected = output(left=a,right=b)
            else:
                n,x,z,_ = ref.unpack(row['code'])
                expected = output(start=x,end=z,length=n,actor=x^z if n==1 else 0)
        except ValueError:
            expected = {k:0 for k,_ in fields(op)[1]}
        assert got==expected,(op,row,got,expected)
    return results


def singletons(run):
    for label in ('','Stride','Wide'):
        def packet(x,z,rank,address):
            if label=='Wide':
                return (x<<63)+(z<<57)+rank
            if label=='Stride':
                return ((x-1)*62+z-1)*(67<<50)+rank
            return address
        a,b = ref.load(10,1),ref.load(11,4)
        parent = ref.join(a,b)
        n,x,z,r = ref.unpack(parent)
        assert (n,x,z)==(2,10,15)
        a,b,p = packet(10,11,0,a),packet(11,15,0,b),packet(x,z,r,parent)
        for op,row,expected in [
            ('Load',dict(start=10,actor=1),output(out=a)),
            ('Join',dict(left=a,right=b),output(out=p)),
            ('Split',dict(code=p),output(left=a,right=b)),
            ('Open',dict(code=p),output(start=x,end=z,length=2,actor=0)),
        ]:
            assert run.call(label+op,[row],'singleton')==[expected]


def forward(run):
    def balanced(path):
        if len(path)==2:
            return (path[0],path[0]^path[1])
        cut = (len(path)-1)//2
        return balanced(path[:cut+1]),balanced(path[cut:])
    paths = [[10,y,15,62,63,61,57,60,59,58,54] for y in (11,14)]
    a,b,c = (10,1),(11,4),(15,15^62)
    rivals = [balanced(p[:3]) for p in paths]
    trees = rivals+[((a,b),c),(a,(b,c))]+[balanced(p) for p in paths]+[(10,0),a]
    layers = defaultdict(list)
    def schedule(tree):
        if isinstance(tree[0],int):
            depth=0
        else:
            depth=1+max(schedule(tree[0]),schedule(tree[1]))
        layers[depth].append(tree)
        return depth
    for tree in trees:
        schedule(tree)
    # Keep all occurrences in the log, including repeated legal values.
    pins = [dict(start=x,actor=y) for x,y in layers[0]+[(11,1),(0,0),(0,1),(10,10),(10,5),(54,54^58)]]
    got = dense(run,'Load',pins)
    packets = {tree:v['out'] for tree,v in zip(layers[0],got)}
    back = got[len(layers[0])]['out']
    tail = got[-1]["out"]
    for d in range(1,max(layers)+1):
        rows = [dict(left=packets[l],right=packets[r]) for l,r in layers[d]]
        if d==1:
            first,last = rivals[0][0],rivals[1][1]
            s,t,e = packets[first],packets[last],packets[10,0]
            # Broken junction, both AA collapses, duplicate operands,
            # empty operand in each position, and padded addresses.
            rows += [dict(left=l,right=r) for l,r in [
                (s,t),(s,back),(back,s),(s,s),(s,e),(e,s),(s,ref.limit),(ref.limit,t)]]
        got = dense(run,'Join',rows)
        for tree,v in zip(layers[d],got):
            assert v['valid']
            packets[tree] = v['out']
        assert not any(v['valid'] for v in got[len(layers[d]):])
    roots = [packets[t] for t in trees]
    assert len(set(roots))==8
    dense(run,'Join',[dict(left=roots[4],right=tail)],'overflow')
    return sum(x<<(68*i) for i,x in enumerate(roots)).to_bytes(68,'little')


def restore(run,blob):
    if run.saved is None:
        isolated = run.work/'isolated'
        isolated.mkdir()
        for filename in ['transport.py','Split.obl']:
            shutil.copy(run.src/filename,isolated)
        rows = json.loads(sp.check_output([sys.executable,'-B','transport.py','--cold',run.engine],
                                          cwd=isolated,input=blob))
    else:
        rows = [next(run.saved) for _ in range(5)]
    replay = Runner(None,run.src,run.work,iter(rows))
    cold(replay,blob)
    assert replay.log==rows
    run.log.extend(rows)
    forward_edges = Counter((u['left'],u['right'],v['out']) for e in run.log
                            if e['stage']=='forward' and e['name']=='Join'
                            for u,v in zip(e['inputs'],e['outputs'],strict=True) if v['valid'])
    backward_edges = Counter()
    readings = []
    for e in rows:
        for u,v in zip(e['inputs'],e['outputs'],strict=True):
            readings.append(u)
            code = u['code']
            n = ref.unpack(code)[0]
            if n<2:
                assert v==dict(valid=0,left=0,right=0)
                continue
            l,r = ref.split(code)
            assert v==output(left=l,right=r)
            backward_edges[l,r,code]+=1
    assert sum(forward_edges.values())==24 and forward_edges==backward_edges
    pads = [dict(code=z) for z in (ref.limit,(1<<68)-1)]
    dense(run,'Open',readings+pads,'audit')
    dense(run,'Split',pads,'audit')


def lean_audit(run):
    samples = defaultdict(list)
    for e in run.log:
        samples[e['name']].extend(zip(e['inputs'],e['outputs'],strict=True))
    for name,rows in samples.items():
        ins,outs = fields(name)
        lines = [f'{len(rows)} {sum(n for _,n in ins)} {sum(n for _,n in outs)}']
        for j,group in enumerate((ins,outs)):
            for key,width in group:
                for b in range(width):
                    plane = sum(((v[j][key]>>b)&1)<<i for i,v in enumerate(rows))
                    lines.append(f'{key}{b} {plane}')
        (run.work/(name+'.txt')).write_text('\n'.join(lines)+'\n')
    cmd = ['lean','--run','GateReplay.lean',run.work]
    sp.run(cmd,cwd=ROOT,check=True)
    # Corrupt just one expected output bit. The rejected audit must name it.
    path = run.work/'Load.txt'
    lines = path.read_text().splitlines()
    key,value = lines[-1].split()
    lines[-1] = f'{key} {int(value)^1}'
    path.write_text('\n'.join(lines)+'\n')
    bad = sp.run(cmd,cwd=ROOT,capture_output=True)
    assert bad.returncode and ('disagreement '+key).encode() in bad.stderr+bad.stdout


def main(args):
    record = len(args)==2 and args[1]=='--record'
    assert len(args)==1 or record
    saved = args[0]=='--saved'
    assert not (saved and record)
    dest = ROOT/'evidence/named-replay.json'
    prior = json.loads(dest.read_text()) if saved else None
    with tempfile.TemporaryDirectory() as tmp:
        run = Runner(None if saved else Path(args[0]).resolve(),ROOT/'native',Path(tmp),
                     iter(prior['calls']) if saved else None)
        singletons(run)
        blob = forward(run)
        restore(run,blob)
        data = dict(packed_roots_hex=blob.hex(),calls=run.log)
        text = json.dumps(data,sort_keys=True,indent=2)+'\n'
        lean_audit(run)
        if record:
            dest.write_text(text)
        else:
            assert text==dest.read_text()
        print('calls',len(run.log),'lanes',sum(len(e['inputs']) for e in run.log),
              'restored 24 edges across eight roots, corrupted tap rejected')
