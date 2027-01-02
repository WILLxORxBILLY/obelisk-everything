"""Convert replays to a name correspondence ledger. Retain only opaque identifiers."""
from pathlib import Path
import collections, hashlib, json, re, sys
from audit import rows
from intake import PINS, dump
from replay import require
from evidence import AX,token

def build(root,logs):
    names=collections.defaultdict(set)
    modules={}
    def record(oid,key,axioms):
        axioms=set(axioms)-{''}
        allowed=['propext','Classical.choice','Quot.sound']
        require(axioms<=set(allowed),'nonstandard axiom')
        mask=sum(1<<i for i,x in enumerate(allowed) if x in axioms)
        names[key].add((oid,mask))
    for file in logs:
        for line in file.read_text().splitlines():
            ok=re.fullmatch(r'(\S+) ([a-f0-9]{40}) (\d+) True',line)
            if ok:
                modules[ok[2]]=int(ok[3])
            row=re.fullmatch(r'checked ([a-f0-9]{40}) ([a-f0-9]{32}) (.*)',line)
            if row:
                record(row[1],row[2],row[3].split(', '))
            ax=AX.fullmatch(line.encode())
            if ax and ax[1]==b'CarbonHelixStudy.every_cyclic_sp4_splits_in_cl2':
                record('938e5e2c72c5bff648f23d4ee17b5c46efa63bd8',token(ax[1]),(ax[2] or b'').decode().split(', '))
    specs={k:json.loads((PINS.parent/'proofs'/k).read_text()) for k in ['recheck.json','extended.json','corners.json','framework.json']}
    needed=set().union(*(set(v.values()) for v in specs.values()))
    require(needed<=modules.keys(),'Missing module replay')
    incomplete=collections.defaultdict(list)
    clean=collections.Counter()
    for oid,line,key,m,a in rows(root,'reports'):
        if int(m)&8:
            incomplete[key].append([oid,int(line)])
        elif int(m)<8:
            clean[key]+=1
    output={k:dict(incomplete=v,other_mentions=clean[k],checked_names=sorted(names[k])) for k,v in sorted(incomplete.items())}
    summary=dict(scope='Name links only. Different source versions and different hypotheses can share one printed name.',
        modules={o:modules[o] for o in sorted(needed)},hits=sum(bool(r['checked_names']) for r in output.values()),
        correspondence=output)
    dump(root/'prooflogs.json',summary)
    print(len(needed),'distinct replayed source blobs',len(incomplete),'names with sorryAx',summary['hits'],'with a rechecked namesake')

if __name__=='__main__':
    build(Path(sys.argv[1]),[Path(p) for p in sys.argv[2:]])
