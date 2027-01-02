"""Verify continuation source pins. Optionally rerun their Lean and Python checks."""
import argparse
import json
import os
import re
import subprocess
import sys
import tempfile
from pathlib import Path

from intake import PINS, ROOT, git

PROGRAMS = {
    'C91': 'core91-exchange.py', 'U35': 'core91-noise.py',
    'C92': 'core92-passive.py', 'C93': 'invisible_charge_compiler.py',
    'C94': 'core94-valuation.py', 'C95': 'core95-monitor.py',
}


def check_controls(replay):
    anchors = json.loads((PINS/'sources.json').read_bytes())['anchors']
    for key, name in PROGRAMS.items():
        src = git('cat-file', 'blob', anchors[key]['blob'])
        code = src.split(b'```python\n')[1].split(b'```')[0]
        program = ROOT / 'canonical/concordance' / name
        if code.rstrip(b'\n')+b'\n' != program.read_bytes():
            raise ValueError('Changed embedded script '+key)
        if replay:
            cmd = [sys.executable, '-I', '-B', '-c',
                   'import runpy,sys;sys.path.insert(0,sys.argv[1]);runpy.run_path(sys.argv[2],run_name="__main__")',
                   str(program.parent), str(program)]
            data = subprocess.check_output(cmd, cwd=program.parent)
            expected = json.loads(src.split(b'```json\n')[1].split(b'```')[0])
            if json.loads(data) != expected:
                raise ValueError('Different output '+key)
    print('PASS', len(PROGRAMS), 'concordance scripts', 'and outputs' if replay else '(source checks)')


def sample_tables():
    pins = json.loads((PINS/'companions.json').read_bytes())
    for name in ('core-xcvii-replay', 'core-xcviii-replay'):
        with tempfile.TemporaryDirectory() as tmp:
            source = Path(tmp)/(name+'.py')
            source.write_bytes(git('cat-file','blob',pins[source.name]['blob']))
            expected = git('cat-file','blob',pins[name+'.csv']['blob'])
            subprocess.run([sys.executable, '-I', str(source)], check=True, cwd=tmp,
                           stdout=subprocess.DEVNULL, env=dict(os.environ, OPENBLAS_NUM_THREADS='1'))
            if (Path(tmp)/'replay.csv').read_bytes() != expected:
                raise ValueError('Different numeric table '+name)
            print('PASS', name, 'exact CSV bytes')
    for name in ('core-xcix-replay', 'core-c-replay', 'core-cii-replay', 'core-ciii-replay',
                 'core-civ-arf/replay', 'core-cv-replay', 'core-cvi-replay', 'core-cvii-robust/replay',
                 'core-cviii-inventory/replay', 'core-cix-symtft/replay',
                 'core-cx-original-sandwich/replay', 'core-cxi-geometric-port-tower/replay',
                 'core-cxii-native-c76-compiler/phase_replay', 'core-cxii-native-c76-compiler/search',
                 'core-cxiii-resolution-wall/replay', 'core-cxiv-same-annulus/replay',
                 'core-cxv-unlabelled-annulus/replay',
                 'core-cxvi-historical-nappe-annulus/replay',
                 'core-cxvii-historical-port-generation/replay',
                 'core-cxviii-entropy-fusion-causal/replay',
                 'core-cxix-holonomy-temperature-fusion/replay',
                 'core-cxx-l2l3-thermal-fusion/replay',
                 'core-cxxi-dynamism-critical-binary/replay',
                 'core-cxxii-five-velocity-conformal/replay',
                 'core-cxxiii-complex-port-generated-lorentz/replay',
                 'core-cxxiv-lossless-scattering-dynamism/replay',
                 'core-cxxv-three-port-holonomy-closure/replay',
                 'core-cxxvi-actual-scattering-readout-cost/replay',
                 'core-cxxvii-quaternion-port-loop-annulus/replay',
                 'core-cxxviii-uniform-physical-tail-certificate/replay',
                 'core-cxxix-relative-reset-certificate/replay',
                 'core-cxxx-nappe-resolvability/replay',
                 'core-cxxxi-s12-minimum-classical-flag/replay',
                 'core-cxxxii-biased-activation-width/replay',
                 'core-cxxxiii-native-markov-redraw-rate/replay'):
        with tempfile.TemporaryDirectory() as tmp:
            program = git('cat-file', 'blob', pins[name+'.py']['blob'])
            extension = '.out' if name+'.out' in pins else '.txt'
            expected = git('cat-file', 'blob', pins[name.removesuffix('_replay')+extension]['blob'])
            result = subprocess.check_output([sys.executable, '-I', '-'], input=program, cwd=tmp)
            if name.endswith('/search'):
                bank = 'C76-E-characters.obl'
                pinned = git('cat-file', 'blob', pins[name.removesuffix('search')+bank]['blob'])
                if (Path(tmp)/bank).read_bytes() != pinned or (ROOT/'canonical/fixture'/bank).read_bytes() != pinned:
                    raise ValueError('Changed native C76 bank')
            if result != expected:
                raise ValueError('Different output for '+name)
            print('PASS', name, 'exact output bytes')


def modules(mathlib=None, panels=None):
    records = json.loads((PINS/'continuations.json').read_bytes())
    if mathlib:
        if '611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9' not in subprocess.check_output(
                ['lean','--version'], text=True):
            raise ValueError('Expected Lean 4.36.0')
        if git('-C', str(mathlib),'rev-parse','HEAD').strip() != b'fc4f59e577feb1a4956671bc04ac18aaaf8cd842':
            raise ValueError('Mathlib revision')
        if not panels or not (panels/'ForceDictionary.olean').exists():
            raise ValueError('Supply the standard panel build directory with --panels')
    with tempfile.TemporaryDirectory() as tmp:
        out = Path(tmp)
        if mathlib:
            paths = [out, panels.resolve(), mathlib/'.lake/build/lib/lean',
                     *sorted((mathlib/'.lake/packages').glob('*/.lake/build/lib/lean'))]
            env = dict(os.environ, LEAN_PATH=os.pathsep.join(map(str, paths)))
        done = set()
        def visit(name, stack):
            if name in done or name.split('.')[0] in ('Init', 'Lean', 'Std', 'Mathlib', 'ForceDictionary'):
                return
            if name in stack or not re.fullmatch('[A-Za-z0-9_]+', name):
                raise ValueError('Invalid module or cycle '+name)
            entry = records[name]
            path = entry['commit']+':'+entry['path']
            if git('rev-parse', path).decode().strip() != entry['blob']:
                raise ValueError('Changed source '+name)
            source = git('cat-file', 'blob', entry['blob'])
            if re.findall(r'^import ([\w.]+)', source.decode(), re.M) != entry['imports']:
                raise ValueError('Changed imports '+name)
            context = entry.get('context', '')
            prefix = context+'_' if context else ''
            if context and (not re.fullmatch('[A-Za-z0-9]+', context) or not name.startswith(prefix)):
                raise ValueError('Invalid build context '+name)
            module = name.removeprefix(prefix)
            for dep in entry['imports']:
                resolved = prefix+dep if prefix+dep in records else dep
                visit(resolved, stack | {name})
            if mathlib:
                folder = out / context
                folder.mkdir(exist_ok=True)
                local = dict(env, LEAN_PATH=os.pathsep.join([str(folder), env['LEAN_PATH']]))
                (folder/(module+'.lean')).write_bytes(source)
                log = subprocess.check_output(['lean','-j1','-s65536','-o',module+'.olean',module+'.lean'],
                                              env=local, cwd=folder, text=True)
                reports = re.findall(r"^'.*?' (?:depends on axioms: \[[^\]]*\]|does not depend on any axioms)", log, re.M)
                if sorted(reports) != sorted(entry['axiom_lines']) or 'sorryAx' in log:
                    raise ValueError('Axiom report mismatch '+name)
            done.add(name)
        for name in records:
            visit(name, set())
        print('PASS', len(done), 'Lean modules', 'rebuilt' if mathlib else '(source checks)')


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--controls', action='store_true')
    parser.add_argument('--tables', action='store_true')
    parser.add_argument('--mathlib', type=Path)
    parser.add_argument('--panels', type=Path)
    args = parser.parse_args()
    if args.tables:
        sample_tables()
    check_controls(args.controls)
    modules(args.mathlib.resolve() if args.mathlib else None, args.panels)
