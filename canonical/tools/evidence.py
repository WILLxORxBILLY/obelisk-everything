"""Relate observed judgments, source variants and archive reports by pinned object and line."""
import argparse, collections, gzip, hashlib, json, re, subprocess as sp
from pathlib import Path
from intake import PINS, ROOT, git, dump, compressed

def stream(oids):
    p=sp.Popen(['git','--no-lazy-fetch','cat-file','--batch'],cwd=ROOT,stdin=sp.PIPE,stdout=sp.PIPE)
    for oid in sorted(oids):
        p.stdin.write((oid+'\n').encode())
        p.stdin.flush()
        parts=p.stdout.readline().split()
        if parts[:2]!=[oid.encode(),b'blob']:
            raise SystemExit('Missing blob '+oid)
        data=p.stdout.read(int(parts[2]))
        if p.stdout.read(1)!=b'\n':
            raise SystemExit('Git framing')
        yield oid,data
    p.stdin.close()
    if p.wait():
        raise SystemExit('Git object failure')

def token(data):
    return hashlib.sha256(data).hexdigest()[:32]

def bank_comparison(root):
    banks={}
    with gzip.open(root/'bank-results.tsv.gz','rt') as rows:
        for row in rows:
            o,k,n,v=row.split('\t')
            banks[o]=(k,json.loads(v))
    keys=collections.defaultdict(list)
    for o,data in stream(banks):
        # Drop only the initial model identifier and the submitted clause polarities.
        data=re.sub(rb'(?m)^model [a-zA-Z0-9_]+ ',b'model _ ',data,count=1)
        key=token(re.sub(rb'(?m)^(prove|refute)\s',b'? ',data))
        keys[key].append(o)
    results=[]
    summary=collections.Counter()
    for key,ids in sorted(keys.items()):
        for oid in ids:
            status,claims=banks[oid]
            if status!='disagree':
                continue
            matched=sum(c[3] for c in claims)
            candidates=[]
            for other in ids:
                ok,comparison=banks[other]
                if ok=='agree' and len(comparison)==len(claims) and all(
                    (x[0],x[2])==(y[0],y[2]) for x,y in zip(claims,comparison)):
                    candidates.append(other)
            if candidates:
                kind='paired'
            elif all(c[0]=='force' and c[1]=='prove' for c in claims):
                kind='force-requests'
            else:
                kind='unpaired'
            summary[kind]+=1
            summary[kind+'-mismatches']+=len(claims)-matched
            results.append([oid,kind,key,','.join(candidates),str(matched),str(len(claims)-matched)])
    return summary,compressed(root/'contrasts.tsv.gz',sorted(results))

def logs(root,snap):
    private=Path(git('rev-parse','--absolute-git-dir').decode().strip())/'obelisk-custody'/snap['cutoff_utc']
    ids=set()
    for line in gzip.open(private/'custody.tsv.gz','rt'):
        oid,mask,mode,path=line.split('\t')
        if mode.startswith('100') and json.loads(path).lower().endswith(('.log','.axioms','.out','.txt')):
            ids.add(oid)
    proc=git('--no-lazy-fetch','cat-file','--batch-check',data=('\n'.join(sorted(ids))+'\n').encode())
    need=[x.split()[0] for x in proc.splitlines() if x.endswith(b'missing')]
    for i in range(0,len(need),300):
        git('-c','fetch.negotiationAlgorithm=noop','fetch','--quiet','--no-tags','--no-write-fetch-head','--refmap=','--stdin','origin',
            data=b'\n'.join(need[i:i+300])+b'\n')
    return ids

AX=re.compile(rb"^'([^'\n]+)' (?:does not depend on any axioms|depends on axioms: \[([^\]\n]*)\])\s*$",re.M)
def reports(root,snap):
    files=logs(root,snap)
    reports=[]
    counts=collections.Counter()
    for oid,data in stream(files):
        off=0
        line=1
        for hit in AX.finditer(data):
            line+=data.count(b'\n',off,hit.start())
            off=hit.start()
            names=sorted(set((hit[2] or b'').split(b', '))-{b''})
            bits=sum(1<<i for i,x in enumerate([b'propext',b'Classical.choice',b'Quot.sound']) if x in names)
            if b'sorryAx' in names:
                bits|=8
            if set(names)-{b'propext',b'Classical.choice',b'Quot.sound',b'sorryAx'}:
                bits|=16
            reports.append((oid,str(line),token(hit[1]),str(bits),token(b'\0'.join(names))))
            counts[bits]+=1
    info=dict(files=len(files),report_files=len({r[0] for r in reports}),lines=len(reports),
        name_keys=len({r[2] for r in reports}),masks=counts)
    return info,compressed(root/'reports.tsv.gz',reports)

def main(root):
    snapshot=json.loads((root/'manifest.json').read_text())
    counts,sha=bank_comparison(root)
    print(counts,flush=True)
    records,receipt=reports(root,snapshot)
    print(records,flush=True)
    dump(root/'evidence.json',dict(cutoff=snapshot['cutoff_utc'],contrasts=counts,
        archived=records,sha256={'contrasts.tsv.gz':sha,'reports.tsv.gz':receipt},
        scope='Matched evaluator outputs or historical mentions. Archive name equality cannot certify a declaration.'))

if __name__=='__main__':
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('registry',type=Path,nargs='?',default=PINS)
    main(ap.parse_args().registry)
