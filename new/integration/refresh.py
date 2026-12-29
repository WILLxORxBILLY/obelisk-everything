"""Append a verified observation. Never merge, checkout, push or edit another ref."""
from pathlib import Path
import subprocess as sp

def git(*args):
    return sp.check_output(['git',*args],text=True)

folder=Path(__file__).resolve().with_name('pins')
previous=sorted(folder.glob('*.tsv'))[-1]
for attempt in range(3):
    git('fetch','--all')
    snapshot=git('ls-remote','--heads','origin')
    now={b.removeprefix('refs/heads/'):a for a,b in
         (line.split() for line in snapshot.splitlines())}
    if all(git('rev-parse','refs/remotes/origin/'+name).strip()==sha for name,sha in now.items()):
        break
else:
    raise RuntimeError('tips moved during verification')
old={b.removeprefix('refs/heads/'):a for a,b in
     (line.split() for line in previous.read_text().splitlines())}
for name in sorted(old.keys() | now.keys()):
    if old.get(name)!=now.get(name):
        print(name,old.get(name),'->',now.get(name))
        if name in now and name in old:
            print(git('log','--oneline',old[name]+'..'+now[name]))
if snapshot!=previous.read_text():
    previous=folder/f'{int(previous.stem)+1:02}.tsv'
    with previous.open('x') as out:
        out.write(snapshot)
print(len(now),'matching remote tips',previous.name)
