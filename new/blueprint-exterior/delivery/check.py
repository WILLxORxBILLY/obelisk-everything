"""Check the exact published Report 07 snapshot without extracting or invoking Git."""
from pathlib import Path, PurePosixPath
from zipfile import ZipFile
import csv, json
from hashlib import sha256

HERE = Path(__file__).resolve().parent
NAME = "Obelisk-Exterior-07"
STUDY = "new/blueprint-exterior/"
PIN = "1dc197c9bcadaf5dc93a159288755fbfd708d427"
DIGEST = "1fa5e7666b6681057cc00a67dd90e82933eafdfac00203350a0811f4149ea22b"


def manifest(items):
    return "".join(sha256(items[p]).hexdigest()+"  "+p+"\n" for p in sorted(items)).encode()


def main():
    if not __debug__:
        raise RuntimeError("Checks need assertions enabled")
    file = HERE / (NAME+".zip")
    assert file.stat().st_size == 13098236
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
    assert len(entries)==815
    assert entries.pop("SHA256SUMS")==manifest(entries)
    study={p:data for p,data in entries.items() if p.startswith(STUDY)}
    assert len(study)==89 and manifest(study)==entries["verification/changed.sha256"]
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
    previous="d7e352f8774f4d212946f99c1a329663e626f0de"
    commits=entries["verification/commits.txt"].decode().splitlines()
    assert len(commits)==3
    for line in commits:
        head,parent,subject=line.split(' ',2)
        assert parent==previous and subject.endswith('[skip ci]')
        previous=head
    assert previous==PIN
    sources=list(csv.DictReader(entries[STUDY+'evidence/peers.tsv'].decode().splitlines(),delimiter='\t'))
    assert len(sources)==21
    for row in sources:
        b=entries['verification/peers/'+row['path']]
        assert len(b)==int(row['bytes']) and sha256(b).hexdigest()==row['sha256']
    generated={}
    for raw in entries[STUDY+'evidence/wire.jsonl'].splitlines():
        row=json.loads(raw)
        name=f"generated/live-{row['op']}{row['phase']}.obl"
        b=entries[name]
        assert len(b)==row['bytes'] and sha256(b).hexdigest()==row['source']
        assert sha256(b[b.index(b'read w'):]).hexdigest()==row['body_sha']
        generated[name]=b
    assert len(generated)==16 and set(generated)=={p for p in entries if p.startswith('generated/')}
    print("Verified ZIP, 814 file hashes and 89 source files at",PIN)


if __name__=="__main__":
    main()
