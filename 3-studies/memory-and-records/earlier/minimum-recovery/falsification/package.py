"""Build the review bundle from the local research tree after a clean replay."""
from hashlib import sha256
from pathlib import Path
from zipfile import ZipFile, ZIP_DEFLATED
import re

here = Path(__file__).resolve().parent
root = here.parents[1]
dest = root / 'Obelisk-Falsification.zip'
files = set()
def include(folder, *patterns):
    for pattern in patterns:
        files.update(p for p in folder.glob(pattern) if p.is_file())

include(root, 'one-law/Other.lean', 'one-law/README.md', 'otherness/Otherness.lean',
        'otherness/Rules.lean', 'forcing/*.lean', 'forcing/README.md',
        'gravity-record-pulse/PulseEntropy.lean')
for folder in ['otherness','from-otherness','tie','entropy','reverse','focusing','geometry']:
    include(here.parent/folder, '*.lean', '*.md', '*.py', '*.txt', '*.log', '*.sh')
include(here, '*.lean', '*.md', '*.py', '*.tsv', '*.sh', 'reviews/*.md',
        'evidence/replay.log', 'evidence/controls.txt', 'evidence/tidal.txt', 'evidence/clock.txt')
expected = [f'{i:02d}.md' for i in range(1,37)]
assert sorted(p.name for p in (here/'reviews').glob('*.md')) == expected
assert all((here/'reviews'/x).stat().st_size > 300 for x in expected)
assert re.findall(r'\(reviews/(\d+.md)\)',(here/'INDEX.md').read_text()) == expected
log = (here/'evidence/replay.log').read_text()
mods = re.findall('^Checking (.+)$',log,re.MULTILINE)
assert len(mods)==len(set(mods))==39 and log.rstrip().endswith('Replay complete')
assert not re.search('sorryAx|error:|warning:',log)
assert sorted(mods) == sorted(p.stem for p in files if p.suffix=='.lean')
contents = {str(p.relative_to(root)):p.read_bytes() for p in sorted(files)}
contents['START.md'] = b'# Obelisk falsification audit\n\n[Read the findings and reproduction instructions](minimum-recovery/falsification/README.md) or [open the 36 reviews](minimum-recovery/falsification/INDEX.md). The compiled v6 checkout remains external. The included earlier study notes link to other parts of the original workspace.\n'
contents['SHA256SUMS'] = ''.join(f'{sha256(data).hexdigest()}  {name}\n' for name,data in contents.items()).encode()
with ZipFile(dest,'w',compression=ZIP_DEFLATED) as z:
    for name,data in contents.items():
        z.writestr(name,data)
with ZipFile(dest) as z:
    assert z.testzip() is None
    for line in z.read('SHA256SUMS').decode().splitlines():
        digest,name=line.split('  ',1)
        assert sha256(z.read(name)).hexdigest()==digest
print(len(expected),'reports,',len(mods),'Lean modules,',len(contents),'files including manifest.')
print(dest,sha256(dest.read_bytes()).hexdigest())
