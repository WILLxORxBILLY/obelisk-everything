"""Rechecks the Lean proofs that the joint audit (joint-audit-20270101/AUDIT.md) leans on. Own script, Python 3.
Usage: python3 -I tools/joint_lean_replay.py LEAN_BINARY SCRATCH_DIR  (run from the repository root; Lean 4.15.0)
Each set is taken by `git show <commit>:<path>` from a pinned commit into its own new folder under SCRATCH_DIR, screened
(no #eval, run_cmd, initialize, IO, System, Process, sorry, native_decide, implemented_by, extern or axiom declarations
outside comments is allowed), compiled in import order, and every theorem's axioms are printed with #print axioms."""
import subprocess, sys, os, re, hashlib, shutil
LEAN, SCR = sys.argv[1], sys.argv[2]
SETS = [
 ('cross-comparison law (peer lane claude/charming-lamport-jwhw0a)', '6bfc7905ea0c021cd583b76cda372acee4842eb2', 'beal-pickup-20261223/lean/',
  ['ReplacementRetrieval'], ['ReplacementRetrieval.cross_law', 'ReplacementRetrieval.all_one_opposite', 'ReplacementRetrieval.all_zero_equal']),
 ('ratio never grows (framework lane, Dec 27, Codex base)', 'd92abba426b55635cc47e15e88d22c280556e9bf', 'framework-20261223/checks/pending/',
  ['Settle'], ['Settle.never_grows', 'Settle.never_grows_with_start', 'Settle.three_rounds_shrink', 'Settle.gap_closes']),
 ('wall and cone (Correspondences 09)', 'b09fba2571efaa3c7c5f9cdf3f22aeb63056a72b', 'new/correspondences/09/',
  ['Wall'], ['Cone.rectangle', 'Cone.force', 'Cone.closed', 'Cone.recover', 'Cone.graph']),
 ('no evidence forces a next act (framework step 274)', 'ff000d232efd65d1eb563ba42b942aee534fb24b', 'framework-20261223/checks/',
  ['Worlds', 'Past', 'Flight', 'Count', 'Audit44', 'Happen'], ['Happen.no_evidence_forces_a_next', 'Happen.not_even_a_first', 'Happen.forced_is_past', 'Happen.going_on_is_all', 'Happen.all_is_going_on']),
]
BAD = re.compile(r'#eval|run_cmd|\binitialize\b|\bIO\.|\bSystem\.|\bProcess\b|\bsorry\b|native_decide|implemented_by|@\[extern|^\s*axiom\s', re.M)
def strip_comments(t):
    t = re.sub(r'/-.*?-/', '', t, flags=re.S)
    return re.sub(r'--[^\n]*', '', t)
def theorems(path):
    out, stack = [], []
    for line in open(path, encoding='utf8'):
        s = line.strip()
        m = re.match(r'namespace\s+(\S+)', s)
        if m: stack.append(('ns', m.group(1))); continue
        if s == 'section' or s.startswith('section '): stack.append(('sec', '')); continue
        if re.match(r'end(\s+\S+)?$', s) and stack: stack.pop(); continue
        m = re.match(r'(?:private\s+|protected\s+)?(?:theorem|lemma)\s+([^\s:({\[]+)', s)
        if m:
            ns = '.'.join(n for k, n in stack if k == 'ns'); out.append((ns + '.' if ns else '') + m.group(1))
    return out
ok = True
print('Lean binary: %s' % subprocess.run([LEAN, '--version'], capture_output=True, text=True).stdout.strip())
for name, commit, base, mods, key in SETS:
    d = os.path.join(SCR, re.sub(r'\W+', '-', name)[:40]); shutil.rmtree(d, ignore_errors=True); os.makedirs(d)
    print('\n== %s\n   commit %s, folder %s' % (name, commit, base))
    allthm = []
    for m in mods:
        src = subprocess.run(['git', 'show', '%s:%s%s.lean' % (commit, base, m)], capture_output=True, check=True).stdout
        open(os.path.join(d, m + '.lean'), 'wb').write(src)
        bad = BAD.findall(strip_comments(src.decode('utf8')))
        print('   %s.lean  sha256 %s  %d lines  screen: %s' % (m, hashlib.sha256(src).hexdigest(), src.count(b'\n'), 'clean' if not bad else 'FOUND ' + repr(sorted(set(bad)))))
        if bad: ok = False
        allthm += theorems(os.path.join(d, m + '.lean'))
    if not ok: print('   not compiled: the screen found a construct to inspect first'); continue
    env = dict(os.environ, LEAN_PATH=d)
    for m in mods:
        r = subprocess.run([LEAN, '-o', m + '.olean', m + '.lean'], cwd=d, env=env, capture_output=True, text=True)
        print('   compile %s.lean: exit %d%s' % (m, r.returncode, '' if r.returncode == 0 else ' ' + (r.stdout + r.stderr)[:300]))
        ok &= r.returncode == 0
    open(os.path.join(d, 'Axioms.lean'), 'w').write(''.join('import %s\n' % m for m in mods) + ''.join('#print axioms %s\n' % t for t in allthm))
    r = subprocess.run([LEAN, 'Axioms.lean'], cwd=d, env=env, capture_output=True, text=True); txt = r.stdout + r.stderr
    found = dict(re.findall(r"'([^']+)' (depends on axioms: \[[^\]]*\]|does not depend on any axioms)", txt))
    kinds = sorted({a.strip() for v in found.values() if v.startswith('depends') for a in v[v.index('[') + 1:-1].split(',')})
    print('   theorems: %d; axioms used across them: %s; sorryAx anywhere: %s' % (len(allthm), ', '.join(kinds) or 'none', 'sorryAx' in txt))
    ok &= 'sorryAx' not in txt and len(found) == len(allthm)
    for t in key:
        v = found.get(t, 'NOT FOUND'); print('   %-45s %s' % (t, v.replace('depends on axioms: ', '')))
        ok &= t in found
print('\n' + ('PASS' if ok else 'FAIL') + ' every listed Lean file compiled on this toolchain with no sorry, and each key theorem uses at most the standard axioms shown')
