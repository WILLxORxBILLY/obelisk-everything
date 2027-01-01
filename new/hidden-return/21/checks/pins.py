"""Optional repository-only provenance audit. Never fetch or update refs."""
from pathlib import Path
from subprocess import check_output
p=Path(__file__).resolve()
def git(*args):return check_output(['git',*args],cwd=p.parents[4],text=True).strip()
rows=[line for f in ['pins.tsv'] for line in p.with_name(f).read_text().splitlines()]
for row in rows:
    rev,blob,name=row.split()
    assert len(rev)==len(blob)==40
    assert git('rev-parse',rev+'^{commit}')==rev
    assert git('rev-parse',rev+':'+name)==blob
    assert git('cat-file','-t',blob)=='blob'
print(len(rows),'source blobs verified at recorded commits')
