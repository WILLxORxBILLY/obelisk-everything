"""Check the exact published Report 10 snapshot without extracting or invoking Git."""
from pathlib import Path, PurePosixPath
from zipfile import ZipFile
import re, json
from hashlib import sha256

HERE = Path(__file__).resolve().parent
NAME = "Obelisk-Tree-10"
STUDY = "new/blueprint-tree/"
PIN = "b2a2f17db3e057a8e1ced2245c3d0fa2d01f3a6c"
DIGEST = "4639fe123d85a1b9c6d2e37647ece080c55e52047bac176c11226f290a15cd5a"


def manifest(items):
    return "".join(sha256(items[p]).hexdigest()+"  "+p+"\n" for p in sorted(items)).encode()


def main():
    if not __debug__:
        raise RuntimeError("Checks need assertions enabled")
    file = HERE / (NAME+".zip")
    assert file.stat().st_size == 7298753
    assert sha256(file.read_bytes()).hexdigest() == DIGEST
    assert (HERE/"SHA256SUMS").read_text()==f"{DIGEST}  {file.name}\n"
    with ZipFile(file) as z:
        assert z.testzip() is None
        entries = {}
        for entry in z.infolist():
            p = PurePosixPath(entry.filename)
            assert p.parts[0]==NAME and ".." not in p.parts and str(p)==entry.filename
            key = p.relative_to(NAME).as_posix()
            assert key not in entries
            entries[key]=z.read(entry)
    assert len(entries)==955
    assert entries.pop("SHA256SUMS")==manifest(entries)
    study={p:data for p,data in entries.items() if p.startswith(STUDY)}
    assert len(study)==67 and manifest(study)==entries["verification/changed.sha256"]
    for p,data in study.items():
        assert (HERE.parent/p[len(STUDY):]).read_bytes()==data, p
    # The 119 archived inputs are pinned independently in earlier research commits.
    pins = {}
    for tag in ("members","engine","programs","sources"):
        for line in entries["new/blueprint-dec21/archive/"+tag+".sha256"].decode().splitlines():
            digest, path = line.split()
            pins[("recovered/" if tag=="members" else "")+path] = digest
    for line in entries["new/shared-boundary/modules.txt"].decode().splitlines():
        _,path,digest=line.split()
        pins[path]=digest
    assert len(pins)==119
    assert all(sha256(entries[path]).hexdigest()==h for path,h in pins.items())
    previous="0504bc0f59790fc3d7e4403e6638b57cae6dacb7"
    commits=entries["verification/commits.txt"].decode().splitlines()
    assert len(commits)==4
    for line in commits:
        head,parent,subject=line.split(' ',2)
        assert parent==previous and subject.endswith('[skip ci]')
        previous=head
    assert previous==PIN
    def lines(name):
        return [json.loads(r) for r in study[STUDY+'evidence/'+name].splitlines()]
    def binding(name,inputs,digest):
        raw=study[STUDY+'native/'+name+'.obl']
        header,body=raw.split(b'read w',1)
        body=b'read w'+body
        assert b'[' not in body
        data=['model Tree { case ['+','.join('z'+str(i) for i in range(len(inputs)))+'] }']
        for decl in header.decode().splitlines()[1:]:
            pin=decl.split()[1]
            if pin in ('zero','unit'):
                col=[int(pin=='unit')]*len(inputs)
            else:
                field,n=re.fullmatch('([a-z]+)([0-9]+)',pin).groups()
                col=[(x[field]>>int(n))&1 for x in inputs]
            data.append('read '+pin+' = ['+','.join(map(str,col))+']')
        actual=('\n'.join(data)+'\n').encode()+body
        assert sha256(actual).hexdigest()==digest
        return sha256(body).hexdigest()
    for row in study[STUDY+'peers/manifest.tsv'].decode().splitlines():
        path,digest,ref,source=row.split('\t')
        assert sha256(study[STUDY+path]).hexdigest()==digest
        assert len(ref)==40 and source.startswith('new/')
    logs=lines('native.jsonl')
    assert len(logs)==43
    accepted=0
    rejected=0
    for row in logs:
        assert row['body']==binding(row['op'],row['inputs'],row['source'])
        assert len(row['outputs'])==len(row['inputs'])
        accepted+=sum(x is not None for x in row['outputs'])
        rejected+=row['outputs'].count(None)
    assert (accepted,rejected)==(733,152)
    fixtures=json.loads(study[STUDY+'native/fixtures.json'])
    load=logs[0]
    assert load['op']=='Load'
    it=iter(zip(load['inputs'],load['outputs'],strict=True))
    bank=[]
    for f in fixtures:
        chunk=[]
        for start,a in f['leaves']:
            req,out=next(it)
            assert req==dict(mode=f['mode'],start=start,actor=a)
            chunk.append(out['out'])
        bank.append(chunk)
    children={}
    for k,row in enumerate(logs[1:10]):
        assert row['op']=='Join' and row['stage']=='forward'
        calls=iter(zip(row['inputs'],row['outputs'],strict=True))
        for f,values in zip(fixtures,bank,strict=True):
            if k>=len(f['joins']):
                continue
            i,j=f['joins'][k]
            req,res=next(calls)
            assert req==dict(mode=f['mode'],left=values[i],right=values[j])
            key=(f['mode'],res['out'])
            pair=(values[i],values[j])
            assert children.setdefault(key,pair)==pair
            values.append(res['out'])
        assert next(calls,None) is None
    parents=[(f['mode'],x[-1]) for f,x in zip(fixtures,bank,strict=True)]
    assert len(parents)==16
    for m in (0,1):
        blob=study[STUDY+f'evidence/roots{m}.bin']
        assert len(blob)==69
        bits=int.from_bytes(blob,'little')
        assert [(m,(bits>>(i*69))%2**69) for i in range(8)]==parents[8*m:8*m+8]
    todo=parents
    pairs=0
    back=iter([r for r in logs if r['stage']=='cold'])
    while todo:
        inverse=next(back)
        decoder=next(back)
        assert inverse['op']=='Split' and decoder['op']=='Open'
        assert inverse['inputs']==decoder['inputs']==[dict(mode=m,code=z) for m,z in todo]
        pending=[]
        previous=[]
        redo=[]
        for key,p,v in zip(todo,inverse['outputs'],decoder['outputs'],strict=True):
            if key not in children:
                assert p is None and v['length']==1
                continue
            l,r=children[key]
            assert p==dict(left=l,right=r)
            pending.extend([(key[0],l),(key[0],r)])
            previous.append(dict(out=key[1]))
            redo.append(dict(mode=key[0],left=l,right=r))
            pairs+=1
        if redo:
            again=next(back)
            assert again['op']=='Join' and again['inputs']==redo and again['outputs']==previous
        todo=pending
    assert next(back)['outputs']==[None]*5 and next(back,None) is None and pairs==116
    print('Verified 954 member hashes, 67 study files, 119 historical pins, 43 bound sources at',PIN)
    print('16 root packets, 116 exact ordered restorations and rejoins, 733 successes, 152 refusals')


if __name__=='__main__':
    main()
