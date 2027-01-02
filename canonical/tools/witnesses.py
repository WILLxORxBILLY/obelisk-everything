"""Retain numerical witnesses for each mismatch without a matched bank."""
import collections, gzip, json, sys
from pathlib import Path
from banks import PINS, execute, git, compressed, dump
from replay import require

def witnesses(root):
    counters=collections.Counter()
    def rows():
        with gzip.open(root/'contrasts.tsv.gz','rt') as f:
            for line in f:
                oid,kind,_,__,___,mismatches=line.split('\t')
                if kind=='paired':
                    continue
                status,clauses=execute(git('cat-file','blob',oid))
                require(status=='disagree' and sum(not c['satisfied'] for c in clauses)==int(mismatches),oid)
                for i,c in enumerate(clauses):
                    if c['satisfied']:
                        continue
                    e=c['evidence']
                    if 'collision' in e:
                        label='collision'
                        ids=e['collision']
                    elif 'least_false' in e:
                        label='both'
                        ids=[e['least_false'],e['least_true']]
                    elif 'least_witness' in e:
                        label='forced'
                        ids=[e['least_witness']]
                    elif 'decoder' in e:
                        label='decoder'
                        ids=[e['attained_classes']]
                    else:
                        raise ValueError(oid)
                    require(all(type(k) is int and k>=0 for k in ids),'not a public numerical witness')
                    counters[label]+=1
                    yield [oid,str(i),label,','.join(map(str,ids))]
    digest=compressed(root/'witnesses.tsv.gz',rows())
    dump(root/'witnesses.json',dict(sha256=digest,counts=counters))
    print(counters)

if __name__=='__main__':
    witnesses(Path(sys.argv[1]) if len(sys.argv)>1 else PINS)
