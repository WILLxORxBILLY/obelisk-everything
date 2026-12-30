"""Bind exact files and recovery extracts to their Git objects. Read only."""
from hashlib import sha256
from io import BytesIO
from pathlib import Path
from subprocess import check_output
from zipfile import ZipFile
import re

base = 'b0de0b38fefa7b949dbc8d0e0cb9f165fcc64f47'
root = Path(__file__).resolve().parents[3]
def git(*args):
    return check_output(['git',*args], cwd=root)

def read(path):
    data = git('show',base+':'+path)
    print(sha256(data).hexdigest(),len(data),path)
    return data

print('base',base)
reports = 'recovery-20261228/reports/'
for name in ['Codex-Atlas-Beal-pass.md','BREAKTHROUGH-READING-MAP.md',
             'HOW-THE-BREAKTHROUGHS-BECAME-POSSIBLE.md','THE-OPERATIONAL-SPINE.md']:
    read(reports+name)
parts = git('ls-tree','-r','--name-only',base,'--',reports+'RECOVERED-THREADS.md.parts').decode().splitlines()
raw = b''.join(map(read, parts))
print('joined',sha256(raw).hexdigest(),len(raw))
for tid in (b'T01', b'T05'):
    start = raw.index(b'# '+tid+b' ')
    end = raw.find(b'\n# T0',start)
    block = raw[start:end if end!=-1 else None]
    heads = re.findall(rb'^## (T\d+-B\d+)',block,re.M)
    print(tid.decode(),len(heads),'blocks starting line',1+raw[:start].count(b'\n'),
          sha256(block).hexdigest())
source = '4-outside-problems/20261222-repo-obelisk-research-20261220/'
orig = read(source+'conversation/Reductions.md')
chapter = source+'obelisk-reductions-20261220/'
for row in read(chapter+'manifest.sha256').decode().splitlines():
    expected,name = row.split()
    assert sha256(read(chapter+name)).hexdigest()==expected
print('chapter manifest verified')
core = '2-core-and-proofs/20261222-repo-obelisk-'
read(core+'v7-ship/papers/parity-wyner/parity-wyner.tex')
for module in ('ParityModel','ParityFit','ParityWyner','ParityWynerTangent','Solution'):
    read(core+'palomar/parity-wyner/'+module+'.lean')
read(source+'local-paper-packages-2026-12-19/paper-03-fermionic-multi-entropy/main.tex')
archive = '5-conversations/20261223-drive-recovery-syntheses/Codex-Obelisk-all-recoverable-breakthrough-passages-20261222.zip'
with ZipFile(BytesIO(read(archive))) as z:
    for code in '1fd2eff2 8ca3378b b70be177 daa364c7 94b00986 81592c0c 70837444 8414feee'.split():
        name, = [n for n in z.namelist() if n.startswith('sources/SRC-'+code)]
        data = z.read(name)
        print(sha256(data).hexdigest(),len(data),name)
        if code=='1fd2eff2':
            pos = orig.index(data.strip())
            print('Entry 10 body exact in Reductions.md at byte offset',pos,
                  'after trimming exterior whitespace')
