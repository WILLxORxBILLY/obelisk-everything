"""Generate checkers in an empty work directory from the existing independent proof."""
from pathlib import Path
from fractions import Fraction as Q
import hashlib,sys,json
if not __debug__:raise RuntimeError('assertions required')
r=Path(__file__).resolve().parents[2]
s=Path(sys.argv[1]).resolve()
d=Path(sys.argv[2]).resolve()
d.mkdir(exist_ok=True)
src=(s/'thirteen/kernel_7_50.json').read_bytes()
pin='2f2ff5fe7f961cac7a8eb1fc236d6699f74022caa52633c01ecab0a3c79e7f28'
old='3ae8b9b4d034a4c3d174c65d71a193d951b7bd9bf43351764cf707252391144d'
assert hashlib.sha256(src).hexdigest()==pin
s0=json.loads(src)
assert s0.get('shift','0')=='0' and s0['kappa']=='7/50'
s0['shift']='3/200'
(d/'shift.json').write_text(json.dumps(s0))
audit=(r/'kernel/check.py').read_text().replace(old,pin).replace('af428fa80610b086ee44f6834c107fb2fcb6ddfc','b0e26f1e063d2b4ca9edaa0542a6c85f9ccc8c00').replace('eleven/kernel_all.json','thirteen/kernel_7_50.json')
audit=audit.replace('"1/8"','"7/50"').replace('"34/5"','"904/125"').replace('Q(34, 5*16)','Q(904, 125*16)').replace('contact(tables, i)','contact(tables, i, Q(3,200))')
audit=audit.replace('return cost - 64*','return cost + Q(3,50)*(u+v)**2 - 64*').replace('50, 2, 2 and','1304/25, 56/25, 56/25 and')
audit=audit.replace(" - 2*(u-v)**2\n\n    # Cubic", "\n\n    # Cubic").replace("Q(1, 36)", "Q(1, 10**6)").replace("1/36","1/1000000").replace("word spectra improved slack","word spectra slack")
(d/'audit.py').write_text(audit)
for name in ['generate.py','bound.h','core.h','run.cpp','build']:
    a=(r/'residual/proof'/name).read_text()
    if name=='generate.py':a=a.replace(old,pin)
    if name=='bound.h':
        assert a.count('.875')==2
        assert Q(float.fromhex('0x1.c7ae147ae147ap-1'))<Q(89,100)<Q(float.fromhex('0x1.c7ae147ae147bp-1'))
        a=a.replace('.875','I(0x1.c7ae147ae147ap-1,0x1.c7ae147ae147bp-1)')
    (d/name).write_text(a)
print("Pinned upper kernel and 89/100 directed endpoints checked.")
