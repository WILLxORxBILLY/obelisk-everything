"""Additional public-object byte checks. Run in a checkout with the pinned objects."""
from pathlib import Path
import hashlib, subprocess,sys
def git(*args):return subprocess.check_output(['git',*args],cwd='../../..')
alg='b6b8257634992669a75e47aee8c1e4f0249b151d'
base='b6e358ef555eae05f25b4cc02702f653228acae9'
out=''
for r,s,paths in [(alg,'algorithm-20261223/',['ALGORITHM.md','checks/obl_eval2.py','joint-closure/LEDGER.md']),
                  (base,'new/hidden-return/24/',['REPORT-24.md','OBSTRUCTION.md','SWITCHING.md','COST.md','UNIFORM.md','MINIMAX.md','LEDGER.md','data/exact.json','data/words.csv','data/minimax.json','SHA256SUMS'])]:
    for f in paths:
        key=s+f
        blob=git('rev-parse',r+':'+key).decode().strip()
        data=git('show',blob)
        out+=f'{r} {blob} {hashlib.sha256(data).hexdigest()} {key}\n'
        if r==base:assert Path('../24',f).read_bytes()==data
        if f=='ALGORITHM.md':
            old=git('show','4e55549d9fce8b6c72efdcfde647feca1faec91a:'+key)
            def sec(b):return b.split(b'## 4.1 The protocol')[1].split(b'## 4.2')[0]
            assert sec(old)==sec(data)
        if f=='checks/obl_eval2.py':assert data==git('show','4e55549d9fce8b6c72efdcfde647feca1faec91a:'+key)
p=Path('checks/pins.tsv')
if '--emit' in sys.argv:p.write_text(out)
assert p.read_text()==out
print('14 source objects pinned. Protocol 4.1 and statement evaluator unchanged.')
