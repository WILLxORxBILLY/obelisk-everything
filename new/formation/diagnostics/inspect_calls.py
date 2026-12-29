"""Trace evaluator dispatch and row materialization on a disposable copy only."""
from collections import Counter
from pathlib import Path
import difflib
import hashlib
import json
import os
import shlex
import shutil
import subprocess
import sys

if len(sys.argv) != 3:
    raise SystemExit('python -B inspect_calls.py SHARED_BOUNDARY_REPLAY NEW_OUTPUT')
here = Path(__file__).resolve().parent
replay, out = (Path(a).resolve() for a in sys.argv[1:])
if out.is_relative_to(replay) or out.is_relative_to(here):
    raise SystemExit('Use a fresh directory outside the replay and diagnostics.')
out.mkdir(parents=True, exist_ok=False)
ev = out / 'evidence'
ev.mkdir()
env = dict(os.environ, CARGO_TARGET_DIR=str(out / 'target'))
original = replay / 'target/debug/obelisk-lang'
rust = Path('w/fundamental/rust')
stub = Path('obelisk-v8/rust/crates/obelisk-core/src/lib.rs')
sha = lambda b: hashlib.sha256(b).hexdigest()
pin = '7028b0b0adce1579f9af535dfd9aea393ab106eae2f93f81edeb7c7b068ea726'

def require(test, description):
    if not test:
        raise RuntimeError(description)

def tree(root):
    return sha(''.join(f'{sha(p.read_bytes())}  {p.relative_to(root)}\n'
                       for p in sorted(root.rglob('*')) if p.is_file()).encode())

def note(line):
    with (ev / 'commands.log').open('a') as log:
        print(line, file=log)

def run(*args, cwd=out, log=None):
    command = list(map(str,args))
    r = subprocess.run(command, cwd=cwd, env=env, capture_output=True)
    note(f'[{cwd}] {shlex.join(command)} -> {r.returncode}')
    if log:
        (ev / log).write_bytes(r.stderr)
    require(r.returncode == 0, r.stderr.decode(errors='replace'))
    return r

require(tree(replay / 'build') == pin, 'Unexpected input tree')
note('Pinned replay build tree SHA256 ' + pin)
note('Original binary SHA256 ' + sha(original.read_bytes()))
note('CARGO_TARGET_DIR=' + env['CARGO_TARGET_DIR'])
for tool in ('cargo', 'rustc'):
    version = run(tool,'--version').stdout.decode().strip()
    note(version)
    require(' 1.90.0 ' in version, version)
note(sys.version)
copy = shutil.copytree(replay / 'build', out / 'build')
require(tree(copy) == pin, 'Unexpected scratch copy')

def trace_file(path, substitutions):
    raw = (copy / path).read_text()
    code = raw
    for key, replacement in substitutions:
        require(code.count(key) == 1, key)
        code = code.replace(key, replacement)
    with (ev / 'instrumentation.patch').open('a') as log:
        log.writelines(difflib.unified_diff(raw.splitlines(True), code.splitlines(True),
                                           'a/'+str(path), 'b/'+str(path)))
    (copy / path).write_text(code)

def after(key, msg):
    return key, key + ' eprintln!(' + msg + ');'

trace_file(rust / 'src/engine.rs', [
    after('let run_once = || -> Result<ExecutionReport, EvalError> {', '"PASS"'),
    ('let alg_opt = rt.build_alg_expr(&decl.value);',
     'eprintln!("decl {}", decl.name); let alg_opt = rt.build_alg_expr(&decl.value);'),
    *(after('DictWord::'+name+' => {', '"'+name.lower()+'"')
      for name in ('Other','Compare','Produce','Turn'))
])
trace_file(stub, [
    after('pub fn new(d: &[u64]) -> Result<Space, String> {', '"setup"'),
    after('pub fn profile(&self, coord: u64) -> u64 {', '"profile {}", coord'),
    ('|a, (_, &p)| a ^ self.d[p]', '|a, (_, &p)| { eprintln!("basis_row {}", p); a ^ self.d[p] }'),
    after('pub fn b(&self, x: u64, y: u64) -> u64 {','"b {} {}", x, y'),
])
run('cargo','build','--locked','--offline', cwd=copy/rust,log='build.log')
traced = out / 'target/debug/obelisk-lang'
note('Instrumented binary SHA256 ' + sha(traced.read_bytes()))

# Tokens are ordered callback signatures. Each tuple specifies one declaration,
# its dictionary dispatches, its Space::b arguments and its profile coordinates.
other = ('other', [], [3])
prod = ('produce', [(1,2)], [1,3])
def cmp(x,y):
    return 'compare', [(x,y)], [x]

want = {
    'Generated': dict(u=('other',[],[5]), v=('other',[],[6]), p=other,
                      gate=('produce',[(5,6)],[5,3]), pu=cmp(3,5), pv=cmp(3,6),
                      first=('produce',[(3,5)],[3,6]), second=('produce',[(3,6)],[3,5])),
    'Other': dict(p=other),
    'Produce': dict(p=prod),
    'Triangle': dict(r=('other',[],[2])),
    'Tuple': dict(slots=('',[],[]), p=other, headA=cmp(1,1), headB=cmp(2,1),
                  pA=cmp(1,3), pB=cmp(2,3)),
    'Common': dict(p=other, single=cmp(3,8),
                   expanded=('compare compare other',[(1,8),(2,8)],[1,2])),
    'Reciprocal': dict(ab=cmp(1,2), ba=cmp(2,1), shared=('other',[],[]),
                       explicit=('compare compare other',[(1,2),(2,1)],[1,2])),
    'Compound': dict(u=prod, v=('other turn',[(2,3)],[3,2,1]),
                     named=('other',[],[2]),
                     nested=('produce other turn other',[(1,2),(2,3)],[1,3,3,2,1,2]))
}
require({p.stem for p in here.glob('*.obl')} == set(want), 'Case mismatch')
summary = ['program\tdecl\tother\tcompare\tproduce\tturn\tb\tprofile\tbasis_rows']
receipts = {}
for program, declarations in want.items():
    source = here / (program + '.obl')
    base = run(original,'run',source)
    test = run(traced,'run',source,log=program+'.log')
    require(not base.stderr and base.stdout == test.stdout, program+' stdout mismatch')
    (ev / (program+'.json')).write_bytes(base.stdout)
    note(f'{program} stdout identical, SHA256 {sha(base.stdout)}')
    result = json.loads(base.stdout)['payload']
    require(result['input']['source_sha256']==sha(source.read_bytes()), program)
    receipts[program] = result['result']['values']
    setup, *passes = test.stderr.decode().split('PASS\n')
    require(setup=='setup\n' and len(passes)==2 and passes[0]==passes[1],program+' replay')
    first, *chunks = passes[0].split('decl ')
    require(not first and len(chunks)==len(declarations),program+' declarations')
    for chunk, (name, (ops, bs, profiles)) in zip(chunks, declarations.items()):
        label, *events = chunk.splitlines()
        require(name==label, chunk)
        fields = [e.split() for e in events]
        counts = Counter(e[0] for e in fields)
        actual = ' '.join(e[0] for e in fields if len(e)==1)
        args = [tuple(map(int,e[1:])) for e in fields if e[0]=='b']
        coords = [int(e[1]) for e in fields if e[0]=='profile']
        rows = [int(e[1]) for e in fields if e[0]=='basis_row']
        require((actual,args,coords)==(ops,bs,profiles), f'{program} {chunk}')
        # Every basis in these fixtures is the initial segment of the port list.
        expected = [j for x in coords for j in range(x.bit_length()) if x>>j&1]
        require(rows==expected, f'{program} {chunk}')
        summary.append('\t'.join([program, name, *(str(counts[t]) for t in
                        'other compare produce turn b profile'.split()), ','.join(map(str,rows)) or '-']))
    print(f'PASS {program} · identical stdout · two matching passes · {len(chunks)} declarations')
g=receipts['Generated']
require(g['p']==g['gate'] and g['p']['answers']==[1,1,0,0] and g['pu']==g['pv']==1 and
        g['first']==g['v'] and g['second']==g['u'],'Generated parents')
require(receipts['Other']==receipts['Produce'], 'Expected same answer')
require(receipts['Triangle']['r']==dict(kind='profile', answers=[1,0,1], coord=2,
                                     item_representatives=['b']), 'Triangle row')
require(receipts['Reciprocal']==dict(ab=1,ba=1,explicit=0,shared=0), 'Reciprocal answer')
require(receipts['Common']['single']==receipts['Common']['expanded']==0, 'Common probe')
require(receipts['Compound']['nested']==receipts['Compound']['named'], 'Compound result')
require([receipts['Tuple'][name] for name in ('headA','headB','pA','pB')]==[0,1,1,1], 'Tuple')
require(tree(replay / 'build') == pin, 'Replay sources changed')
(ev / 'per_pass.tsv').write_text('\n'.join(summary)+'\n')
print(f'PASS {len(want)} programs, {len(summary)-1} declarations per pass, original source tree unchanged')
