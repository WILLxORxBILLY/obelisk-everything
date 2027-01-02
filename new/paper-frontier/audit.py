"""Validate local artifacts, pins, all Markdown source spans and archive anchors."""
import io, re, subprocess, zipfile
from pathlib import Path
from functools import lru_cache

def git(*args):
    return subprocess.check_output(['git',*args],cwd=Path(__file__).resolve().parents[2])
pins={row.split()[0] for ledger in ('heads.txt','01/upstream.txt','02/upstream.txt','03/upstream.txt','04/upstream.txt','05/upstream.txt','05/latest.txt','06/upstream.txt','07/upstream.txt','08/upstream.txt','09/upstream.txt','10/upstream.txt','11/upstream.txt','12/upstream.txt','13/upstream.txt','14/upstream.txt','15/upstream.txt','16/upstream.txt','17/upstream.txt','18/upstream.txt','19/upstream.txt','20/upstream.txt','21/upstream.txt','22/upstream.txt','23/upstream.txt','24/upstream.txt','25/upstream.txt') for row in Path(ledger).read_text().splitlines()}
for h in pins: assert git('cat-file','-t',h)==b'commit\n'
@lru_cache(None)
def blob(h,f):
    return git('show',h+':'+f)
count=0
archives=[]
for file in Path('.').rglob('*.md'):
    for link in re.findall(r'\]\(([^)]+)\)',file.read_text()):
        if link.startswith('https://github.com/WILLxORxBILLY/obelisk-everything/'):
            h,location=link.split('/blob/')[1].split('/',1)
            assert h in pins,h
            name,_,span=location.partition('#')
            data=blob(h,name)
            if span:
                n=len(data.splitlines())
                lo,hi=(span.split('-')+[span])[:2]
                assert 1<=int(lo[1:])<=int(hi[1:])<=n,(name,span,n)
            if name.endswith('.zip'):
                archives.append(zipfile.ZipFile(io.BytesIO(data)))
            count+=1
        elif not link.startswith(('https://','#')):
            assert (file.parent/link.split('#')[0]).exists(),link
for name in re.findall(r'`((?:sources|evidence)/[^`]+)`',Path('MAP.md').read_text()):
    assert any(name in z.namelist() for z in archives),name
print(len(pins),'heads,',count,'pinned links,',len(archives),'archives')
