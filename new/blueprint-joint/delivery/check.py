"""Check the exact published Report 09 snapshot without extracting or invoking Git."""
from pathlib import Path, PurePosixPath
from zipfile import ZipFile
import re, json
from hashlib import sha256

HERE = Path(__file__).resolve().parent
NAME = "Obelisk-Joint-09"
STUDY = "new/blueprint-joint/"
PIN = "211bf11e2eea7eaf7bd6438c8b3184c797f7d702"
DIGEST = "782484f965c0fff8affaf86dc3faf09f374ce4f0165ed0f81b2cc4aa9ae4f7a1"


def manifest(items):
    return "".join(sha256(items[p]).hexdigest()+"  "+p+"\n" for p in sorted(items)).encode()


def main():
    if not __debug__:
        raise RuntimeError("Checks need assertions enabled")
    file = HERE / (NAME+".zip")
    assert file.stat().st_size == 6794889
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
    assert len(entries)==888
    assert entries.pop("SHA256SUMS")==manifest(entries)
    study={p:data for p,data in entries.items() if p.startswith(STUDY)}
    assert len(study)==42 and manifest(study)==entries["verification/changed.sha256"]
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
    previous="c9dc1010889afe6a0bc97d43276c6b7e5929a6ba"
    commits=entries["verification/commits.txt"].decode().splitlines()
    assert len(commits)==3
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
        data=['model Joint { case ['+','.join('z'+str(i) for i in range(len(inputs)))+'] }']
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
    fixtures=json.loads(study[STUDY+'native/stimuli.json'])
    cut=json.loads(study[STUDY+'evidence/cut.json'])
    assert len(fixtures)==len(cut)==9
    assert b''.join(z.to_bytes(7,'little') for z in cut)==study[STUDY+'evidence/cut.bin']
    packets=[[0]*9]
    for op in ['push','pop']:
        rows=lines(op+'.jsonl')
        undo=int(op=='pop')
        assert len(rows)==10
        for i,row in enumerate(rows):
            assert row['op']==op and row['t']==(10-i if undo else i+1)
            assert len(row['inputs'])==len(row['outputs'])==13
            assert row['outputs'][9:]==[None]*4
            assert row['body']==binding('Joint',row['inputs'],row['sha'])
            d=10-i if undo else i
            returned=[]
            for lane,(_,word) in enumerate(fixtures):
                a=word[d-1 if undo else d]
                assert row['inputs'][lane]==dict(code=packets[d][lane],actor=0 if undo else a,undo=undo)
                result=row['outputs'][lane]
                assert result['actor']==a and result['depth']==d
                assert result['letter']==word[:d]+[0]*(10-d)
                assert 0<=result['code']<70964974101017809
                if undo:
                    assert packets[d][lane]-result['rest'][d-1]==result['code']
                returned.append(result['code'])
            if undo:
                assert returned==packets[d-1]
            else:
                packets.append(returned)
        assert packets[10]==cut
    print('Verified 887 hashes, 42 study files, 119 archived pins and all 20 bound programs at',PIN)
    print('All nine binary cuts and 180 exact push/pop handoffs match. 80 refused lanes.')


if __name__=='__main__':
    main()
