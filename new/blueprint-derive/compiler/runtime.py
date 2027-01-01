from tools25 import *
from geometry import section
from pathlib import Path
def emit(net,axes,plans):
    # Import the old host's Bank only. Excise every earlier controller and placement definition.
    template=(root/'pins/service.rs').read_text()
    header=template[:template.index('#[cfg(live)]')].replace('Blueprint 24.','Blueprint 25, host bank from 24.')
    s=header+template[template.index('const X:'):template.index('#[derive(Clone, Copy, Debug)]\nstruct Node')]
    s=s[:s.index('const H:')]+f'const H:[u8;5]={axes};\nconst ROWS:[u8;8]={cfg["form"]};\n'+f'const PAIRS:[(u8,u8);4]={section()};\n'+s[s.index('fn dot'): ]
    def switch(data):
        return 'match tag {'+''.join(f"'{t}'=>{data[t]}," for t in plans)+'_=>panic!()}'
    src='fn roots(tag:char)->[u8;8]{'+switch(cfg['roots'])+'}\n'
    src+='fn installation(tag:char)->[(usize,usize);5]{'+switch({t:[tuple(p) for p in m['path']] for t,m in plans.items()})+'}\n'
    s=s[:s.index('fn roots')]+src+s[s.index('fn rank'):]
    s=s[:s.index('        let wired =')]+'        let tag=self.tag; let wired = '+switch({t:m['slots'] for t,m in plans.items()})+';\n'+s[s.index('        assert_eq!(wired.map'):]
    s=s[:s.index('        assert_eq!(self.slots[9].g,')]+'''        assert_eq!(self.slots[W].g,self.slots[X].g^H[0]);
    }
'''+s[s.index('    fn unload'):]
    s=s.replace('self.open(7, 6);','self.open(X, self.coords()[0]);').replace('self.close(7, 6);','self.close(X, self.coords()[0]);')
    s=s.replace('self.slots[6].w)\n            .scalar()', 'self.slots[self.coords()[0]].w)\n            .scalar()')
    assert all(p['slots'][0]==6 for p in plans.values()) # compatible with the historical socket contract
    s+= (root/'compiler/gate.in').read_text()
    assert net['w']==6 and len(net['roots'])==47 and net['k']==10
    n=len(net['nodes'])
    s+=f'''
const KEY:[usize;4]={net["probes"]};
fn evaluate(pins:[u8;4],code:u8)->Answer {{
    let mut z=[0u8;{12+n}];
    z[1]=1; z[2..6].copy_from_slice(&pins);
    for i in 0..6 {{z[i+6]=(code>>i)&1;}}
    for (i,&(and,a,b)) in OPS.iter().enumerate(){{
        z[i+12]=if and {{ z[a as usize]&z[b as usize] }} else {{z[a as usize]^z[b as usize]}};
    }}
    Answer({net["roots"]}.map(|v:usize|z[v]))
}}
static OPS:[(bool,u16,u16);{n}]=[
'''
    s+=''.join(f'({str(op=="change").lower()},{a},{b}),\n' for op,a,b in net['nodes'])+'];'
    assert not any(x in s for x in ['controller.tsv','Program','parent','prefix_table','fn language','const DELTA','include_str!'])
    save('generated/service.rs',s)
def rust():
    with tempfile.TemporaryDirectory() as scratch:
        exe=Path(scratch)/'service'
        def build(path):
            sp.run(['rustc','--edition=2021','-O','-Dwarnings','-C','overflow-checks=yes',str(path),'-o',str(exe)],check=True)
        build(out/'generated/service.rs')
        jobs=[(t,s,x,w,h) for t,h,s,x,w in product('EU',cfg['cases'],[0,128],[0,1],[0,1])]
        feed=''.join('%s %s %s %s %s\n'%j for j in jobs)
        test=sp.run([exe],input=feed.encode(),capture_output=True,check=True)
        print(test.stderr.decode().strip())
        expected=[json.loads(l) for l in test.stdout.splitlines()]
        assert len(expected)==len(jobs)
        save('evidence/tableFree.jsonl','\n'.join(compact([job,r]) for job,r in zip(jobs,expected)))
        # After synthesis only. The unmodified B24 service loads a newly generated audit TSV.
        work=Path(scratch)/'old';work.mkdir()
        (work/'service.rs').write_bytes((root/'pins/service.rs').read_bytes())
        (work.parent/'controller.tsv').write_bytes((out/'generated/controller.tsv').read_bytes())
        build(work/'service.rs')
        traces=sp.check_output([exe,'--traces'])
        save('evidence/prior.sha256',digest(traces))
        check={(a['bank'],a['word'],a['tx'],a['w']):[a[k] for k in ('p','rel','time','installed','forward','inverse','restored')] for a in map(json.loads,traces.splitlines())}
        for (t,s,x,w,h),res in zip(jobs,expected):
            if not s:assert check[t,h,x,w]==res
        print('Matched the pinned service on',len(check),'full signed executions and',sum(len(row[4])+len(row[5]) for row in check.values()),'events')
if __name__=='__main__':
    emit(json.loads((out/'generated/circuit.json').read_text()),json.loads((out/'evidence/atlas.json').read_text())['axes'],json.loads((out/'evidence/installation.json').read_text())['paths'])
    rust()
