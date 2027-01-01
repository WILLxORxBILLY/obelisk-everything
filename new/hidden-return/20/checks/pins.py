"""Optional repository-only provenance audit. Never fetch or update refs."""
from pathlib import Path
from subprocess import check_output
p=Path(__file__).resolve()
def git(*args):return check_output(['git',*args],cwd=p.parents[4],text=True).strip()
rows=[line for f in ['sources.log','extension.log'] for line in p.with_name(f).read_text().splitlines()]
for row in rows:
    rev,blob,name=row.split()
    assert len(rev)==len(blob)==40
    assert git('rev-parse',rev+'^{commit}')==rev
    assert git('rev-parse',rev+':'+name)==blob
    assert git('cat-file','-t',blob)=='blob'
print(len(rows),'source blobs verified at recorded commits')
for src in (p.parents[1]/"source").rglob("*"):
    if not src.is_file():continue
    matches={row.split()[1] for row in rows if row.endswith('/'+src.name)}
    assert matches=={git('hash-object',str(src))}
print('Every included peer input matches its upstream blob')
