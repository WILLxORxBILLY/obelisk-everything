"""Check the exact published Report 11 snapshot without extracting or invoking Git."""
from pathlib import Path, PurePosixPath
from zipfile import ZipFile
import re, json
from hashlib import sha256

HERE = Path(__file__).resolve().parent
NAME = "Obelisk-Literal-11"
STUDY = "new/blueprint-literal/"
PIN = "381bf6b68d39024e61f5dcd431e1ef8c8cb71967"
DIGEST = "66b63d8ec19e82f40a8204d3ffad2bd22a9bfc8c40dadfb32d48e2a25874fbda"


def manifest(items):
    return "".join(sha256(items[p]).hexdigest()+"  "+p+"\n" for p in sorted(items)).encode()


def main():
    if not __debug__:
        raise RuntimeError("Checks need assertions enabled")
    file = HERE / (NAME+".zip")
    assert file.stat().st_size == 15285432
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
    assert len(entries)==1067
    assert entries.pop("SHA256SUMS")==manifest(entries)
    study={p:data for p,data in entries.items() if p.startswith(STUDY)}
    assert len(study)==112 and manifest(study)==entries["verification/changed.sha256"]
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
    logs = entries[STUDY+"evidence/whole.log"].decode().splitlines()
    assert len(logs)==12 and sum(int(q.split()[1]) for q in logs)==9010494
    for row in logs:
        module,turns,slots,n,h=row.split()
        contents=lzma.decompress(entries[STUDY+'native/turns/'+module+'.obl.xz'])
        assert len(contents)==int(n) and sha256(contents).hexdigest()==h
        assert contents.count(b'turn(')==int(turns)+1
    assert PIN in entries['verification/refs.txt'].decode()
    assert PIN in entries['verification/commits.txt'].decode()
    for line in entries[STUDY+'peers/manifest.tsv'].decode().splitlines():
        ref,h,commit,original=line.split('\t')
        assert sha256(entries[STUDY+ref]).hexdigest()==h and len(commit)==40
    trials = json.loads(entries[STUDY+'evidence/named-replay.json'])
    assert len(bytes.fromhex(trials['packed_roots_hex']))==68
    assert len(trials['calls'])==25 and sum(len(r['inputs']) for r in trials['calls'])==199
    runs = [r for s in ['dense','stride','wide'] for r in json.loads(entries[STUDY+f'evidence/live-{s}.json'])]
    assert len(runs)==12 and sum(r['turns'] for r in runs)==13186594
    assert sum(len(r['chunks']) for r in runs)==201
    for r in runs:
        assert sum(c[1] for c in r['chunks'])==r['turns']
    print('Verified 1066 hashes, 119 historical inputs, 112 study files and 12 decompressed turn streams at',PIN)
    print('Recorded 199 named lanes, 201 chunks and 9,010,494 single-file body turns')
if __name__=='__main__':main()
