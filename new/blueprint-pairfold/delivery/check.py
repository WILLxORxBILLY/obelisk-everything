"""Check the exact published Report 15 snapshot without extracting or invoking Git."""
from pathlib import Path, PurePosixPath
from zipfile import ZipFile
import re, json
from hashlib import sha256

HERE = Path(__file__).resolve().parent
NAME = "Obelisk-PairFold-15"
STUDY = "new/blueprint-pairfold/"
PIN = "f7cb29b157d886b607cb31ac1f23a6b4d9215549"
DIGEST = "995d68ac3bed61ea37cbac92b385bf68d36e1a7b50560208b584abbe84c1e7fd"


def manifest(items):
    return "".join(sha256(items[p]).hexdigest()+"  "+p+"\n" for p in sorted(items)).encode()


def main():
    if not __debug__:
        raise RuntimeError("Checks need assertions enabled")
    file = HERE / (NAME+".zip")
    assert file.stat().st_size == 52621799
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
    assert len(entries)==1445
    assert entries.pop("SHA256SUMS")==manifest(entries)
    study={p:data for p,data in entries.items() if p.startswith(STUDY)}
    assert len(study)==79 and manifest(study)==entries["verification/changed.sha256"]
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
    import lzma
    seen=set()
    bits=flips=0
    for log in ['native','phase','guard','collision']:
        for line in entries[STUDY+'evidence/'+log+'.log'].decode().splitlines():
            row=line.split()
            if row[0]=='Delay':
                raw=entries[STUDY+'peers/Delay.obl']
                assert len(raw)==int(row[1]) and sha256(raw).hexdigest()==row[3]
                assert len(re.findall(rb'^(prove|refute) ',raw,re.M))==int(row[2])==5
                flips+=5
                continue
            compressed=log!='collision'
            rel=STUDY+'native/'+row[0]+'.obl'+('.xz' if compressed else '')
            assert rel not in seen
            seen.add(rel)
            raw=entries[rel]
            if compressed:
                raw=lzma.decompress(raw)
                body=raw.split(b'nilp = other(axis0,axis0)\n')[1].split(b'case observed = ')[0]
                assert sha256(body).hexdigest()==row[11]
                assert body.count(b'turn(')==int(row[4]) and body.count(b'other(')==int(row[3])-int(row[4])
            size,b,h=(7,8,10) if compressed else (2,6,8)
            assert sha256(raw).hexdigest()==row[h] and len(raw)==int(row[size])
            assert len(re.findall(rb'^(prove|refute) ',raw,re.M))==int(row[b+1])
            bits+=int(row[b])
            flips+=int(row[b+1])
    assert seen=={p for p in entries if p.startswith(STUDY+'native/')}
    assert (len(seen),bits,flips)==(20,1033008,39)
    for spec,stream,n in [('ledger','tape',178644),('guard','guard',196456)]:
        ledger=json.loads(entries[STUDY+'evidence/'+spec+'.json'])
        tape=entries[STUDY+'evidence/'+stream+'.bin']
        assert len(tape)==n*5 and sha256(tape).hexdigest()==ledger['sha256']
    assert len(entries[STUDY+'evidence/load.bin'])==1696*5
    for path in ['Report-15.html','Plates-15.pdf']:
        assert entries[path]==(HERE/path).read_bytes()
    for path in ['refs','commits']:
        assert PIN in entries['verification/'+path+'.txt'].decode()
    print('Verified',len(entries),'hashes,',len(study),'study paths, 119 historical pins,',len(seen)+1,'native programs,',bits,'audit bits and',flips,'judgment controls at',PIN)
if __name__=='__main__':main()
