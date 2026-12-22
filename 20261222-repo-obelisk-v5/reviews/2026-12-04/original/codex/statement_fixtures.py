import json, subprocess, sys, tempfile
from pathlib import Path
from unittest.mock import Mock
sys.path.insert(0, 'tools')
import statements as s
template = '''import Obelisk.Meta.Compass
open Lean Obelisk.Compass

namespace Obelisk.Fixture
class Marker (α : Type u) where
  value : Nat
abbrev left : Marker Nat := ⟨1⟩
abbrev right : Marker Nat := ⟨2⟩
def read [c : Marker Nat] := c.value

namespace One
variable {ALPHA : Type LEVEL} CTX
include inst
protected theorem shared (x : ALPHA) : CLAIM := PROOF
end One
namespace Two
theorem shared : @read INSTANCE = @read INSTANCE := rfl
end Two
end Obelisk.Fixture

run_meta do
  for n in [``Obelisk.Fixture.One.shared, ``Obelisk.Fixture.Two.shared] do
    let ci ← getConstInfo n
    IO.println (← declarationRow n ci #[]).compress
'''
base=dict(ALPHA='α', LEVEL='u', CTX='[inst : Marker α]', CLAIM='x = x', PROOF='rfl', INSTANCE='left')
def compile_rows(root, updates):
    text=template
    for k,v in (base|updates).items(): text=text.replace(k,v)
    path=root/'Fixture.lean'
    path.write_text(text)
    p=subprocess.run(['lake','env','lean','--root='+str(root),str(path)],capture_output=True,text=True)
    if p.returncode: raise RuntimeError(p.stdout+p.stderr)
    rows={r['name']:r for line in p.stdout.splitlines() if line.startswith('{') for r in [json.loads(line)]}
    src=s.source_index(rows,root)
    assert len(src)==2 and len({r[2] for r in src.values()})==2, src
    assert all(r[1]=='Fixture.lean' and 'theorem shared' in text.splitlines()[r[2]-1] for r in src.values())
    return rows,src
with tempfile.TemporaryDirectory() as d:
    root=Path(d)
    rows,src=compile_rows(root,{})
    pins=Mock()
    pins.read_text.return_value=json.dumps({n:s.fingerprint(r) for n,r in rows.items()})
    assert s.check_pins(rows,src,pins)==[]
    print('distinct locations:',[(n,v[2]) for n,v in src.items()])
    print('inherited context:',rows['Obelisk.Fixture.One.shared']['signature'])
    for label,updates,expected in [
        ('proof only',{'PROOF':'by rfl'},None),
        ('binder and universe spellings',{'ALPHA':'β','LEVEL':'v','CTX':'[inst : Marker β]'},None),
        ('typeclass to ordinary implicit binder',{'CTX':'{inst : Marker α}'},'One'),
        ('section-only assumption',{'CTX':'[inst : Marker α] [extra : Inhabited α]\ninclude extra'},'One'),
        ('universe level',{'LEVEL':'(u+1)'},'One'),
        ('conclusion weakened to True',{'CLAIM':'True','PROOF':'True.intro'},'One'),
        ('instance argument to the same constant',{'INSTANCE':'right'},'Two'),
    ]:
        now,index=compile_rows(root,updates)
        errors=s.check_pins(now,index,pins)
        assert len(errors)==(0 if expected is None else 1),errors
        if expected: assert f'Obelisk.Fixture.{expected}.shared' in errors[0], errors
        if label.startswith('instance argument'):
            key='Obelisk.Fixture.Two.shared'
            assert now[key]['signature']==rows[key]['signature']
        print(label, 'detected' if errors else 'stable')
    removed=src.copy();removed.pop('Obelisk.Fixture.Two.shared')
    assert s.check_pins(rows,removed,pins)==['missing theorem Obelisk.Fixture.Two.shared']
    print('removed declaration detected')
