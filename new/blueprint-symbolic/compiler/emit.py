"""Retain the occupied bank. Drop the old evaluator and every circuit constant."""
import os,subprocess as sp,tempfile,sys
from pathlib import Path
here=Path(__file__).resolve().parent
study=here.parent
out=Path(os.getenv('DEST',study))
guard=Path(os.getenv('GUARD',study/'guard/run'))
prior=study.parent/'blueprint-derive'
source=(prior/'generated/service.rs').read_text().split('// Bank and signed section')[0]
source=source.replace('Blueprint 25','Blueprint 26')
source=source[:source.index('const H:')]+'const H:[u8;5]=AXES;\n'+source[source.index('const PAIRS:'):]
gate=(prior/'compiler/gate.in').read_text()
gate=gate[gate.index('type Edge'):]
gate=gate.replace('        let signs=',"""        if fields[1]=="?" {challenge(layout,fields.get(2).copied().unwrap_or(""));continue}
        let signs=""")
gate=gate.replace('    eprintln!("{total}', '    STAT.with(|s|eprintln!("evaluations, totals and maxima for memo cells, signed terms and branch sums {:?}",s.get()));\n    eprintln!("{total}')
s=source+''.join(p.read_text()+'\n' for p in [guard/'generated.rs',out/'generated/wire.rs',here/'processor.in',here/'harness.in'])+gate
assert not any(x in s for x in ('controller.tsv','static OPS','include_str!','const DELTA','prefix_table'))
(out/'generated/service.rs').write_text(s)
print('Processor bytes',len(s.encode()))
