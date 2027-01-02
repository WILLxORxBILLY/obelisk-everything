"""Compile or check the reviewed map and the independent, unreviewed source queue."""
from pathlib import Path
import argparse, csv, gzip, hashlib, json, re, subprocess as sp
from intake import check_branch_base, ROOT, PINS, git, ORIGIN

def require(ok,why):
    if not ok:
        raise SystemExit(why)

def load(path):
    return json.loads(path.read_text())

def build(directory, check):
    def emit(name, value):
        path=directory/name
        if check:
            require(path.read_text()==value, f'Stale {path}')
        else:
            path.write_text(value)
    snap=load(directory/'manifest.json')
    census=load(directory/'census.json')
    require(snap['cutoff_utc']==census['snapshot'],'Stale census')
    require(snap['repository']==ORIGIN,'Repository mismatch')
    hist=load(directory/'historical.json')
    for name,digest in {**snap['sha256'],**census['sha256'],'historical.tsv.gz':hist['sha256']}.items():
        require(hashlib.sha256((directory/name).read_bytes()).hexdigest()==digest,name)
    with gzip.open(directory/'history.tsv.gz','rt') as rows:
        commits={line.split('\t')[0] for line in rows}
    require(len(commits)==snap['commits'],'Commit count mismatch')
    pins=load(directory/'sources.json')
    lanes=load(directory/'lanes.json')
    targets={}
    for spec in [*pins['anchors'].values(), *lanes.values(), *hist['sources'], *pins['imports'].values()]:
        c,p=spec['commit'],spec['path']
        require(re.fullmatch('[0-9a-f]{40}',c) and re.fullmatch('[A-Za-z0-9_./-]+',p),p)
        targets[c+':'+p]=spec['blob']
    names=list(targets)
    for offset in range(0,len(names),64):
        group=names[offset:offset+64]
        actual=git('rev-parse',*group).decode().splitlines()
        require(actual==[targets[name] for name in group],'Source resolution failed')
    def verify(s):
        c,p,b=s['commit'],s['path'],s['blob']
        require(re.fullmatch('[0-9a-f]{40}',c) and re.fullmatch('[A-Za-z0-9_./-]+',p),p)
        require(targets[c+':'+p]==b,p)
        return f'{ORIGIN}/blob/{c}/{p}'
    for s in [*pins['anchors'].values(),*lanes.values(),*hist['sources']]:
        verify(s)
    for local,s in pins['imports'].items():
        verify(s)
        require(git('hash-object',local).decode().strip()==s['blob'],local)
    extra={}
    if (directory/'audit.json').exists():
        from audit import check as audit_check
        audit_check(directory)
        extra=dict(native='bank-results.tsv.gz',disagreements='contrasts.tsv.gz',
            witnesses='witnesses.tsv.gz',exceptions='boundaries.json',lean='kernel.tsv.gz',
            archive='reports.tsv.gz',versions='variants.tsv.gz',proofs='prooflogs.json',
            changes='lineage.tsv.gz',references='links.tsv.gz',past='earlier/census.json',audit='audit.json')
    ids=set()
    aliases=set()
    nodes=[]
    md=['# Reviewed claims and source reports','',
        'Each entry gives the hypothesis before the conclusion. The source link fixes the commit. See [replay instructions](../REPLAY.md) for status meanings and the exact test scope. Dependencies include mathematical context and comparisons, so a link alone never transfers proof status.','']
    with (directory/'claims.psv').open() as f:
        for row in csv.DictReader(f,delimiter='|'):
            key=row['id']
            require(None not in row and row['statement'] and key not in ids,key)
            ids.add(key)
            row['aliases']=row['aliases'].split(',')
            for a in row['aliases']:
                require(a not in aliases,a)
                aliases.add(a)
            row['uses']=row['uses'].split()
            require(all(k in ids-{key} for k in row['uses']),f'Unresolved or cyclic dependency {key}')
            src=pins['anchors'][row['source']]
            row['evidence']=src
            nodes.append(row)
            links=', '.join(f'[{k}](#{k.lower()})' for k in row['uses']) or 'input'
            md.extend(['## '+key,'',f"**{', '.join(row['aliases'])}** · {row['status']} · [source]({verify(src)}) · {row['locator']}",'',
                       row['hypotheses'],'',row['statement'],'','Depends on '+links+'.',''])
    require(not ids&aliases,'Ambiguous alias')
    emit('THEOREMS.md','\n'.join(md))
    routes=['# Branch directory','',f"Snapshot {snap['cutoff_utc']}. Each tip opens its immutable tree. The last column opens one reading selected for this lane, which may predate that tip. See [the manifest](manifest.json) for root trees, common bases and counts.",'',
            'Branch | Tip | Ahead of snapshot main | Selected reading','---|---|---:|---']
    for name,d in snap['refs'].items():
        c=d['peeled']
        if d['kind']=='commit':
            require(c in commits and git('rev-parse',c+'^{tree}').decode().strip()==d['tree'],name)
        s=lanes.get(name)
        item=f"[{Path(s['path']).stem}]({verify(s)})" if s else 'preservation' if name.startswith('heads/archive/') or name=='heads/main' else 'pending review'
        routes.append(f"{name.removeprefix('heads/')} | [{c[:9]}]({ORIGIN}/tree/{c}) | {d['ahead_main']} | {item}")
    if (directory/'advances.json').is_file():
        delta=load(directory/'advances.json')
        extra.update(latest='current/manifest.json',coverage='current/coverage.json',
                     newer_native='current/native.json',supplementary_blocks='supplementary-blocks.json',
                     independent_synthesis='synthesis.json',independent_fibres='fibres.json',
                     mathlib_replay='batch.json',advances='advances.json',supplementary_native='advance-native.json',
                     supplement_cutoff=delta['as_of_utc'],further='further.json')
        routes[2]+=' See [subsequent changes](#subsequent-changes) for the separate readback.'
        routes.extend(['','## Subsequent changes','',
                       f"Readback {delta['as_of_utc']}. [Current manifest](current/manifest.json) · [Coverage](current/coverage.json) · [Deltas](advances.json) · [Native outcomes](advance-native.json) · [Latest native checks](current/native.json). The earlier table fixes the scope of the bulk census.",'',
                       'Branch | Updated commit | Added commits | Selected entries','---|---|---:|---'])
        for name,d in delta['changes'].items():
            c=d['tip']
            check_branch_base(snap,delta,name,d)
            selected=d.get('reviewed_entries',[])
            require(set(selected)<=ids,name)
            links=', '.join(f'[{k}](THEOREMS.md#{k.lower()})' for k in selected)
            label=f'[{c[:9]}]({ORIGIN}/tree/{c})' if selected else c[:9]
            routes.append(f"{name.removeprefix('heads/')} | {label} | {d['commits']} | {links or d['disposition']}")
    emit('LANES.md','\n'.join(routes)+'\n')
    emit('graph.json',json.dumps(dict(cutoff=snap['cutoff_utc'],claims=nodes,
         discovery=dict(blobs=snap['distinct_tip_blobs'],anchors='anchors.tsv.gz',imports='imports.tsv.gz',
                        historical='historical.tsv.gz',status='no automatic claim promotion',**extra)),ensure_ascii=False,indent=2)+'\n')
    print(len(nodes),'claims',len(lanes),'lane readings',len(pins['imports']),'byte-identical imports')

if __name__=='__main__':
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('directory',type=Path,nargs='?',default=PINS)
    ap.add_argument('--check',action='store_true')
    args=ap.parse_args()
    build(args.directory,args.check)
