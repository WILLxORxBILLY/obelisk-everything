"""Recompile the kernel proofs from source with no local package cache."""
from pathlib import Path
from tempfile import TemporaryDirectory
from concurrent.futures import ThreadPoolExecutor
import hashlib, os, re, subprocess, sys

sys.dont_write_bytecode=True
from generate import cases,program

here=Path(__file__).resolve().parent
def compile_file(work,source,export=False):
    source=Path(source)
    args=['lean','-j2']
    if export:
        args+=['-o',str(work/(source.stem+'.olean'))]
    proc=subprocess.run([*args,str(source)],cwd=here,env={**os.environ,'LEAN_PATH':str(work)},
                        text=True,stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
    if proc.returncode:
        raise RuntimeError(proc.stdout)
    assert proc.stdout.count("'Gate.")==source.read_text().count('#print axioms ')
    for line in proc.stdout.splitlines():
        assert re.fullmatch(r"'Gate\.[a-zA-Z0-9.]*' (?:does not depend on any axioms|depends on axioms: \[(?:propext|Classical\.choice|Quot\.sound|, )*\])",line),line
    return proc.stdout

def main():
    if not __debug__:
        raise RuntimeError("Use Python with assertions enabled")
    data=list(cases())
    assert program(data).encode()==(here/'Cases.lean').read_bytes()
    print(subprocess.check_output(['lean','-v'],text=True).strip(),flush=True)
    with TemporaryDirectory(prefix='gate-lean-') as tmp:
        work=Path(tmp)
        lines=''
        for n in ['Chart','Gate','Layout','Census']:
            lines+=compile_file(work,here/(n+'.lean'),True)
        # Split on complete theorem boundaries. Preserve the text and declaration
        # order. No theorem depends on a different batch.
        before,sep,rest=program(data).partition('theorem batch')
        blocks=(sep+rest).removesuffix('end Gate\n').split('\n\n')
        assert blocks.pop()=='' and len(blocks)==56
        groups=[before+'\n\n'.join(blocks[i:i+14])+'\n\nend Gate\n' for i in range(0,56,14)]
        parts=[work/('Rows'+str(j)+'.lean') for j in range(len(groups))]
        for f,raw in zip(parts,groups):
            f.write_text(raw)
        with ThreadPoolExecutor(max_workers=4) as pool:
            for out in pool.map(lambda f:compile_file(work,f,f.stem=="Sparse"),parts+[here/'Readout.lean',here/'Sparse.lean']):
                lines+=out
        lines+=compile_file(work,here/"Bridge.lean")
        assert lines.count("'Gate.batch")==56
        if sys.argv[1:]==['--record']:
            (here/'axioms.txt').write_text(lines)
        else:
            assert not sys.argv[1:]
            assert (here/'axioms.txt').read_text()==lines
        print(len(lines.splitlines()),'Lean dependency receipts,',hashlib.sha256(lines.encode()).hexdigest())
    print('270 arbitrary and 10 designated layouts, both addressed paths per layout')
if __name__=='__main__':
    main()
