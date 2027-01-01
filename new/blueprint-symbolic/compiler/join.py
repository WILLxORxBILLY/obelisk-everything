"""Command-line two-sided composition. The compact descriptor is the only program input to reuse."""
import json,sys,os
from pathlib import Path
from domain import Language
root=Path(__file__).resolve().parents[1]
g=json.loads((Path(os.getenv('GUARD',root/'guard/run'))/'export.json').read_text())
assert g['GRAM']==[[int(i!=j) for i in range(5)] for j in range(5)] and not g['P'][4]
L=Language(g['P'][:4],[2]*4,[4])
def read(w):
    digits=['ABCDE'.index(i) if i!='E' else -1 for i in w]
    return L.normalized(L.scan(digits))
def show(v):
    if v is None:return 'denied in all contexts'
    return dict(paid=v.f,mask=[a+2*b for a,b,c in v.w],offsets=v.marks,sign=v.sign,witness=L.witness(v))
def test(a,b,c):
    x,y,z=map(read,(a,b,c))
    k=L.joined(x,y)
    assert k==read(a+b)
    return dict(inputs=[a,b,c],left=show(x),right=show(y),joined=show(k),alternative=show(z),
        same_signed=k==z,differing_start=L.distinguish(k,z),same_legal=L.distinguish(k,z,False) is None)
if __name__=='__main__':
    args=sys.argv[1:]
    cases=[args] if args else [('AA','CB','CBAA'),('ABC','AEBDDC','CBAAEBDDC'),('A','ACC','EE'),('AB','C','CBA'),('','B','D'),('AB','B','ADB'),('ABA','B','ABAB')]
    for row in cases:print(json.dumps(test(*row),sort_keys=True,separators=(',',':')))
