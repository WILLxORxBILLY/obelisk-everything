"""Recheck accepted compatibility ports with pinned Lean and Mathlib.

Example:
  python3 recheck_mathlib_ports.py mathlib-ports.json \
      --toolchain /path/to/lean-4.36.0-linux --mathlib /path/to/mathlib4

Use --blob to select one or more full source hashes.
"""
import argparse
import collections
import hashlib
import json
from pathlib import Path
import re
import subprocess
import tempfile

KERNEL_AXIOMS = {'propext', 'Classical.choice', 'Quot.sound'}
ACCEPTED = {'kernel-replayed','definitions-only-replayed'}


def git(*args):
    return subprocess.check_output(['git', *args])


def patched(text, diff):
    """Apply a unified diff with checked source line ranges and context."""
    if not diff:
        return text
    lines = text.splitlines(keepends=True)
    changes = diff.splitlines(keepends=True)[2:]
    out = []
    source = 0
    hunk_header = re.compile(r'^@@ -(\d+)(?:,(\d+))? \+\d+(?:,\d+)? @@')
    for change in changes:
        hunk = hunk_header.match(change)
        if hunk:
            start = int(hunk[1]) - (hunk[2] != '0')
            if start < source or start > len(lines):
                raise ValueError('Invalid diff source range')
            out.extend(lines[source:start])
            source = start
            continue
        operation, value = change[0], change[1:]
        if operation in (' ', '-'):
            if source >= len(lines) or lines[source] != value:
                raise ValueError(f'Patch context mismatch at original line {source + 1}')
            source += 1
        if operation in (' ', '+'):
            out.append(value)
    out.extend(lines[source:])
    return ''.join(out)


def digest(data):
    return hashlib.sha256(data).hexdigest()


def check_source(oid, receipt):
    if not re.fullmatch('[a-f0-9]{40}',oid):
        raise ValueError('Invalid source pin')
    raw = git('cat-file','blob',oid)
    if hashlib.sha1(f'blob {len(raw)}\0'.encode() + raw).hexdigest() != oid:
        raise ValueError('Source mismatch')
    port = patched(raw.decode(),receipt['patch'])
    if digest(port.encode()) != receipt['patched_sha256']:
        raise ValueError(f'Compatibility patch mismatch for {oid}')
    header = re.compile(r'(?m)^import Mathlib[ \t]*$')
    if len(header.findall(port)) != 1:
        raise ValueError('Expected original full Mathlib import')
    return header.sub('',port,1)


def replay(directory, driver, cases, toolchain, mathlib, timeout):
    job=directory/'job'
    job.mkdir()
    (job/'Driver.lean').write_bytes(driver)
    (job/'queue').write_text(''.join(oid+'\n' for oid in cases))
    for oid, receipt in cases.items():
        (job/oid).write_text(check_source(oid,receipt))
    paths=[*mathlib.glob('.lake/packages/*/.lake/build/lib/lean'),mathlib/'.lake/build/lib/lean']
    leanpath=':'.join('/library/'+str(path.relative_to(mathlib)) for path in paths)
    command=['prlimit','--core=0','--fsize=33554432','--','bwrap','--clearenv','--unshare-all',
        '--new-session','--die-with-parent','--ro-bind','/usr/lib','/usr/lib','--symlink','usr/lib','/lib',
        '--ro-bind','/usr/lib64','/lib64','--ro-bind',str(toolchain),'/tool','--ro-bind',str(mathlib),'/library',
        '--setenv','LEAN_PATH',leanpath,'--tmpfs','/tmp','--dev','/dev','--proc','/proc',
        '--bind',str(job),'/job','--chdir','/job','--','/tool/bin/lean','-j1','-s65536','Driver.lean']
    run=subprocess.run(command,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,
                       text=True,check=True,timeout=timeout)
    if any(indicator in run.stdout.lower() for indicator in
           ('panic', 'internal error', "declaration uses 'sorry'", 'error:')):
        raise ValueError(f'Lean emitted an unexpected diagnostic. {run.stdout[:300]}')
    checks={}
    done=set()
    oid=None
    for line in (job/'report').read_text().splitlines():
        prefix, _, payload=line.partition(' ')
        if prefix=='@F':
            oid=payload
            checks[oid]=[]
        elif prefix=='@P':
            name,(claim,axioms)=json.loads(payload)
            if set(axioms)-KERNEL_AXIOMS:
                raise ValueError('Unexpected axiom for '+name)
            checks[oid].append({'name':name,'type_sha256':digest(claim.encode()),
                               'axioms':sorted(set(axioms))})
        elif prefix=='@DONE':
            if oid is None or oid in done:
                raise ValueError('Malformed completion receipt')
            done.add(oid)
            oid=None
        else:
            raise ValueError(f'Unexpected replay event for {oid}. {payload}')
    if checks.keys()!=cases.keys() or done!=cases.keys():
        raise ValueError('Observed replay cases differ from expected cases')
    for oid,observed in checks.items():
        if sorted(observed,key=lambda row:row['name'])!=cases[oid]['declarations']:
            raise ValueError('Declaration types or axiom dependencies changed for '+oid)
    return sum(map(len,checks.values()))


def main():
    cli=argparse.ArgumentParser(description=__doc__)
    cli.add_argument('ledger',type=Path)
    cli.add_argument('--toolchain',type=Path,required=True)
    cli.add_argument('--mathlib',type=Path,required=True)
    cli.add_argument('--blob',action='append')
    cli.add_argument('--timeout',type=float,default=600)
    args=cli.parse_args()
    ledger=json.loads(args.ledger.read_text())
    toolchain=args.toolchain.resolve()
    mathlib=args.mathlib.resolve()
    if subprocess.check_output(['git','-C',mathlib,'rev-parse','HEAD'],text=True).strip()!=ledger['mathlib']:
        raise ValueError('Mathlib commit mismatch')
    actual_version=subprocess.check_output([toolchain/'bin/lean','--version'],text=True).strip()
    if actual_version!=ledger['lean_version']:
        raise ValueError('Lean release build mismatch')
    cohorts=collections.defaultdict(dict)
    for oid,receipt in ledger['cases'].items():
        if receipt['status'] in ACCEPTED and (args.blob is None or oid in args.blob):
            driver = next(a['driver'] for a in reversed(receipt['attempts'])
                          if a['status']==receipt['status'])
            cohorts[driver][oid]=receipt
    if not cohorts:
        raise ValueError('No checked compatibility ports selected')
    for driver,cases in sorted(cohorts.items()):
        content = ledger['drivers'][driver].encode()
        if digest(content)!=ledger['driver_sha256'][driver]:
            raise ValueError('Replay driver hash mismatch')
        with tempfile.TemporaryDirectory(prefix='mathlib-port-') as project:
            n=replay(Path(project),content,cases,toolchain,mathlib,args.timeout)
        print(f'{len(cases)} checked source bodies, {n} kernel declarations for {driver}')

if __name__=='__main__':
    main()
