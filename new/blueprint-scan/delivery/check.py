"""Check the exact published Report 08 snapshot without extracting or invoking Git."""
from pathlib import Path, PurePosixPath
from zipfile import ZipFile
import re, json
from hashlib import sha256

HERE = Path(__file__).resolve().parent
NAME = "Obelisk-Scan-08"
STUDY = "new/blueprint-scan/"
PIN = "955d643f2fb0a939497ce750f03a17fbd5e96e8e"
DIGEST = "832f6a1856616ef01bdff2884d755a9f9d9b5128d64b29cdd4c47c8718e9c31c"


def manifest(items):
    return "".join(sha256(items[p]).hexdigest()+"  "+p+"\n" for p in sorted(items)).encode()


def main():
    if not __debug__:
        raise RuntimeError("Checks need assertions enabled")
    file = HERE / (NAME+".zip")
    assert file.stat().st_size == 6292237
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
    assert len(entries)==846
    assert entries.pop("SHA256SUMS")==manifest(entries)
    study={p:data for p,data in entries.items() if p.startswith(STUDY)}
    assert len(study)==47 and manifest(study)==entries["verification/changed.sha256"]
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
    previous="7a650b1dd9ef88da0cd58b28cefba864d8514d73"
    commits=entries["verification/commits.txt"].decode().splitlines()
    assert len(commits)==2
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
        data=['model Scan { case ['+','.join('z'+str(i) for i in range(len(inputs)))+'] }']
        for decl in header.decode().splitlines()[1:]:
            pin=decl.split()[1]
            if pin in ('zero','unit'):
                col=[int(pin=='unit')]*len(inputs)
            else:
                field,n=re.fullmatch('([a-z]+)([0-9]+)',pin).groups()
                assert name!='Pop' or field!='actor'
                col=[(x[field]>>int(n))&1 for x in inputs]
            data.append('read '+pin+' = ['+','.join(map(str,col))+']')
        actual=('\n'.join(data)+'\n').encode()+body
        assert sha256(actual).hexdigest()==digest
        return sha256(body).hexdigest()
    packet=[{'key':0,'j':0}]*6
    cut=json.loads(study[STUDY+'evidence/cut.json'])
    for op in ['push','pop']:
        ports=lines(op+'.port')
        core=lines(op+'.jsonl')
        assert len(core)==10 and len(ports)==20
        for i,row in enumerate(core):
            a,b=ports[2*i:2*i+2]
            assert a['operation']=='Load' and b['operation']=='Store'
            assert row['t']==(i+1 if op=='push' else 10-i)
            binding('Load',packet,a['source'])
            assert [v['j'] for v in packet]==[v['j'] for v in a['values']]
            assert a['values']==[{k:x[k] for k in ('row','shift','j')} for x in row['inputs'][:6]]
            assert row['body']==binding(op.title(),row['inputs'],row['sha'])
            assert row['outputs'][6:]==[None]*3
            returned=[x['pins'] for x in row['outputs'][:6]]
            binding('Store',returned,b['source'])
            packet=b['values']
            assert [v['j'] for v in packet]==[v['j'] for v in returned]
        if op=='push':
            assert packet==cut
    assert packet==[{'key':0,'j':0}]*6
    print('Verified 845 member hashes, 47 study files, 119 historical inputs, and all 60 bound programs at',PIN)

if __name__=='__main__':
    main()
