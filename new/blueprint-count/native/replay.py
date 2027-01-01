"""Rebuild the signed count control in fresh storage and compare all receipts."""
from pathlib import Path
import subprocess as sp, sys, tempfile
if not __debug__: raise RuntimeError('enable Python assertions')
here=Path(__file__).resolve().parent
with tempfile.TemporaryDirectory() as wd:
    w=Path(wd)
    output=sp.check_output([sys.executable,'-B',here/'packed.py','--out',w])
    assert output==(here/'run.log').read_bytes(),output
    def files(root):
        return {p.relative_to(root) for d in ('native','evidence','generated') for p in (root/d).rglob('*') if p.is_file()}
    assert files(w)==files(here)
    for p in sorted(files(w)):assert (w/p).read_bytes()==(here/p).read_bytes(),p
    print(output.decode(),end='')
    print('Matched',len(files(w)),'generated files.')
