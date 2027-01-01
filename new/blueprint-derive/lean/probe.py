"""Bridge the Lean twelve-layout list to native fixed comparison columns."""
from pathlib import Path
from functools import reduce
import json, hashlib, sys, argparse, tempfile, subprocess, re

here=Path(__file__).resolve().parent
evidence=here.parent/'evidence/installation.json'
contract=here.parent/'contract.json'
def fmt(v):return json.dumps(v,separators=(',',':'))
def hash256(x):return hashlib.sha256(x).hexdigest()
def source(layouts,cf,tag):
    roots=cf['roots'][tag]
    def xor(s):return reduce(lambda x,y:x^y,s,0)
    def bit(x,y):return xor((u&y).bit_count()%2 for j,u in enumerate(cf['form']) if (x>>j)&1)
    rows=[sum(bit(x,y)<<k for k,y in enumerate(roots)) for x in roots]
    expr={}
    for k in range(1,256):
        js=[i for i in range(8) if (k>>i)&1]
        x=xor(roots[i] for i in js)
        expr[x]=reduce(lambda x,y:f'other({x},{y})',[f'p{i}' for i in js])
    assert len(expr)==255
    probes=[(0,1),(1,1),(1,2),(3,1),(3,2)]
    values=[[bit(v[i],j) for i,j in probes] for v in layouts]
    lines=['model Calibration {',' port [p0,p1,p2,p3,p4,p5,p6,p7]',' compare = '+fmt(rows),'}']
    for i in [0,1,3]:
        lines.append(f'case axis{i} = ['+','.join(expr[r[i]] for r in layouts)+']')
    letters='abcde'
    for s,(i,j) in zip(letters,probes):
        lines.append(f'read {s} = compare({expr[j]},axis{i})')
    lines+=['read selected = other(c,change(other(a,b),other(c,e)))',
            'labels = '+fmt(list(range(12))),
            'prove covers([a,b,d,selected],labels)',
            'prove derive([a,b,d,selected],c)',
            'prove derive([a,b,d,selected],e)',
            'refute covers([a,b,d],labels)']
    for s in letters:
        sub=','.join(q for q in letters if q!=s)
        lines+=[f'refute covers([{sub}],labels)',f'refute derive([{sub}],{s})']
    for wrong in ['other(c,other(a,b))','other(c,other(c,e))','other(c,change(b,other(c,e)))']:
        lines+=[f'refute covers([a,b,d,{wrong}],labels)']
    return ('\n'.join(lines)+'\n').encode(),values

def verify(exe,write):
    layouts=json.loads(evidence.read_bytes())['layouts']
    cf=json.loads(contract.read_bytes())
    text=(here/'Calibration.lean').read_text()
    assert json.loads(text.split('cases12.map row = ')[1].split(' := by')[0])==layouts
    assert json.loads(text.split('def rows : List Nat := ')[1].split('\n')[0])==cf['form']
    allruns=[]
    for tag in 'EU':
        body,keys=source(layouts,cf,tag)
        f=here/('Pack'+tag+'.obl')
        if write:f.write_bytes(body)
        assert f.read_bytes()==body
        def run(raw,fail):
            with tempfile.TemporaryDirectory() as tmp:
                p=Path(tmp)/f.name
                p.write_bytes(raw)
                q=subprocess.run([exe,'run',p],capture_output=True)
                assert q.returncode==(2 if fail else 0),(q.returncode,q.stdout[:600],q.stderr[:600])
                obj=json.loads(q.stdout)['payload']
                assert obj['input']['source_sha256']==hash256(raw)
                obj=obj['result']
                assert [j['index'] for j in obj['judgments'] if not j['satisfied']]==fail
                return obj
        ok=run(body,[])
        vals=ok['values']
        assert list(map(list,zip(*(vals[v] for v in 'abcde'))))==keys
        assert vals['selected']==[e if a^b else c for a,b,c,d,e in keys]
        js=list(re.finditer(rb'^(prove|refute)\b',body,re.M))
        assert len(js)==len(ok['judgments'])==17
        opposite=[]
        for i,m in enumerate(js):
            alt=body[:m.start()]+(b'prove' if m[0]==b'refute' else b'refute')+body[m.end():]
            assert run(alt,[i])['values']==vals
            opposite.append(hash256(alt))
        allruns.append(dict(file=f.name,source=hash256(body),flips=opposite,
                            values=hash256(fmt(vals).encode()),keys=keys,
                            packed=list(zip(*(vals[v] for v in ('a','b','d','selected'))))))
        print(tag, len(keys),'rows, five comparisons to four bits, one change,',len(js),'inversions')
    p=here/'probe.json'
    raw=(fmt(allruns)+'\n').encode()
    if write:p.write_bytes(raw)
    assert p.read_bytes()==raw
    print('PASS Lean source linked to the generated layouts, native programs and all polarity controls')

if __name__=='__main__':
    if not __debug__:sys.exit('Use assertions')
    parser=argparse.ArgumentParser()
    parser.add_argument('exe')
    parser.add_argument('--write',action='store_true')
    args=parser.parse_args()
    verify(args.exe,args.write)
