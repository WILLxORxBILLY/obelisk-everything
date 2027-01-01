"""Rebuild and check the Rust gate audit without touching the engine."""
from pathlib import Path
from tempfile import TemporaryDirectory
from subprocess import run
from hashlib import sha256
import json, sys

HERE = Path(__file__).resolve().parent
PINS = HERE.parent / 'pins'

def records():
    all_seeds = json.loads((PINS/'all-seeds-shortest-replay.json').read_bytes())
    fixed = json.loads((PINS/'simultaneous-axis-replay.json').read_bytes())['simultaneous']
    for tag in ['E','U']:
        for p in all_seeds[tag]['paths']:
            assert len(p['path']) == p['turns']
            yield 'all', tag, p['seed'], p['path'], p['final']
    for r in fixed:
        yield 'ten', r['tag'], r['h'], r['ops'], r['final']

def drive():
    rows = list(records())
    inp = ''.join(' '.join(map(str,[kind, tag, seed, *[i for pair in ops for i in pair]]))+'\n'
                    for kind,tag,seed,ops,_ in rows)
    with TemporaryDirectory() as tmp:
        exe = Path(tmp)/'gate'
        run(['rustc','--edition=2021','-C','overflow-checks=yes','-O',HERE/'gate.rs','-o',exe], check=True)
        p = run([exe],input=inp.encode(),capture_output=True)
        if p.returncode:
            sys.stderr.buffer.write(p.stderr)
            raise SystemExit(p.returncode)
    expected = json.loads((PINS/'nine-role-gate-results-20270101.json').read_bytes())
    actual = list(map(json.loads,p.stdout.splitlines()))
    assert len(actual)==560 and len(rows)==280
    for n,data in enumerate(actual):
        kind,tag,seed,ops,final = rows[n//2]
        assert (kind,tag,seed,n%2)==tuple(data[x] for x in ['kind','tag','seed','mode'])
        events = data['events']
        bank = data['initial'][:]
        for k,(i,j,h,u,v,r) in enumerate(events,1):
            assert u == bank[j] and v == u^(bank[i]*h) and r==8
            bank[j]=v
            if k==len(ops) or k==len(events)-len(ops):
                assert bank==final
        assert bank==data['initial']==data['final']
        if kind=='all':
            ref=expected['all']['results'][n//2]
            assert ref['tag']==tag and ref['seed']==seed and ref['turns']==len(ops)
            target=data['target']
            ref=ref['negative' if n%2==0 else 'positive']
            assert ref==dict(target=target,initial=final[target],prep=data['prep'],order=data['order'],
                              sign=data['sign'],writes=sum(e[2] for e in events),refusals=1,ok=True)
        else:
            ref=expected['ten']['runs'][n-540]
            history=[128]+[e[4] for e in events[5:14]]
            assert ref==dict(tag=tag,h=seed,sign=data['sign'],grades=history,counts=data['counts'],
                             slots=data['slots'],success=18,refusals=1,ok=True)
    evidence=p.stderr+b'560 matching pinned routes, events verified against the supplied installed and restored banks\n'
    evidence+=('traces.jsonl SHA256 '+sha256(p.stdout).hexdigest()+'\n').encode()
    return {'traces.jsonl':p.stdout,'audit.log':evidence}

def main():
    if sys.argv[1:] not in [[],['--write']]:
        raise SystemExit('Use no argument to check, --write to rebuild.')
    out=drive()
    for name,buf in out.items():
        if sys.argv[1:]:
            (HERE/name).write_bytes(buf)
        elif (HERE/name).read_bytes()!=buf:
            raise RuntimeError('Mismatch in '+name)
    sys.stdout.buffer.write(out['audit.log'])

if __name__=='__main__':
    main()
