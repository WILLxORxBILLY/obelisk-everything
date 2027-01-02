"""Build a whole-history source ledger at the reviewed ref set."""
from collections import Counter,defaultdict
import argparse, gzip, hashlib, json
from pathlib import Path
from intake import check_branch_base, index,PINS,dump,compressed
from lineage import generate
from replay import require

def read(p):
    return json.loads(p.read_bytes())

def records(path):
    with gzip.open(path,'rt') as f:
        for line in f:
            yield line.rstrip('\n').split('\t')

def refs():
    latest=read(PINS/'advances.json')
    snapshot=read(PINS/'manifest.json')
    heads={k:v['oid'] for k,v in snapshot['refs'].items()}
    for name,d in latest['changes'].items():
        check_branch_base(snapshot,latest,name,d)
        heads[name]=d['tip']
    require(not heads.keys() & latest['preservation'].keys(),'reused ref')
    heads.update(latest['preservation'])
    return latest['as_of_utc'],heads

def inventory(out):
    out.mkdir(exist_ok=True,parents=True)
    index(out,*refs())
    generate(out)

def link(out):
    when,heads=refs()
    m=read(out/'manifest.json')
    require(m['cutoff_utc']==when and {k:d['oid'] for k,d in m['refs'].items()}==heads,'stale refs')
    current=dict(records(out/'blobs.tsv.gz'))
    reach={c:int(mask,16) for c,_,_,mask,_ in records(out/'history.tsv.gz')}
    ever,types=defaultdict(int),defaultdict(set)
    for c,_,mode,_,o,_,kind in records(out/'lineage.tsv.gz'):
        if mode in ('160000','000000'): continue
        ever[o]|=reach[c]
        types[o].add(kind)
    require(len(ever)==read(out/'lineage.json')['blobs'],'lost historical file')
    claims=defaultdict(list)
    for entry in read(PINS/'graph.json')['claims']:
        o=entry['evidence']['blob']
        require(o in ever,entry['id'])
        claims[o].append(entry['id'])
    native,lean,panels=defaultdict(list),defaultdict(list),{}
    for layer,orig in [('tip',PINS),('old',PINS/'earlier')]:
        for o,stat,*_ in records(orig/'bank-results.tsv.gz'):
            native[o].append(layer+'-'+stat)
        for o,stat,*_ in records(orig/'kernel.tsv.gz'):
            lean[o].append(layer+'-'+stat)
    for o,r in read(PINS/'advance-native.json').items():
        native[o].append('delta-'+r['status'])
    for o,r in read(PINS/'current/native.json').items():
        native[o].append('later-'+r['status'])
    if (PINS/'batch.tsv.gz').exists():
        for o,_,_,s,*_ in records(PINS/'batch.tsv.gz'):
            panels[o]=s
    counts=Counter()
    lanes=defaultdict(Counter)
    names=sorted(heads)
    def rows():
        for oid in sorted(ever):
            mask=int(current.get(oid,'0'),16)
            require(mask & ~ever[oid]==0,'branch history mismatch')
            counts['tip' if mask else 'earlier']+=1
            counts['anchored' if claims[oid] else 'no_anchor']+=1
            if native[oid]:counts['native_status']+=1
            if lean[oid]:counts['lean_status']+=1
            actual=ever[oid]
            while actual:
                bit=actual & -actual
                lane=lanes[names[bit.bit_length()-1]]
                lane['historical_blobs']+=1
                if bit & mask:lane['current_blobs']+=1
                if claims[oid]:
                    lane['anchor_blobs']+=1
                    lane['anchor_ids']+=len(claims[oid])
                    if bit & mask:lane['current_anchor_ids']+=len(claims[oid])
                actual-=bit
            yield [oid,hex(mask),hex(ever[oid]),','.join(sorted(types[oid])),','.join(claims[oid]) or '-',
                   ','.join(native[oid]) or '-',','.join(lean[oid]) or '-',panels.get(oid,'-')]
    sha=compressed(out/'coverage.tsv.gz',rows())
    dump(out/'coverage.json',dict(as_of=when,refs=lanes,counts=counts,sha256=sha,
        scope='A claim anchor identifies an assertion supported or discussed in a blob. It never covers the whole file by implication. A dash means no record in that field.'))
    print(counts)

def check(out):
    m=read(out/'manifest.json')
    when,heads=refs()
    require(when==m['cutoff_utc'] and heads=={k:v['oid'] for k,v in m['refs'].items()},'stale live inventory')
    hashes=dict(m['sha256'])
    for name in ('fibres','synthesis','batch'):
        meta=read(PINS/(name+'.json'))
        ledger=PINS/(name+'.tsv.gz')
        require(hashlib.sha256(ledger.read_bytes()).hexdigest()==meta['sha256'],name)
        for f,h in meta.get('inputs',meta.get('input_sha256',{})).items():
            require(hashlib.sha256((PINS/f).read_bytes()).hexdigest()==h,f)
    batch=read(PINS/'batch.json')
    require(hashlib.sha256((PINS.parent/'proofs/Batch.lean').read_bytes()).hexdigest()==batch['driver_sha256'],'batch driver')
    require(Counter(row[3] for row in records(PINS/'batch.tsv.gz'))==batch['sources'],'batch outcomes')
    require(len({row[0] for row in records(PINS/'batch.tsv.gz')})==sum(batch['sources'].values()),'duplicate source')
    panel={row[0]:row[3] for row in records(PINS/'batch.tsv.gz')}
    native=read(PINS/'advance-native.json')|read(PINS/'current/native.json')
    if (PINS/'supplementary-blocks.json').is_file():
        for oid,parts in read(PINS/'supplementary-blocks.json').items():
            require(not native[oid]['judgments'] and all(len(v['judgments'])==v['controls'] for v in parts),oid)
    routes = read(out/'module-routes.json')
    require(routes['manifest_sha256'] == hashlib.sha256((out/'manifest.json').read_bytes()).hexdigest()
            and routes['lineage_sha256'] == read(out/'lineage.json')['sha256']
            and routes['batch_sha256'] == batch['sha256'], 'stale import context')
    for f in sorted(PINS.glob('recovery-*.tsv.gz')):
        info = read(f.with_name(f.name.removesuffix('.tsv.gz')+'.json'))
        require(hashlib.sha256(f.read_bytes()).hexdigest() == info['sha256'], f.name)
        if f.name == 'recovery-coverage.tsv.gz':
            require(info['batch_sha256'] == batch['sha256'], 'stale recovery scope')
            remaining = {row[0]:row[2] for row in records(PINS/'batch.tsv.gz') if row[3]=='error'}
            observed = list(records(f))
            require(len(observed) == info['sources'] == len(remaining)
                    and {r[0]:r[1] for r in observed} == remaining
                    and Counter(r[2] for r in observed) == info['distinct_bodies'], 'recovery population')
        elif 'sources' in info:
            require(Counter(row[2] for row in records(f)) == info['sources'], f.name+' counts')
    receipt = read(PINS.parent/'proofs/retention/receipt.json')
    spans = {r[0] for r in records(PINS/'recovery-context.tsv.gz')}
    built = set()
    for name, part in receipt['replays'].items():
        require(part['exit_code'] == 0 and part['axiom_reports'] > 0 and
                set(part['axioms']) <= {'propext', 'Classical.choice', 'Quot.sound'}, name)
        built.update(part['fragments'])
    require(len(built) == 52 and built <= spans and all(panel[o]=='error' for o in built)
            and not built.intersection(receipt['outstanding_fragments']), 'retention spans')
    for k in ['lineage','coverage','module-routes']:
        hashes[k+'.tsv.gz']=read(out/(k+'.json'))['sha256']
    for f,h in hashes.items():
        require(hashlib.sha256((out/f).read_bytes()).hexdigest()==h,f)
    ids={e['id']:e['evidence']['blob'] for e in read(PINS/'graph.json')['claims']}
    n=0
    for o,_,_,_,selected,receipts,_,math in records(out/'coverage.tsv.gz'):
        n+=1
        require(panel.pop(o,'-')==math,'stale Mathlib status '+o)
        if o in native:
            require(any(t in receipts.split(',') for t in ('delta-'+native[o]['status'],'later-'+native[o]['status'])),o)
            del native[o]
        if selected!='-':
            for key in selected.split(','):require(ids.pop(key)==o,key)
    require(not native and not panel and not ids and n==read(out/'lineage.json')['blobs'],'coverage checksum')
    print('PASS',n,'blobs and all claim anchors at',when)

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('action',choices=['inventory','link','check'])
    p.add_argument('output',type=Path,nargs='?',default=PINS/'current')
    args=p.parse_args()
    dict(inventory=inventory,link=link,check=check)[args.action](args.output)
