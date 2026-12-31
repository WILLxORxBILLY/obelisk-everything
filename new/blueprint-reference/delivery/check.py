"""Check the exact published Report 13 snapshot without extracting or invoking Git."""
from pathlib import Path, PurePosixPath
from zipfile import ZipFile
import re, json
from hashlib import sha256

HERE = Path(__file__).resolve().parent
NAME = "Obelisk-Reference-13"
STUDY = "new/blueprint-reference/"
PIN = "a27a1b2a03f60c20ffbf95edc311540a1fda36bc"
DIGEST = "da1576e39f08ef77cc5a53349a34cc4e785304f83b2169c94f8acd7a1ff362ee"


def manifest(items):
    return "".join(sha256(items[p]).hexdigest()+"  "+p+"\n" for p in sorted(items)).encode()


def main():
    if not __debug__:
        raise RuntimeError("Checks need assertions enabled")
    file = HERE / (NAME+".zip")
    assert file.stat().st_size == 31729765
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
    assert len(entries)==1289
    assert entries.pop("SHA256SUMS")==manifest(entries)
    study={p:data for p,data in entries.items() if p.startswith(STUDY)}
    assert len(study)==107 and manifest(study)==entries["verification/changed.sha256"]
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
    totals=[0,0,0]
    core=set()
    for row in entries[STUDY+'evidence/native.log'].decode().splitlines():
        name,p,a,b,c,bank,n,lines,bits,h,body,schedule,audit=row.split()
        assert name not in seen
        seen.add(name)
        raw=lzma.decompress(entries[STUDY+'native/'+name+'.obl.xz'])
        assert len(raw)==int(n) and sha256(raw).hexdigest()==h
        assert sha256(raw.split(b'}\n',1)[1]).hexdigest()==body
        assert sha256(raw.split(b'wired = ',1)[1]).hexdigest()==schedule
        assert raw.count(b'\n')==int(lines)
        core.add(schedule)
        totals=[a+int(b) for a,b in zip(totals,[raw.count(b'turn('),raw.count(b'other('),bits])]
    assert len(core)==1 and len(seen)==6 and totals==[5010408,166806,1180320]
    assert set(study)=={STUDY+p.relative_to(HERE.parent).as_posix() for p in HERE.parent.rglob('*')
       if p.is_file() and HERE not in p.parents and '__pycache__' not in p.parts and '.git' not in p.parts}
    for line in entries[STUDY+'peers/manifest.tsv'].decode().splitlines():
        ref,h,commit,original=line.split('\t')
        assert sha256(entries[STUDY+ref]).hexdigest()==h and len(commit)==40
    assert entries['Report-13.html']==(HERE/'Report-13.html').read_bytes()
    assert PIN in entries['verification/refs.txt'].decode()
    assert PIN in entries['verification/commits.txt'].decode()
    print('Verified',len(entries),'hashes,',len(study),'study paths, 119 historical inputs and',len(seen),'decompressed runs at',PIN)
    print('Issued turns, sums and checked bits',*totals)
if __name__=='__main__':main()
