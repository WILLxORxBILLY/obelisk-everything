"""Check the exact published Report 16 snapshot without extracting or invoking Git."""
from pathlib import Path, PurePosixPath
from zipfile import ZipFile
import re, json
from hashlib import sha256

HERE = Path(__file__).resolve().parent
NAME = "Obelisk-Aperture-16"
STUDY = "new/blueprint-aperture/"
PIN = "ba702748a5f2bfaabe60e8fd16e6758dd539f331"
DIGEST = "b00f3afd34c18ed6c76e6dc7ef414e6a921c5b1f9133754b904aa3bde3d33fa9"


def manifest(items):
    return "".join(sha256(items[p]).hexdigest()+"  "+p+"\n" for p in sorted(items)).encode()


def main():
    if not __debug__:
        raise RuntimeError("Checks need assertions enabled")
    file = HERE / (NAME+".zip")
    assert file.stat().st_size == 2193606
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
    assert len(entries)==304
    assert entries.pop("SHA256SUMS")==manifest(entries)
    study={p:data for p,data in entries.items() if p.startswith(STUDY)}
    assert len(study)==164 and manifest(study)==entries["verification/changed.sha256"]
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
    for d in ['Plates-16.pdf','Report-16.html']:
        assert entries[d]==(HERE/d).read_bytes()
    assert PIN.encode() in entries['verification/refs.txt']
    assert PIN.encode() in entries['Report-16.html']
    assert entries['verification/commits.txt'].decode().splitlines()[-1].split()[0]==PIN
    assert entries[STUDY+'evidence/replay.log']==(HERE/'extracted.log').read_bytes()
    bits=flips=0
    programs=set()
    for f in ('native','feedback','controls','minimal','ordered','rack'):
        for row in entries[STUDY+'evidence/'+f+'.jsonl'].decode().splitlines():
            result=json.loads(row)
            stem=result['name']
            path=STUDY+('peers/' if stem=='Aggregate' else 'native/')+stem+'.obl'
            src=entries[path]
            assert path not in programs and sha256(src).hexdigest()==result['source']
            assert len(src)==result['bytes']
            assert len(re.findall(rb'^(prove|refute) ',src,re.M))==result['flips']
            programs.add(path)
            bits+=result['fields']
            flips+=result['flips']
    assert len(programs)==96 and bits==29774 and flips==245
    assert len([p for p in entries if p.startswith(STUDY+'native/') and p.endswith('.obl')])==95
    assert b'10 positive runs and 42 single flips.' in entries[STUDY+'audit/checks.log']
    assert b'106 runs with 287 separate judgment inversions' in entries[STUDY+'evidence/replay.log']
    print('164 research files, 119 historical pins, 21 dependency receipts, 304 archive entries verified')
    print('95 primary sources plus peer and audit, 29774 primary bits, 287 inversion receipts')
    print(file.name, file.stat().st_size, DIGEST)

if __name__=='__main__':
    main()
