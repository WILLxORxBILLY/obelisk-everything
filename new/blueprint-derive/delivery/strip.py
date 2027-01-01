"""Ablation of the prior Rust source before the compiler is even started."""
import subprocess as sp,os,sys,tempfile,shutil
from pathlib import Path
here=Path(__file__).resolve().parent.parent
def outputs(d):
    return {str(p.relative_to(d)):p.read_bytes() for top in ('generated','evidence','native')
            for p in (d/top).rglob('*') if p.is_file()}
with tempfile.TemporaryDirectory() as w:
    d=Path(w)
    shutil.copytree(here/'compiler',d/'compiler')
    shutil.copyfile(here/'contract.json',d/'contract.json')
    (d/'pins').mkdir()
    src=(here/'pins/service.rs').read_text()
    # Keep only literal seam markers for the original text splicer.
    end='#[derive(Clone, Copy, Debug)]\nstruct Node'
    src=src[:src.index(end)]+end
    for left,right in [('const H:', 'fn dot'),('fn roots','fn rank'),
                       ('        let wired =','        assert_eq!(wired.map'),
                       ('        assert_eq!(self.slots[9].g,','    fn unload')]:
        src=src[:src.index(left)]+left+' REMOVED\n'+src[src.index(right):]
    forbidden=['controller.tsv','installation(tag:','fn language','struct Program','const PAIRS',
               'const ROWS','[36, 96','[14, 13','164','fn main']
    assert all(s not in src for s in forbidden) and src.count(' REMOVED')==4
    (d/'pins/service.rs').write_text(src)
    # The independent after-run regression would expect the intentionally missing old service.
    run=d/'compiler/runtime.py'
    run.write_text(run.read_text().split('        # After synthesis only.')[0])
    assert outputs(d)=={}
    log=sp.check_output([sys.executable,'-Bu','compiler/make.py'],cwd=d,env=dict(os.environ,DEST=str(d)))
    expected=outputs(here)
    del expected['evidence/prior.sha256']
    expected.pop('evidence/build.log')
    assert outputs(d)==expected
    assert log==b''.join(line for line in (here/'evidence/build.log').read_bytes().splitlines(keepends=True)
                        if not line.startswith(b'Matched the pinned service'))
    print('Removed historical constants, named geometry, wiring, placement, program, driver and after-test before invocation.')
    print(len(expected),'outputs matched byte for byte, including all gates, the exported TSV and 704 restored executions.')
