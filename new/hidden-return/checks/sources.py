"""Resolve historical locators and check live lane ancestry in the Git repository."""
import hashlib
import subprocess
from pathlib import Path
from zipfile import ZipFile
base='d92abba426b55635cc47e15e88d22c280556e9bf'
repo=Path.cwd().parent.parent
def git(*args):
    return subprocess.check_output(['git',*args],cwd=repo)
lanes=[
('shared','47b952b34bb8bb76587f680889c86c455485909c','4fe3fa1238b779ce1189952d8b1626b54ae260db','new/blueprint-probes/PROBES.md'),
('integration','da459b41fce5fbeec01cb71128774a1299e9723b','b26b4e40f8a383b7c37a15aa0e3d15d5782cf265','new/integration/capacity/Flow.md'),
('entropy','2bd8bfc1f09262c2d8e1c74b8cf5fb6bb34d0212','4196d5410fe2a08c924e58bcc371895f6eded6e2','new/entropy-geometric-frontier-20261228/enact/README.md'),
('beal','001d6062b96e65a5a903e5438b6f6a3e9ea1a902','3259233e29a166cc068d8f142115e262e0e11d33','new/open-exploration-20261228/beal/Memory.md'),
('fork','dbdcd1256390e8093b86835abd48675619e82fee','18e650f85c92a6f3772ca33c928bc2d7ea1838b5','new/fork-beal/README.md')]
for name,pin,tip,path in lanes:
    git('merge-base','--is-ancestor',pin,tip)
    print(name,pin,'ancestor of',tip,git('rev-parse',tip+':'+path).decode().strip(),path)
for path in ['new/blueprint-dec21/lean/Joint.lean','new/blueprint-width/lean/Checkpoint.lean']:
    assert git('rev-parse',lanes[0][1]+':'+path)==git('rev-parse',lanes[0][2]+':'+path)
    print('unchanged',path)
hist=repo/'recovery-20261228/reports'
d=repo/'5-conversations/20261223-drive-recovery-syntheses'
zpath=next(d.glob('*all-recoverable*.zip'))
for file in [*sorted((hist/'RECOVERED-THREADS.md.parts').glob('*.part')),
        hist/'Codex-verbatim-load-bearing-excerpts.md',d/'BREAKTHROUGH-READING-MAP.md',zpath]:
    loc=str(file.relative_to(repo))
    raw=file.read_bytes()
    assert raw==git('show',base+':'+loc)
    print(hashlib.sha256(raw).hexdigest(),loc)
with ZipFile(zpath) as z:
    for tag in ['b70be177','7028a478','ba071b67','2ac27e1d','3f19d65d','2f0733c7']:
        path=next(f for f in z.namelist() if tag in f)
        print(hashlib.sha256(z.read(path)).hexdigest(),path)
