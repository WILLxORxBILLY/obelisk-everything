"""Replay recovered archived Lean sources with the pinned Mathlib environment."""
import argparse
import re
import hashlib
import json
from pathlib import Path
import subprocess
import tempfile

from kernel import deny
from lean_recovery import FORBIDDEN_COMMANDS, MATHLIB, import_names

STANDARD_AXIOMS = {'propext', 'Classical.choice', 'Quot.sound'}

def read_git(repo, *args):
    return subprocess.check_output(['git', '-C', str(repo), *args])

def git_blob(content):
    return hashlib.sha1(f'blob {len(content)}\0'.encode() + content).hexdigest()

def replay_source(repo, row):
    revision = f"{row['commit']}:{row['path']}"
    assert read_git(repo, 'rev-parse', revision).decode().strip() == row['blob']
    original = read_git(repo, 'cat-file', 'blob', row['blob'])
    assert git_blob(original) == row['blob']
    lines = original.decode().splitlines(keepends=True)
    validated_end = 0
    for edit in row['replay']['patch']:
        assert validated_end <= edit['start'] <= edit['end'] <= len(lines)
        validated_end = edit['end']
    for edit in reversed(row['replay']['patch']):
        lines[edit['start']:edit['end']] = edit['lines']
    candidate = ''.join(lines).encode()
    assert git_blob(candidate) == row['replay']['run_blob']
    assert not deny.search(candidate) and not FORBIDDEN_COMMANDS.search(candidate)
    assert import_names(candidate) == tuple(row['replay']['imports'])
    return candidate

AXIOM_REPORT = re.compile(r"^'([^']+)' (?:depends on axioms: \[([^\]]*)\]|does not depend on any axioms)$",
                          re.MULTILINE)
LEAN_NAME = re.compile(r'(?:[A-Za-z_][\w]*\.)*[A-Za-z_][\w]*')

def execute(repo, toolchain, mathlib, row, timeout):
    package_libraries = sorted((mathlib / '.lake/packages').glob('*/.lake/build/lib/lean'))
    libraries = [mathlib / '.lake/build/lib/lean', *package_libraries]
    lean_path = ':'.join('/library/' + str(path.relative_to(mathlib)) for path in libraries)
    candidate = replay_source(repo, row)
    expected = {r['name']:set(r['axioms']) for r in row['replay']['proofs']
                if LEAN_NAME.fullmatch(r['name']) and '._' not in r['name']}
    assert expected and all(ax <= STANDARD_AXIOMS for ax in expected.values())
    checks = '\nset_option pp.fullNames true\n' + ''.join(f'\n#print axioms {name}' for name in sorted(expected))+'\n'
    with tempfile.TemporaryDirectory(prefix='obelisk-direct-import-') as work_dir:
        work = Path(work_dir)
        (work / 'Case.lean').write_bytes(candidate + checks.encode())
        command = ['prlimit', f'--cpu={timeout}', '--core=0', '--fsize=134217728', '--',
                   'bwrap', '--clearenv', '--unshare-all', '--new-session', '--die-with-parent',
                   '--ro-bind', '/usr/lib', '/usr/lib', '--symlink', 'usr/lib', '/lib',
                   '--ro-bind', '/usr/lib64', '/lib64', '--ro-bind', str(toolchain), '/tool',
                   '--tmpfs', '/tmp', '--dev', '/dev', '--proc', '/proc',
                   '--ro-bind', str(work), '/job', '--chdir', '/job',
                   '--ro-bind', str(mathlib), '/library', '--setenv', 'LEAN_PATH', lean_path,
                   '--', '/tool/bin/lean', '-j1', '-s65536', '-DElab.async=false']
        options=row['replay'].get('compiler_options',[])
        assert all(re.fullmatch(r'-Dmax(?:RecDepth|Heartbeats)=[0-9]+',k) for k in options)
        command += [*options, 'Case.lean']
        process = subprocess.run(command, capture_output=True, timeout=timeout + 60)
    out = (process.stdout + process.stderr).decode(errors='replace')
    if process.returncode or 'PANIC' in out or "declaration uses 'sorry'" in out:
        raise ValueError(f"Standalone replay failed for {row['blob']}\n{out[:2000]}")
    actual = {name:set(re.split(r',\s*', a) if a else []) for name,a in AXIOM_REPORT.findall(out)}
    if any(actual.get(name) != axioms for name,axioms in expected.items()):
        raise ValueError(f"Axiom mismatch for {row['blob']}")
    return dict(blob=row['blob'], verified=sorted(expected), axiom_reports={
        name:sorted(axioms) for name,axioms in expected.items()})

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('ledger', type=Path)
    parser.add_argument('toolchain', type=Path)
    parser.add_argument('mathlib', type=Path)
    parser.add_argument('--repo', type=Path, default=Path('.'))
    parser.add_argument('--timeout', type=int)
    parser.add_argument('--blob', nargs='*')
    parser.add_argument('--output', type=Path)
    args = parser.parse_args()
    args.toolchain = args.toolchain.resolve()
    args.mathlib = args.mathlib.resolve()
    assert read_git(args.mathlib, 'rev-parse', 'HEAD').decode().strip() == MATHLIB
    version = subprocess.check_output([args.toolchain/'bin/lean', '--version'], text=True)
    assert 'version 4.36.0,' in version
    receipts = []
    errors = []
    candidates = [r for r in json.loads(args.ledger.read_bytes())['proofs'] if 'replay' in r]
    candidates.sort(key=lambda r:r['blob'])
    for row in candidates:
        if args.blob and not any(row['blob'].startswith(b) for b in args.blob):
            continue
        assert row['replay']['version'] == '4.36.0' and row['replay']['mathlib'] == MATHLIB
        try:
            seconds=args.timeout or row['replay'].get('recommended_cpu_seconds',300)
            receipt = execute(args.repo, args.toolchain, args.mathlib, row, seconds)
        except (ValueError, subprocess.TimeoutExpired, AssertionError) as error:
            errors.append(row['blob'])
            print(str(error), flush=True)
            continue
        receipts.append(receipt)
        print('PASS', receipt['blob'], len(receipt['verified']), flush=True)
        if args.output:
            args.output.write_text(json.dumps(receipts, indent=2, sort_keys=True)+'\n')
    assert receipts, 'No passing rows selected'
    print(f'PASS {len(receipts)} source variants and '
          f'{sum(len(row["verified"]) for row in receipts)} named theorem declarations')
    if errors:
        raise SystemExit('Failures: '+', '.join(errors))

if __name__ == '__main__':
    main()
