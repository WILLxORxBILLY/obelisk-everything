"""Check the exact published Report 12 snapshot without extracting or invoking Git."""
from pathlib import Path, PurePosixPath
from zipfile import ZipFile
import re, json
from hashlib import sha256

HERE = Path(__file__).resolve().parent
NAME = "Obelisk-Contact-12"
STUDY = "new/blueprint-contact/"
PIN = "6ccd813eb10274f8cf053090cd6703ded797b65e"
DIGEST = "195435fba45c820e9bc1df338d5fa7977d5e5869385615a2666df1e9d5261e56"


def manifest(items):
    return "".join(sha256(items[p]).hexdigest()+"  "+p+"\n" for p in sorted(items)).encode()


def main():
    if not __debug__:
        raise RuntimeError("Checks need assertions enabled")
    file = HERE / (NAME+".zip")
    assert file.stat().st_size == 26086759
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
    assert len(entries)==1182
    assert entries.pop("SHA256SUMS")==manifest(entries)
    study={p:data for p,data in entries.items() if p.startswith(STUDY)}
    assert len(study)==114 and manifest(study)==entries["verification/changed.sha256"]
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
    for log in ['live','couple','echo','small','compact']:
        for row in entries[STUDY+'evidence/'+log+'.log'].decode().splitlines():
            name,law,chart,t,s,lines,n,bits,h,body,outputs,stages=row.split()
            assert name not in seen
            seen.add(name)
            raw=lzma.decompress(entries[STUDY+'native/live/'+name+'.obl.xz'])
            assert len(raw)==int(n) and sha256(raw).hexdigest()==h
            assert sha256(raw.split(b'}\n',1)[1]).hexdigest()==body
            assert raw.count(b'turn(')==int(t) and raw.count(b'other(')==int(s)
            assert [sum(a[k] for a in json.loads(stages)) for k in (1,2)]==[int(t),int(s)]
            totals=[a+int(b) for a,b in zip(totals,[t,s,bits])]
    assert len(seen)==24 and totals==[13848652,31086,2151984]
    for line in entries[STUDY+'peers/manifest.tsv'].decode().splitlines():
        ref,h,commit,original=line.split('\t')
        assert sha256(entries[STUDY+ref]).hexdigest()==h and len(commit)==40
    assert entries['Report-12.html']==(HERE/'Report-12.html').read_bytes()
    assert PIN in entries['verification/refs.txt'].decode()
    assert PIN in entries['verification/commits.txt'].decode()
    print('Verified',len(entries),'hashes,',len(study),'study paths, 119 historical inputs and',len(seen),'decompressed runs at',PIN)
    print('Issued turns, sums and checked bits',*totals)
if __name__=='__main__':main()
