"""Instrument gate entries outside the service, replay the identical 704 outputs."""
from pathlib import Path
import json,os,sys,subprocess as sp,tempfile
s=Path(__file__).resolve().parents[1]
d=Path(os.getenv('DEST',s))
src=(d/'generated/service.rs').read_text()
ref=json.loads((Path(os.getenv('GUARD',s/'guard/run'))/'cost.json').read_text())
jobs=[json.loads(l)[0] for l in (s.parent/'blueprint-derive/evidence/tableFree.jsonl').read_text().splitlines()]
exeInput=''.join(' '.join(map(str,j))+'\n' for j in jobs).encode()
assert len(jobs)==704
def mark(txt,name,index):
    assert txt.count('fn '+name+'(')==1
    t=txt.index('{',txt.index('fn '+name+'('))+1
    return txt[:t]+f'probe({index});'+txt[t:]
labels=['admissions','trap','evaluate','exact','mass','count','forward','backward','wire','mul','bit','twist']
z=src
for i,n in enumerate(labels):z=mark(z,n,i)
z+=r'''
thread_local! {static PROBES:std::cell::Cell<[u64;12]>=const {std::cell::Cell::new([0;12])};}
fn probe(i:usize){PROBES.with(|s|{let mut v=s.get();v[i]+=1;s.set(v)})}
'''
z=z.replace('    STAT.with(|s|eprintln!', '    PROBES.with(|s|eprintln!("{:?}",s.get()));\n    STAT.with(|s|eprintln!')
with tempfile.TemporaryDirectory() as t:
    def run(code):
        q=Path(t)/'service.rs';q.write_text(code)
        sp.run(['rustc','-Dwarnings','--edition=2021','-C','overflow-checks=yes','-O',q,'-o',q.with_suffix('')],check=True)
        return sp.run([q.with_suffix('')],input=exeInput,capture_output=True,check=True)
    a=run(src);b=run(z)
    assert a.stdout==b.stdout and b.stderr.split(b'\n',1)[1]==a.stderr
    counts=dict(zip(labels,json.loads(b.stderr.splitlines()[0])))
    assert counts['evaluate']==41*len(jobs) and not counts['wire']
    print('Whole driver, 704 runs, counters do not alter output.')
    print(counts)
    for name in ('change','other'):
        x=sum(counts[k]*ref[k][name] for k in ref)
        print(name,'on emitted Boolean admission/trap portions',x,'vs 25 control evaluator',counts['evaluate']*(1163 if name=='change' else 1917))
