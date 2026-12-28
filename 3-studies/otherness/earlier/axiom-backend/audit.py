"""Regenerate the two theorem inventories using a clean, built checkout. Stdlib only."""
from __future__ import annotations

import collections
import hashlib
import json
import os
from pathlib import Path
import re
import subprocess
import sys
from Catalog import axiom_sources, catalog
from backend import axioms

HERE = Path(__file__).resolve().parent
REPO = Path(os.environ.get('OBELISK_REPO', HERE / '../../obelisk-v6')).resolve()
WORK = Path(os.environ.get('AUDIT_WORK', HERE / '.work'))
DATA = HERE / 'data'
sys.path.insert(0, str(REPO / 'scripts'))
import wall
from tools.obelisk import config


def require(ok, msg):
    if not ok:
        raise RuntimeError(msg)


def read_ids(file):
    result = {}
    for line in file.read_text().splitlines():
        item = json.loads(line)
        key = item['id']
        require(key not in result, f'duplicate {key}')
        result[key] = item
    return result


def objects(name, rows):
    with (DATA / name).open('w') as f:
        for row in rows:
            print(json.dumps(row, ensure_ascii=False, sort_keys=True, separators=(',', ':')), file=f)


def document(name, obj):
    (DATA / name).write_text(json.dumps(obj, ensure_ascii=False, indent=2) + '\n')


def head():
    return subprocess.check_output(['git','rev-parse','HEAD'], cwd=REPO, text=True).strip()


def guard_inventory(archive):
    book = config.ARCHIVE_WALL if archive else 'WALL.md'
    anchors = {match[1]: i for i, line in enumerate((REPO / book).read_text().splitlines(), 1)
               if (match := re.match(r'^- `([^`]+)` \(axioms:', line))}
    if archive:
        sections = [(k, wall.read(k, wall.ARCHIVE_GUARDS)) for k, _ in config.ARCHIVE_PARTS]
    else:
        sections = [(k, wall.read(k)) for k in [wall.PRIM]+config.layer_names()]
    results = {}
    defs = set()
    for layer, group in sections:
        for _, _, names, theorems in group:
            defs.update(names)
            for n, statement, axioms in theorems:
                if n in results:
                    require(set(results[n]['axioms']) == set(axioms), f'conflicting guards {n}')
                    continue
                require(statement and set(axioms) <= set(wall.STANDARD), f'invalid guard {n}')
                tags = wall.external_hypotheses(statement) if layer != 'Cited' else ([], [], [])
                results[n] = dict(id=n, layer=layer, statement=statement, axioms=axioms,
                                  wall=f'{book}#L{anchors[n]}',
                                  external=dict(zip(('cited','conjecture','certificate'),tags)))
    require(set(anchors)==set(results) and not (defs & results.keys()), f'incomplete {book}')
    return results, defs


def candidates(rows):
    return {n for n,r in rows.items() if any(b['kind']=='premise' and b['occursUnderLambda'] is False
                                             for b in r.get('binders',[]))}


def write_ids(name, ids):
    (WORK / name).write_text(''.join(x+'\n' for x in sorted(ids)))


def summarize(ledger):
    hist = collections.Counter(', '.join(sorted(r['axioms'])) or 'none' for r in ledger.values())
    return dict(theorems=len(ledger), axiomSets=dict(hist.most_common()),
                union=sorted(set.union(*(set(r['axioms']) for r in ledger.values()))),
                intersection=sorted(set.intersection(*(set(r['axioms']) for r in ledger.values()))))


def build(live, definitions, archive, old_defs, compiled, replay, sha):
    require(set(compiled)==definitions | set(live), 'compiled name mismatch')
    require(set(replay)==candidates(compiled), 'replay mismatch')
    entries = {}
    by_type = collections.defaultdict(list)
    reverse = collections.defaultdict(set)
    for n, row in compiled.items():
        source = config.source_of(row['module'])
        require((REPO/source).exists() and row['line'], f'source missing for {n}')
        row['source'] = f"{source}#L{row['line']}"
        row['kind'] = 'theorem' if n in live else 'definition'
        require(('binders' in row)==(n in live), f'declaration kind mismatch {n}')
        for dep in set(row['typeDeps'] + row['bodyDeps']):
            require(dep in compiled, dep)
            reverse[dep].add(n)
        if n in live:
            require(set(row['axioms'])==set(live[n]['axioms']), f'guard axiom mismatch {n}')
            row.update(live[n])
            by_type[row['typeRepresentative']].append(n)
        entries[n]=row
    for n, check in replay.items():
        r = entries[n]
        require(set(check['axioms'])<=set(r['axioms']), 'extra replay axioms')
        for j in check['dropped']:
            b=r['binders'][j]
            require(b['kind']=='premise' and b['occursUnderLambda'] is False, f'bad deletion {n}')
        r['replay'] = {k:v for k,v in check.items() if k!='id'}
    for group in by_type.values():
        for n in group:
            entries[n]['sameTypeFewerAxioms'] = [p for p in group
                    if set(entries[p]['axioms']) < set(entries[n]['axioms'])]
    for n in definitions:
        require(set(entries[n]['axioms']) <= set(wall.STANDARD), f'nonstandard axiom in {n}')
    # Each count below measures use of specific guarded symbols, never semantic necessity.
    def reach(roots):
        seen=set(roots)
        require(not seen-entries.keys(), f'unknown roots {seen-entries.keys()}')
        todo=list(seen)
        while todo:
            for name in reverse[todo.pop()]:
                if name not in seen:
                    seen.add(name)
                    todo.append(name)
        return seen & live.keys()
    H='ObeliskV6.Forms.HarmonicQuadruple.'
    anchors={
        'lockedDefinitions': sorted(n for n in definitions if entries[n]['module']=='Obelisk.Primitives'),
        'distinctions':['ObeliskV6.Bridges.DistinctionGroup.Name'],
        'nameExchanges':['ObeliskV6.Bridges.DistinctionGroup.'+s for s in ['onIs','onBoth']],
        'portExchanges':['Obelisk.Distinctions.'+s for s in ['exchIs','exchBoth']],
        'fourStateExchanges':['ObeliskV6.Bridges.FourStates.'+s for s in ['d1','d2']],
        'braid':['ObeliskV6.Bridges.FourStates.Bq'],
        'cell':['Obelisk.IsCell'],
        'interface':['Obelisk.OnLateralInterface'],
        'signedWord':[H+'Word'],
        'wordProduct':[H+'Word.mul'],
        'concretePair':[H+'X',H+'Z'],
        'realChart':['ObeliskV6.Bridges.FormBoundary.Reads'],
        'complexChart':['ObeliskV6.Bridges.HermitianBoundary.Reads3'],
        'statePositivity':['ObeliskV6.Forms.BinaryForm.Form.PSD'],
        'energySign':['ObeliskV6.Cited.EnergySign.PositiveEnergy'],
        'metricRule':['ObeliskV6.Cited.PremetricLightCone.ClosureSymmetryGivesMetric'],
    }
    reached={k:reach(ids) for k,ids in anchors.items()}
    for n in live:
        entries[n]['reaches']=[k for k,ns in reached.items() if n in ns]
    tags = collections.defaultdict(list)
    for n,r in live.items():
        for key,lst in r['external'].items():
            for t in lst:
                tags[(key,t)].append(n)
    groups = catalog(REPO, set(compiled))
    sources = axiom_sources(REPO, sha)
    dropped=[dict(id=n,wall=entries[n]['wall'],source=entries[n]['source'],
                  removed=[dict(index=i,**entries[n]['binders'][i]) for i in x['dropped']],
                  strengthened=x['type'],axioms=x['axioms']) for n,x in replay.items() if x['dropped']]
    changes=[dict(id=n, alternate=r['sameTypeFewerAxioms']) for n,r in entries.items()
             if r.get('sameTypeFewerAxioms')]
    status=summarize(live)
    status.update(definitions=len(definitions), matchedGuardAxioms=len(live),
                  noOtherGuardedReference=sum(not entries[n]['typeDeps'] and
                    not entries[n]['bodyDeps'] for n in live),
                  withPremises=sum(any(b['kind']=='premise' for b in entries[n]['binders']) for n in live),
                  premises=sum(b['kind']=='premise' for n in live for b in entries[n]['binders']),
                  unreducedLambdaChecks=sum(b['kind']=='premise' and b['occursUnderLambda'] is None
                                            for n in live for b in entries[n]['binders']),
                  external={t:sum(bool(r['external'][t]) for r in live.values())
                            for t in ['cited','conjecture','certificate']},
                  distinctConditional=len(set().union(*tags.values())),distinctExternalLabels=len(tags),
                  syntacticCandidates=len(replay), strengthened=len(dropped),
                  dropped=sum(len(x['removed']) for x in dropped),
                  sameTypeFewerAxioms=changes,
                  reaches={k:dict(roots=v,count=len(reached[k])) for k,v in anchors.items()})
    references = set().union(*(g['refs'] for g in groups))
    summary=dict(schema=1,revision=sha,lean=(REPO/'lean-toolchain').read_text().strip(),
                 lockedSHA256=hashlib.sha256((REPO/config.LOCKED_FILE).read_bytes()).hexdigest(),
                 live=status,archive=dict(**summarize(archive),definitions=len(old_defs),evidence='guards only'),
                 theory=dict(groups=len(groups),distinctIds=len(references),theoremIds=len(references & live.keys())))
    require(sha==head(), 'checkout changed during audit')
    require(entries["ObeliskV6.Cocycles.Hexagon.fin_add_comm'"]['sameTypeFewerAxioms']
            ==['ObeliskV6.Sums.fadd_comm'], 'Fin proof control')
    require('ObeliskV6.Bridges.SignedWords.lift_mul' in reached['wordProduct'], 'word control')
    require(not reached['realChart'] & {n for n in live if entries[n]['module']=='Obelisk.Primitives'},
            'unexpected chart dependency')
    require(not replay['Obelisk.Substrate.restrictKer_coe']['dropped'], 'dependent-type control')
    DATA.mkdir(exist_ok=True)
    objects('live.jsonl',entries.values())
    objects('archive.jsonl',sorted(archive.values(),key=lambda i:i['id']))
    document('removals.json',dropped)
    document('external.json',[dict(kind=k,label=t,theorems=sorted(ns)) for (k,t),ns in sorted(tags.items())])
    document('theory.json',groups)
    document('axioms.json',sources)
    document('summary.json',summary)
    document('basis.json',axioms())
    print(json.dumps(summary,indent=2,ensure_ascii=False))


if __name__ == '__main__':
    mode = sys.argv[1]
    WORK.mkdir(exist_ok=True)
    if mode == 'replay':
        write_ids('dropids', candidates(read_ids(WORK/'compiled')))
    else:
        sha = head()
        require(sha == (REPO/'.lake/obelisk-check-passed').read_text().strip(), 'checked build required')
        require(not subprocess.check_output(['git','status','--porcelain','--untracked-files=no'],cwd=REPO),
                'use a clean checked checkout')
        live,defs = guard_inventory(False)
        if mode == 'prepare':
            write_ids('all', set(live) | defs)
            (WORK/'revision').write_text(sha)
        elif mode=='finish':
            require((WORK/'revision').read_text()==sha,'checkout changed during extraction')
            build(live,defs,*guard_inventory(True),read_ids(WORK/'compiled'),read_ids(WORK/'drops'),sha)
        else:
            raise SystemExit('use prepare, replay, or finish')
