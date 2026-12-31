"""Check the exact published Report 14 snapshot without extracting or invoking Git."""
from pathlib import Path, PurePosixPath
from zipfile import ZipFile
import re, json
from hashlib import sha256

HERE = Path(__file__).resolve().parent
NAME = "Obelisk-Sparse-14"
STUDY = "new/blueprint-sparse/"
PIN = "88bb7833d591b8f4efd91ba8afa5201b40b8cf69"
DIGEST = "1451aed5f9f0287c7562806becdfcbcae31533f72bd87f253d3dee5fac181766"


def manifest(items):
    return "".join(sha256(items[p]).hexdigest()+"  "+p+"\n" for p in sorted(items)).encode()


def main():
    if not __debug__:
        raise RuntimeError("Checks need assertions enabled")
    file = HERE / (NAME+".zip")
    assert file.stat().st_size == 38328688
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
    assert len(entries)==1366
    assert entries.pop("SHA256SUMS")==manifest(entries)
    study={p:data for p,data in entries.items() if p.startswith(STUDY)}
    assert len(study)==75 and manifest(study)==entries["verification/changed.sha256"]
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
    for log,size,obs,h in [('cuts',1,4,6),('native',9,10,12),('extra',5,6,8),('bridge',3,4,8)]:
        for s in entries[STUDY+'evidence/'+log+'.log'].decode().splitlines():
            row=s.split()
            name=('Bridge' if log=='bridge' else '')+row[0]
            rel=STUDY+'native/'+name+'.obl'
            if log!='cuts':rel+='.xz'
            assert rel not in seen
            seen.add(rel)
            raw=entries[rel]
            if log!='cuts':raw=lzma.decompress(raw)
            assert sha256(raw).hexdigest()==row[h] and len(raw)==int(row[size])
            assert len(re.findall(rb'^(prove|refute) ',raw,re.M))==int(row[obs+1])
            bits+=int(row[obs])
            flips+=int(row[obs+1])
    assert seen=={p for p in entries if p.startswith(STUDY+'native/')}
    assert (len(seen),bits,flips)==(24,1274831,52)
    ledger=json.loads(entries[STUDY+'evidence/ledger.json'])
    tape=entries[STUDY+'evidence/tape.bin']
    assert len(tape)==56642*5 and sha256(tape).hexdigest()==ledger['sha256']
    assert len(entries[STUDY+'evidence/decoder.bin'])==35479*5
    for path in ['Report-14.html','Plates-14.pdf']:
        assert entries[path]==(HERE/path).read_bytes()
    for path in ['refs','commits']:
        assert PIN in entries['verification/'+path+'.txt'].decode()
    print('Verified',len(entries),'hashes,',len(study),'study paths, 119 historical pins,',len(seen),'native programs,',bits,'audit bits and',flips,'judgment controls at',PIN)
if __name__=='__main__':main()
