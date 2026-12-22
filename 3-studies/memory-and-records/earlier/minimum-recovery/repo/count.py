"""Freeze targets by repo conventions. Count guarded dependencies including type edges."""
from pathlib import Path
from functools import lru_cache
import json, re, subprocess, collections
here=Path(__file__).resolve().parent
repo=here.parents[2]/'obelisk-v6'
data=here.parents[1]/'axiom-backend/data'
base=json.loads((data/'summary.json').read_text())['revision']
rev=(here/'revision').read_text().strip()
def git(*args):
    return subprocess.check_output(['git',*args],cwd=repo,text=True)
assert rev==git('rev-parse','ceac0e4').strip()
assert base==rev, 'Use the axiom-backend snapshot matching revision'
changed=git('diff','--name-only',base,rev).splitlines()
assert 'THEORY.md' not in changed
old={r['id']:r for r in map(json.loads,(data/'live.jsonl').open())}
# The supplemental guarded extractor retains 25 names filtered by DepGraph.
# Require both inventories to match the same commit.
T=set(re.findall(r'^- `([^`]+)` \(axioms:',git('show',rev+':WALL.md'),re.M))
assert len(T)==10934
G=json.loads((here/'graph.json').read_text())
raw={n['n'] for n in G['nodes'] if n['k']=='theorem'}
print('guarded',len(T),'modules',G['meta']['modules'],'raw graph misses',len(T-raw),'extra',len(raw-T))
assert T=={k for k,v in old.items() if v['kind']=='theorem'}
deps={k:set(r['typeDeps']+r['bodyDeps']) for k,r in old.items()}
@lru_cache(None)
def down(k):
    return {k}.union(*(down(v) for v in deps[k]))
theory=git('show',rev+':THEORY.md')
groups=json.loads((data/'theory.json').read_text())
by={g['id']:set(g['refs'])&T for g in groups}
assert len(by)==102 and all(by.values())
section=theory.split('## 3. The main theorem')[1].split('## 4. Corollaries')[0]
by['Main']=set(re.findall(r'`([^`\n ]+)`',section))&T
C=set.union(*by.values())
I={k for k in T if k in old and old[k]['module'].startswith('Obelisk.') and not old[k]['module'].startswith('Obelisk.Readings.')}
J={n['n'] for n in G['nodes'] if n['join'] and n['k']=='theorem'}
assert len(I)==318 and len(J)==157 and len(C)==763 and J<=T
assert not any(p.startswith('core/') for p in changed)
index=git('show',rev+':lemmas/README.md').split('**Where each lemma is.**')[1].split('- The ENO statements')[0]
legacy=set(re.findall(r'`(core/ObeliskV6/[^ `]*\.lean)`',index))
L={k for k in T if old[k]['source'].split('#')[0] in legacy}
locked=['ObeliskV6.Bridges.FormBoundary.'+k+'_iff' for k in ('pointA','interior','interface','exterior','inCone','isCell')]
targets={'locked':set(locked), 'historical_modules':L, 'invariants':I,'formal_joins':J,'main':by['Main'],'theory':C,'union':I|J|C}
out={}
for name,ts in targets.items():
    closed=set.union(*(down(k) for k in ts))
    assert all(old[k]['source'].split('#')[0] not in changed for k in closed)
    th=closed&T
    assert all((old[k]['kind']=='theorem')==(k in th) for k in closed)
    roots={k for k in th if len(down(k)&T)==1}
    # Forward check: all steps with nonempty theorem dependencies are enabled
    # only after their prerequisites are available. Record one deletion witness per root.
    order=sorted(th,key=lambda k:(len(down(k)),k))
    done=set(roots)
    for k in order:
        if k in done: continue
        need=(down(k)&T)-{k}
        assert need and need<=done
        done.add(k)
    assert ts <= done
    hits=collections.defaultdict(set)
    for k in ts:
        for u in down(k)&T: hits[u].add(k)
    assert all(hits[k] for k in roots)
    out[name]={'targets':sorted(ts),'roots':sorted(roots),'order':order,
       'required_additional':sorted(th-ts),'definitions':sorted(closed-th),
       'common_to_every_target':sorted(set.intersection(*(down(k)&T for k in ts)))}
    print(name,len(ts),'theorems',len(th),'additional',len(th-ts),'roots',len(roots),'definitions',len(closed-th),'common',len(out[name]['common_to_every_target']))
print('historical files',len(legacy),'shared theorems with main',len(set(out['main']['order'])&set(out['historical_modules']['order'])))
out['groups']={g:sorted(ts) for g,ts in by.items()}
(here/'counts.json').write_text(json.dumps(out,indent=1)+'\n')
with (here/'dependencies.tsv').open('w') as f:
    print('theorem','file','root','number of other targets using this','example target requiring this','all earlier guarded theorem dependencies',sep='\t',file=f)
    for k in sorted(th,key=lambda n:(-len(hits[n]-{n}),n)):
        print(k,old[k]['source'],int(k in roots),len(hits[k]-{k}),min(hits[k]-{k} or {k}),','.join(sorted((down(k)&T)-{k})),sep='\t',file=f)
