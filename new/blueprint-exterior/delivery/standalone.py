"""Run the packaged native modules directly, without the generator or wire adapter."""
from hashlib import sha256
import json, re, subprocess as sp, sys, tempfile
from pathlib import Path
from zipfile import ZipFile
import check

def fields(data,names,size):
    columns=[[0]*len(names) for _ in range(size)]
    for label,values in data.items():
        for col,prefix in enumerate(names):
            name=label.removeprefix(prefix)
            if label!=name and name.isdecimal():
                assert len(values)==size and all(v in [0,1] for v in values)
                for row,b in zip(columns,values,strict=True):
                    row[col]+=b<<int(name)
    return columns

def direct(binary,work,source,entry):
    assert len(source)==entry['bytes']
    assert sha256(source).hexdigest()==entry['source']
    head,body=source.split(b'read w',1)
    if 'body_sha' in entry:
        assert sha256(b'read w'+body).hexdigest()==entry['body_sha']
    pins={}
    for line in head.decode().splitlines()[1:]:
        m=re.fullmatch(r'read (zero|unit|(?:key|ordinal|actor)[0-9]+) = (\[[01,]+\])',line)
        key,values=m.groups()
        assert key not in pins
        pins[key]=json.loads(values)
    size=len(entry['inputs'])
    assert pins.pop('zero')==[0]*size and pins.pop('unit')==[1]*size
    assert fields(pins,['key','ordinal','actor'],size)==entry['inputs']
    if entry['op']=='pop':
        assert all(not k.startswith('actor') for k in pins)
    assert b'[' not in body
    path=work/'test.obl'
    path.write_bytes(source)
    r=json.loads(sp.check_output([binary,'run',path]))
    assert r['sha256']==entry['receipt']
    assert r['payload']['input']['source_sha256']==entry['source']
    vals=r['payload']['result']['values']
    assert fields(vals,'yradsv',size)==entry['rows']
    print(entry['op'],entry.get('phase',9),size,'lanes',entry['receipt'],flush=True)

def run(binary):
    check.main()
    with ZipFile(check.HERE/(check.NAME+'.zip')) as z, tempfile.TemporaryDirectory() as d:
        def read(name):
            return z.read(check.NAME+'/'+name)
        for stem,n in [('wire',16),('six',2)]:
            jobs=[json.loads(line) for line in read(check.STUDY+'evidence/'+stem+'.jsonl').splitlines()]
            assert len(jobs)==n
            for e in jobs:
                if stem=='wire':
                    path=f"generated/live-{e['op']}{e['phase']}.obl"
                else:
                    path=check.STUDY+'circuits/Six'+e['op'].capitalize()+'.obl'
                direct(binary,Path(d),read(path),e)
            if stem=='wire':
                assert [(e['op'],e['phase']) for e in jobs]==[('push',i) for i in range(8)]+[('pop',7-i) for i in range(8)]
                for u,v in zip(jobs,jobs[1:]):
                    assert [r[:2] for r in u['rows'][:4]]==[x[:2] for x in v['inputs'][:4]]
                for u,v in zip(jobs[:8],jobs[:7:-1],strict=True):
                    assert u['inputs'][:4]==[r[:3] for r in v['rows'][:4]]
            else:
                assert jobs[1]['inputs'][:4]==[r[:3] for r in jobs[0]['rows'][:4]]
                assert jobs[0]['inputs'][:4]==[r[:3] for r in jobs[1]['rows'][:4]]
    print('18 programs from archive verified by direct native execution. All pins and interstage transports matched.')

if __name__=='__main__':
    run(Path(sys.argv[1]).resolve())
