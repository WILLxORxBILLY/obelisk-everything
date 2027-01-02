"""Compiles the Lean files of the atlas against Mathlib and writes lean/LEAN.log. Own code, Python 3 standard library.
usage: ATLAS_MATHLIB=/path/to/mathlib4 [LEAN=/path/to/lean] python3 tools/lean_check.py

ATLAS_MATHLIB is a checkout of Mathlib v4.15.0 with its compiled files ('lake exe cache get'). The files are compiled in a temporary folder. The log holds
the version, the checksum of each file, and for each theorem the axioms that Lean prints. It passes only if every file compiles without an error, no file
holds 'sorry', an axiom of its own or a native computation, every theorem rests on the three standard axioms of Lean at most, and the root file, which
imports all of them, compiles too.
tools/check.py does not compile. It compares the checksums in the log with the files."""
import os, re, shutil, subprocess, sys, tempfile
from concurrent.futures import ThreadPoolExecutor
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from common import *

DIR = os.path.join(ATLAS, 'lean')
AFTER = dict(Ratio=[], Rounds=['Ratio'], Limit=['Rounds'], Equal=['Limit'], Main=['Equal'], Swing=["Main"], Apart=["Main"], Acts=['Ratio'], Signs=['Ratio'], Ring=[], Gaussian=[], GaussianLow=['Gaussian'], GaussianSharp=['GaussianLow'], GaussianAbove=['GaussianSharp'], GaussianTop=[], GaussianCloud=['GaussianSharp'], GaussianReal=['GaussianCloud'], GaussianMixed=['GaussianReal'], GaussianLink=['GaussianMixed'], GaussianTwist=['GaussianReal'])
STANDARD = {'propext', 'Classical.choice', 'Quot.sound'}


def bare(t):
    """the text of a Lean file without its comments"""
    t, out, deep, i = t, [], 0, 0
    while i < len(t):
        if t.startswith('/-', i):
            deep, i = deep + 1, i + 2
        elif t.startswith('-/', i) and deep:
            deep, i = deep - 1, i + 2
        elif not deep and t.startswith('--', i):
            i = t.find('\n', i) if '\n' in t[i:] else len(t)
        else:
            if not deep:
                out.append(t[i])
            i += 1
    return ''.join(out)


def screen(t):
    return sorted(set(re.findall(r'\b(sorry|admit|axiom|native_decide|unsafe|implemented_by|extern|opaque|ofReduceBool)\b', bare(t).replace('#print axioms', ''))))


def main():
    lib, lean = os.environ.get('ATLAS_MATHLIB'), os.environ.get('LEAN') or shutil.which('lean')
    if not lib or not lean:
        sys.exit('set ATLAS_MATHLIB to a checkout of Mathlib v4.15.0 with its compiled files, and put lean (4.15.0) on the path or in LEAN')
    version = re.search(r'version ([\d.]+)', subprocess.run([lean, '--version'], capture_output=True, text=True).stdout)[1]
    paths = [os.path.join(lib, '.lake', 'build', 'lib')] + [os.path.join(lib, '.lake', 'packages', p, '.lake', 'build', 'lib') for p in sorted(os.listdir(os.path.join(lib, '.lake', 'packages')))]
    said = {}
    with tempfile.TemporaryDirectory() as tmp:
        shutil.copytree(os.path.join(DIR, 'Obelisk'), os.path.join(tmp, 'Obelisk'))
        shutil.copy(os.path.join(DIR, 'Obelisk.lean'), tmp)
        env = {**os.environ, 'LEAN_PATH': os.pathsep.join(paths + [tmp])}

        def one(n):
            f = os.path.join('Obelisk', n)
            r = subprocess.run([lean, '-R', '.', '-o', f + '.olean', f + '.lean'], cwd=tmp, env=env, capture_output=True, text=True)
            return n, r.returncode, r.stdout + r.stderr
        with ThreadPoolExecutor(3) as ex:
            left = dict(AFTER)
            while left:
                ready = [n for n, a in left.items() if all(b in said for b in a)]
                for n, code, text in ex.map(one, ready):
                    said[n] = (code, text)
                    del left[n]
        r = subprocess.run([lean, '-R', '.', 'Obelisk.lean'], cwd=tmp, env=env, capture_output=True, text=True)
        root = r.returncode == 0 and 'error' not in r.stdout + r.stderr
    bad, lines = [], ['Lean %s, Mathlib v4.15.0. Written by tools/lean_check.py.' % version]
    for n in AFTER:
        p = os.path.join(DIR, 'Obelisk', n + '.lean')
        t, (code, text) = read(p), said[n]
        rest = re.sub(r"^'[^']+' (depends on axioms: \[[^\]]*\]|does not depend on any axioms)\n?", '', text, flags=re.M).strip()
        lines.append('file Obelisk/%s.lean sha256 %s' % (n, sha256(p)))
        if code or 'error' in rest or 'sorry' in rest or screen(t):
            bad.append(n)
            lines.append('  FAIL %s %s' % (screen(t), rest[:400]))
        elif rest:
            lines.append('  says: ' + rest[:400])
        for name, ax in re.findall(r"^'([^']+)' (?:depends on axioms: \[([^\]]*)\]|does not depend on any axioms)", text, re.M):
            used = [a.strip() for a in ax.split(',') if a.strip()]
            good = set(used) <= STANDARD
            lines.append('  %s %s: %s' % ('ok' if good else 'FAIL', name, ', '.join(used) or 'no axioms'))
            bad += [] if good else [name]
    lines.append('%s Obelisk.lean imports all of them' % ('root ok' if root else 'FAIL root'))
    bad += [] if root else ['Obelisk.lean']
    lines.append('%s %d files, %d theorems named' % ('FAIL' if bad else 'PASS', len(AFTER), sum(l.startswith('  ok') for l in lines)))
    with open(os.path.join(DIR, 'LEAN.log'), 'w', encoding='utf8') as f:
        f.write('\n'.join(lines) + '\n')
    print('\n'.join(lines))
    sys.exit(bool(bad))


if __name__ == '__main__':
    main()
