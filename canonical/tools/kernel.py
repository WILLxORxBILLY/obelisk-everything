"""Independent instrumented Lean 4.15 pass, Linux with bubblewrap. No project imports."""
import argparse, collections, concurrent.futures, gzip, hashlib, json, os, re, subprocess
from pathlib import Path
from intake import PINS, compressed, git, dump
from replay import WORK

# The module is instrumented. A successful result concerns this environment.
TRACE=b"""
open Lean Elab Command in
run_cmd do
  let env \xe2\x86\x90 getEnv
  for (n, ci) in env.constants.map\xe2\x82\x82.toList do
    if let .thmInfo _ := ci then
      let ax \xe2\x86\x90 Lean.collectAxioms n
      let used := ci.getUsedConstantsAsSet.toList.filter (fun k => env.constants.map\xe2\x82\x82.contains k)
      IO.println s!"@proof {n} {ax} {used}"
  IO.println "@complete"
"""
deny=re.compile(rb'\b(?:sorry|admit|axiom|unsafe|extern|native_decide|implemented_by|run_cmd|run_tac|run_meta|elab|macro|syntax|initialize|builtin_initialize|IO|System|MetaM|eval|load_dynlib|include_str|sorryAx)\b|#(?:eval|run|exit)')
imp=re.compile(rb'(?m)^\s*(?:(?:public|meta)\s+)*import\s+([^\n]+)')
allowed={b'propext':1,b'Classical.choice':2,b'Quot.sound':4}

def opaque(name):
    return hashlib.sha256(name).hexdigest()[:32]

def replay(task):
    oid,tool,cache=task
    dest=cache/oid
    if dest.exists():
        return json.loads(dest.read_bytes())
    src=git('--no-lazy-fetch','cat-file','blob',oid)
    if any(x.split(b'.')[0] not in (b'Init',b'Lean',b'Std') for line in imp.findall(src)
           for x in line.split(b'--')[0].split()):
        return [oid,'imports',[]]
    if deny.search(src) or len(src)>500000:
        return [oid,'review',[]]
    if not re.search(rb'\b(?:theorem|lemma|example)\b',src):
        return [oid,'other',[]]
    command=['prlimit','--cpu=45','--core=0','--as=6442450944','--',
        'bwrap','--clearenv','--unshare-all','--new-session','--die-with-parent',
        '--ro-bind','/usr/lib','/usr/lib','--symlink','usr/lib','/lib',
        '--ro-bind','/usr/lib64','/lib64','--ro-bind',str(tool),'/tool',
        '--tmpfs','/tmp','--dev','/dev','--proc','/proc','--chdir','/tmp',
        '--','/tool/bin/lean','-j1','--stdin']
    proofs=[]
    try:
        r=subprocess.run(command,input=b'import Lean\n'+src+TRACE,capture_output=True,timeout=120)
        if r.returncode==0 and b'@complete' in r.stdout.splitlines() and b'declaration uses \'sorry\'' not in r.stdout:
            for line in r.stdout.splitlines():
                if not line.startswith(b'@proof '):
                    continue
                m=re.fullmatch(rb'@proof (.+?) #\[([^\]]*)\] \[(.*)\]',line)
                if not m:
                    return [oid,'trace-format',[]]
                axioms=set(m[2].split(b', '))-{b''}
                mask=sum(allowed.get(a,0) for a in axioms)+(8 if axioms-allowed.keys() else 0)
                proofs.append([opaque(m[1]),mask,[opaque(x) for x in m[3].split(b', ') if x]])
            status='checked' if proofs else 'empty'
        else:
            status='limit' if r.returncode<0 else 'failed'
            if b'bwrap:' in r.stderr or b'failed to create' in r.stderr:
                raise RuntimeError(r.stderr[:150])
    except subprocess.TimeoutExpired:
        status='limit'
    record=[oid,status,proofs]
    tmp=dest.with_suffix('.tmp')
    tmp.write_text(json.dumps(record))
    tmp.replace(dest)
    return record

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('toolchain',type=Path)
    parser.add_argument('registry',type=Path,nargs='?',default=PINS)
    parser.add_argument('--jobs',type=int,default=3)
    args=parser.parse_args()
    tool=args.toolchain.resolve()
    if b'4.15.0,' not in subprocess.check_output([tool/'bin/lean','--version']):
        raise SystemExit('Use Lean 4.15.0')
    root=args.registry
    cache=WORK/('lean-'+hashlib.sha256(Path(__file__).read_bytes()).hexdigest())
    cache.mkdir(mode=0o700,exist_ok=True,parents=True)
    counts=collections.Counter()
    axioms=collections.Counter()
    with gzip.open(root/'anchors.tsv.gz','rt') as src:
        ids=[line.split('\t')[0] for line in src if '\tlean\tsource\t' in line]
    def rows():
        with concurrent.futures.ThreadPoolExecutor(args.jobs) as pool:
            for i,(oid,status,proofs) in enumerate(pool.map(replay,[(o,tool,cache) for o in ids]),1):
                counts[status]+=1
                axioms.update(mask for name,mask,used in proofs)
                if i%250==0:
                    print(i,counts,axioms,flush=True)
                yield [oid,status,json.dumps(proofs,separators=(',',':'))]
    digest=compressed(root/'kernel.tsv.gz',rows())
    info=dict(sha256=digest,files=counts,axiom_masks=axioms,scope='Lean 4.15.0 with import Lean and appended report')
    dump(root/'kernel.json',info)
    print(info)

if __name__=='__main__':
    main()
