"""Count retained named v6 declarations under unmodified proof dependency closure."""
import json, os, re, subprocess
from pathlib import Path
from functools import lru_cache
here = Path(__file__).resolve().parent
repo = Path(os.environ.get('OBELISK_REPO', here.parent.parent / 'obelisk-v6')).resolve()
data = here.parent / 'axiom-backend' / 'data'
revision = json.loads((data/'summary.json').read_text())['revision']
assert revision == 'a1c9250173d3c2802179d8e2067b66eeb194b351'
assert subprocess.check_output(['git','rev-parse','HEAD'], cwd=repo, text=True).strip() == revision
groups = json.loads((data/'theory.json').read_text())
live = {r['id']:r for r in map(json.loads, (data/'live.jsonl').open())}
proofs = {k for k,v in live.items() if v['kind']=='theorem'}
assert len(proofs)==10881 and len(groups)==102
theory = (repo/'THEORY.md').read_text()
section = theory.split('## 3. The main theorem')[1].split('## 4. Corollaries')[0]
named = lambda s: set(re.findall(r'`(Obelisk(?:V6)?\.[^\n` ]+)`',s))
main = named(section.split('**Lean.**')[1].split('**Status:')[0])
assert main and main <= proofs, main-proofs
expanded = main | (named(section) & proofs)
related = {r for g in groups for r in g['refs'] if r in proofs}
assert len(related)==722
old = set(re.findall(r'`(core/ObeliskV6/[^ `]*\.lean)`',(repo/'lemmas/README.md').read_text().split('**Where each lemma is.**')[1].split('- The ENO statements')[0]))
prior = {k for k in proofs if live[k]['source'].split('#')[0] in old}
@lru_cache(None)
def deps(k):
    return set(live[k]['typeDeps'] + live[k]['bodyDeps'])
def close(targets):
    seen = set()
    todo = list(targets)
    while todo:
        k = todo.pop()
        if k not in seen:
            seen.add(k)
            todo.extend(deps(k)-seen)
    return seen
def measure(targets):
    hull = close(targets)
    nested = close(set().union(*(deps(k) for k in targets)))
    tops = targets - nested
    assert close(tops)==hull
    return dict(named=len(targets),entrypoints=len(tops),required_theorems=len(hull&proofs),
        required_definitions=len(hull-proofs),entries=sorted(tops),covered=sorted(targets-tops),
        source={k:live[k]['source'] for k in sorted(hull & proofs)})
core = {r for g in groups if g['id'] in {f'C{i}' for i in range(1,10)}|{'C86'} for r in g['refs'] if r in proofs}
core |= {k for k in proofs if live[k]['module']=='ObeliskV6.Bridges.SignedWords'}
core.add('ObeliskV6.Forms.HarmonicQuadruple.second_swap_forced')
inputs = {'core_extension':core,'all_foundations':expanded|prior|core,'main_list':main,'main_all_explicit':expanded,'corollaries':related,
          'original_module_proxy':prior,'main_plus_corollaries':expanded|related}
out = {'revision':revision,'original_modules':sorted(old)}
for label,ts in inputs.items():
    m=measure(ts)
    print(label,*(f'{k}={v}' for k,v in m.items() if isinstance(v,int)))
    out[label]=m
print('Additional explicit names', sorted(expanded-main))
print('Original modules',sorted(old))
print('Shared guarded theorems of main_list and original modules, including helpers',len(close(main)&close(prior)&proofs))
print('Referenced targets in the original modules also cited under C1-C102',len(related&prior))
(here/'inventory.json').write_text(json.dumps(out,indent=2,ensure_ascii=False)+'\n')
for filename,ts in [('Targets',expanded),('Original',prior),('Extension',core),('Main',main),('All',inputs['all_foundations'])]:
    modules=sorted({live[k]['module'] for k in ts})
    checks=''.join(f'import {m}\n' for m in modules)+'\n'+''.join(f'#print axioms {k}\n' for k in sorted(ts))
    (here/(filename+'.lean')).write_text(checks)
