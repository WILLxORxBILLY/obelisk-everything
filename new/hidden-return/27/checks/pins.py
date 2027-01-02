"""Additional public-object byte checks. Run in a checkout with the pinned objects."""
from pathlib import Path
import hashlib, subprocess,sys
def git(*args):return subprocess.check_output(['git',*args],cwd='../../..')
alg='0aba421ca3405ee0acfa2166b32ffde287c597e0'
base='25719260062d8e5ae5cfd372145b157146d8647f'
out=''
for r,s,paths in [(alg,'algorithm-20261223/',['ALGORITHM.md','checks/obl_eval2.py','joint-closure/LEDGER.md']),
                  (base,'new/hidden-return/26/',['REPORT-26.md','EXTRACTION.md','SYNTHESIS.md','OBSTRUCTIONS.md','AUDIT.md','LEDGER.md','data/results.json','atlas/index.html','SHA256SUMS'])]:
    for f in paths:
        key=s+f
        blob=git('rev-parse',r+':'+key).decode().strip()
        data=git('show',blob)
        out+=f'{r} {blob} {hashlib.sha256(data).hexdigest()} {key}\n'
        if r==base:assert Path('../26',f).read_bytes()==data
        if f=='ALGORITHM.md':
            old=git('show','4e55549d9fce8b6c72efdcfde647feca1faec91a:'+key)
            def sec(b):return b.split(b'## 4.1 The protocol')[1].split(b'## 4.2')[0]
            assert sec(old)==sec(data)
        if f=='checks/obl_eval2.py':assert data==git('show','4e55549d9fce8b6c72efdcfde647feca1faec91a:'+key)
p=Path('checks/pins.tsv')
if '--emit' in sys.argv:p.write_text(out)
assert p.read_text()==out
print('12 source objects pinned. Protocol 4.1 and statement evaluator unchanged.')
