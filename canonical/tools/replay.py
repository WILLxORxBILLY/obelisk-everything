"""Build the historical compiler in isolation. Check native evidence and negative controls."""
import argparse
import json
import os
from pathlib import Path
import re
import shutil
import subprocess as sp
import tempfile

BASE = Path(__file__).resolve().parents[1]
SOURCE = BASE.parent / '20261222-repo-obelisk-obl-foundations/fundamental-9d56c052'
CORE = BASE / 'concordance'
WORK = Path(sp.check_output(['git','rev-parse','--absolute-git-dir'], text=True).strip()) / 'obelisk-build'
RUST = WORK / 'w/fundamental/rust'
BIN = RUST / 'target/debug/obelisk-lang'


def require(test, msg):
    if not test:
        raise SystemExit(msg)


def build():
    print('Fundamental Rust + stand-in Space and receipt (not the original v8 core)', flush=True)
    for src, dst in [(SOURCE/'rust', RUST), (SOURCE/'examples', RUST.parent/'examples'),
                     (BASE/'obelisk-core-stand-in', WORK/'obelisk-v8/rust/crates/obelisk-core')]:
        for path in src.rglob('*'):
            if path.is_file() and 'target' not in path.relative_to(src).parts:
                dest = dst / path.relative_to(src)
                dest.parent.mkdir(parents=True, exist_ok=True)
                shutil.copyfile(path, dest)
    sp.run(['cargo','build','--locked'], cwd=RUST, check=True)
    for test in ['parser_ast_matches_32_word_dictionary_bijectively',
                 'static_checker_enforces_sovereign_32_word_invariants']:
        sp.run(['cargo','test','--locked','--test','conformance',test,'--','--exact'],cwd=RUST,check=True)
    print(BIN)


def run(path):
    return sp.run([BIN,'run',path],capture_output=True,text=True,timeout=90)


def result(path):
    r = run(path)
    require(r.returncode == 0, f'{path}: {r.stderr}')
    data = json.loads(r.stdout)['payload']['result']
    require(data['all_satisfied'] and all(j['satisfied'] for j in data['judgments']),path)
    return data


def invert(path, data):
    lines = path.read_text().splitlines(keepends=True)
    count = 0
    with tempfile.TemporaryDirectory(dir=WORK) as tmp:
        test = Path(tmp)/'negative.obl'
        for i, line in enumerate(lines):
            if not re.match(r'^(prove|refute) ',line):
                continue
            flipped = ('refute' if line.startswith('prove') else 'prove') + line[line.index(' '):]
            test.write_text(''.join(lines[:i]+[flipped]+lines[i+1:]))
            r = run(test)
            require(r.returncode==2 and 'did not match computed verdict' in r.stderr, (path,i,r.stderr))
            count += 1
    require(count == len(data['judgments']) > 0, 'control count mismatch')
    return count


def fixture():
    examples = sorted((SOURCE/'examples').glob('*.obl'))
    require(len(examples)==5, 'missing examples')
    for path in examples:
        old = json.loads((SOURCE/'certs'/(path.stem+'.receipt.json')).read_text())['payload']['result']
        old.pop('lean_kernel',None)
        require(result(path)==old, f'archived result mismatch {path}')
    path = BASE/'fixture/closure.obl'
    data = result(path)
    e = [j['evidence'] for j in data['judgments']]
    v = data['values']
    require(e[0]['collision']==e[4]['least_twin']==[2,3] and e[0]['supplement_labels']==2,e)
    require(e[5]['status']=='derived' and e[5]['tree_change_cost']==1,e[5])
    require(e[6]['colliding_states']==[0,2] and e[6]['reason']=='successor_divergence',e[6])
    # Independent one-step refinement. The admitted turn is an involution.
    t = [0,1,3,2]
    y = [a & b for a,b in zip(v['r_a'],v['r_b'])]
    require(y==v['v_both']==[0,0,0,1],v)
    signatures = [(y[i],y[t[i]]) for i in range(4)]
    q = v['q_turn_a']
    require(q['num_classes']==len(set(signatures))==3,q)
    c = q['class_of']
    for i in range(4):
        require(q['transitions'][0][c[i]]==c[t[i]],q)
        for j in range(4):
            require((c[i]==c[j])==(signatures[i]==signatures[j]),q)
    print('5 archived results match. Collision',e[0], 'repair',e[5], 'future quotient',q)
    print('Refused individual reversals:',invert(path,data))


def concordance():
    totals = [0,0,0]
    errors = {'SplitBridge':"expects 1..=3 arguments", 'Static':'truth mask requires 1..=64 cases'}
    with tempfile.TemporaryDirectory(dir=WORK) as tmp:
        for path in sorted(CORE.glob('*.obl')):
            r = run(path)
            if r.returncode == 0:
                data = result(path)
                n = len(data['judgments'])
                totals[0] += n
                if path.name.startswith(('CoreXX','core36-','core37-','core38-')):
                    totals[1] += invert(path,data)
                print(path.name,n,'accepted')
                continue
            models = re.split(r'(?m)(?=^model )',path.read_text())[1:]
            reason = next((v for k,v in errors.items() if path.stem.startswith(k)), "token 'model'")
            require(reason in r.stderr,(path,r.stderr))
            print(path.name,'unsupported:',r.stderr.strip()[:140])
            if len(models)>1:
                for i, model in enumerate(models):
                    part = Path(tmp)/'part.obl'
                    part.write_text(model)
                    check = run(part)
                    if check.returncode:
                        print('  block',i+1,check.stderr.strip()[:120])
                    else:
                        n = len(result(part)['judgments'])
                        totals[2] += n
                        print('  block',i+1,n,'accepted')
    print('Whole-file judgments, reversed and rejected, separate-block judgments:',totals)
    require(totals==[3834,470,314],totals)
    sp.run(['python3','-I',CORE/'core25-replay.py'],check=True)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--concordance',action='store_true')
    args = parser.parse_args()
    build()
    fixture()
    if args.concordance:
        concordance()
