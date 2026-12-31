"""Check the exact published Report 17 snapshot without extracting or invoking Git."""
from pathlib import Path, PurePosixPath
from zipfile import ZipFile
import re, json
from hashlib import sha256

HERE = Path(__file__).resolve().parent
NAME = "Obelisk-Resident-17"
STUDY = "new/blueprint-resident/"
PIN = "5bab5e52a567a0387c8975a3c3b890026a2d35ce"
DIGEST = "f3c39d006abae3b233d40b82e322ef57a2f07d0b0469901d56d11e25a48ced1d"


def manifest(items):
    return "".join(sha256(items[p]).hexdigest()+"  "+p+"\n" for p in sorted(items)).encode()


def main():
    if not __debug__:
        raise RuntimeError("Checks need assertions enabled")
    file = HERE / (NAME+".zip")
    assert file.stat().st_size == 1986018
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
    assert len(entries)==328
    assert entries.pop("SHA256SUMS")==manifest(entries)
    study={p:data for p,data in entries.items() if p.startswith(STUDY)}
    assert len(study)==192 and manifest(study)==entries["verification/changed.sha256"]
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
    from hashlib import sha1
    for line in entries[STUDY+'evidence/dependencies.tsv'].decode().splitlines()[1:]:
        name,h,blob,rev,path=line.split('\t')
        data=entries[path if name.startswith('../') else STUDY+name]
        assert sha256(data).hexdigest()==h
        assert sha1(b'blob '+str(len(data)).encode()+b'\0'+data).hexdigest()==blob
    for d in ['Plates-17.pdf','Report-17.html']:
        assert entries[d]==(HERE/d).read_bytes()
    assert PIN.encode() in entries['verification/refs.txt']
    assert PIN.encode() in entries['Report-17.html']
    assert entries['verification/commits.txt'].decode().splitlines()[-1].split()[0]==PIN
    assert entries[STUDY+'evidence/replay.log']==(HERE/'extracted.log').read_bytes()
    assert len(entries[STUDY+'evidence/dependencies.tsv'].splitlines())==26
    bits=flips=0
    programs=set()
    for f in ['native','survey','terminal','bus']:
        for line in entries[STUDY+'evidence/'+f+'.jsonl'].decode().splitlines():
            row=json.loads(line)
            path=STUDY+'native/'+row['name']+'.obl'
            raw=entries[path]
            assert path not in programs and sha256(raw).hexdigest()==row['source']
            assert row['bytes']==len(raw)
            assert len(re.findall(rb'^(prove|refute) ',raw,re.M))==row['flips']
            programs.add(path)
            bits+=row['observed']
            flips+=row['flips']
    assert (len(programs),bits,flips)==(115,46985,115)
    assert programs=={p for p in entries if p.startswith(STUDY+'native/') and p.endswith('.obl')}
    extra=['adversary/Panel.obl','packet/Action.obl','packet/Minimum.obl','packet/Tap.obl']
    assert sum(len(re.findall(rb'^(prove|refute) ',entries[STUDY+p],re.M)) for p in extra)==249
    assert b'364 isolated inversions.' in entries[STUDY+'evidence/replay.log']
    print('192 research files, 119 historical pins, 25 dependency receipts, 328 archive entries verified')
    print('115 resident sources, 46985 scored bits, 4 additional sources, 364 total inversions')
    print(file.name, file.stat().st_size, DIGEST)

if __name__=='__main__':
    main()
