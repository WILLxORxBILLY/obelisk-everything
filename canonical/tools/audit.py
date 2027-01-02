"""Assemble and validate the secondary evidence index for a particular source cut."""
import argparse, collections, gzip, hashlib, json, re
from pathlib import Path
from intake import PINS, git, dump
from replay import require

def hashes(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def rows(root,name):
    with gzip.open(root/(name+'.tsv.gz'),'rt') as f:
        for line in f:
            yield line.rstrip('\n').split('\t')

def summarize(root):
    def read(key):
        return json.loads((root/(key+'.json')).read_bytes())
    source=read('manifest')
    census=read('census')['counts']
    evidence=read('evidence')
    require(evidence['cutoff']==source['cutoff_utc'],'stale evidence')
    files=[s+'.json' for s in ('banks','evidence','witnesses','boundaries','kernel','variants')]
    digests={'bank-results.tsv.gz':read('banks')['sha256'],**evidence['sha256']}
    for k in ('kernel','variants','witnesses'):
        digests[k+'.tsv.gz']=read(k)['sha256']
    for file,digest in digests.items():
        require(hashes(root/file)==digest,file)
    digests.update({f:hashes(root/f) for f in files+['retry.tsv.gz']})
    for k in ['lineage','links']:
        data=read(k)
        require(data['cutoff']==source['cutoff_utc'] and data['sha256']==hashes(root/(k+'.tsv.gz')),k)
        digests[k+'.json']=hashes(root/(k+'.json'))
    digests['supplement.json']=hashes(root/'supplement.json')
    digests['compact.json']=hashes(root/'compact.json')
    if (root/'advances.json').is_file():
        for name in ('advances.json','advance-native.json'):
            digests[name]=hashes(root/name)
    digests['further.json']=hashes(root/'further.json')
    old=root/'earlier'
    old_census=read('earlier/census')
    require(old_census['snapshot']==source['cutoff_utc'],'earlier scan mismatch')
    for k in ['census.json','banks.json','exceptions.json','variants.json','kernel.json','retry.tsv.gz']:
        digests['earlier/'+k]=hashes(old/k)
    for f,h in {**old_census['sha256'],'bank-results.tsv.gz':read('earlier/banks')['sha256'],
                'variants.tsv.gz':read('earlier/variants')['sha256'],'kernel.tsv.gz':read('earlier/kernel')['sha256']}.items():
        require(hashes(old/f)==h,f)
    for kind,tsv in [('lean','kernel'),('obl','bank-results')]:
        ids={o for o,fmt,t,_ in rows(old,'anchors') if fmt==kind and t=='source'}
        require(ids=={r[0] for r in rows(old,tsv)},kind)
    digests['prooflogs.json']=hashes(root/'prooflogs.json')
    pinned=set()
    for spec in ['recheck.json','extended.json','corners.json','framework.json']:
        path=PINS.parent/'proofs'/spec
        pinned.update(json.loads(path.read_text()).values())
        digests['../proofs/'+spec]=hashes(path)
    require(pinned==set(read('prooflogs')['modules']),'module pins')
    indexed=collections.defaultdict(set)
    for o,kind,t,_ in rows(root,'anchors'):
        if t=='source':
            indexed[kind].add(o)
    for key,fmt in [('bank-results','obl'),('kernel','lean')]:
        ids=[r[0] for r in rows(root,key)]
        require(len(ids)==census[fmt] and set(ids)==indexed[fmt],key)
    tally=collections.Counter()
    stats=collections.Counter()
    retry=set()
    for oid,status,n,v in rows(root,'bank-results'):
        results=json.loads(v)
        tally[status]+=1
        if status not in ('agree','disagree'):
            retry.add(oid)
        stats['joint_flip_controls']+=int(n)
        stats['empty_success']+=int(status=='agree' and not results)
        for head,mode,verdict,sat in results:
            stats['matched' if sat else 'mismatched']+=1
    require(stats==read('banks')['judgments'] and tally==read('banks')['files'],'inconsistent bank ledger')
    second=collections.Counter()
    seen=set()
    for oid,block,k,values in rows(root,'retry'):
        seen.add(oid)
        if k=='agree':
            label='whole' if block=='0' else 'isolated'
            second[label]+=1
            second[label+'_judgments']+=len(json.loads(values))
    require(seen==retry==set(read('boundaries')['files']),'unreconciled bank')
    require({r[0] for r in rows(root,'contrasts')}=={r[0] for r in rows(root,'bank-results') if r[1]=='disagree'},'disagreement inventory')
    require(sum(read('witnesses')['counts'].values())+evidence['contrasts']['paired-mismatches']==stats['mismatched'],'mismatch reconciliation')
    return dict(cutoff=source['cutoff_utc'],sha256=digests,second_pass=second,
        native=stats,lean=read('kernel')['files'],windows=read('variants')['rows'],
        scope='Every indexed native and Lean source has a disposition. See AUDIT.md for execution and trust limits.')

def check(root):
    value=json.loads((root/'audit.json').read_text())
    require(value==summarize(root),'stale audit summary')
    return value

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('registry',type=Path,nargs='?',default=PINS)
    a=p.parse_args()
    dump(a.registry/'audit.json',summarize(a.registry))
    print('PASS',check(a.registry)['second_pass'])
