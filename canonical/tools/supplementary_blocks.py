"""Evaluate each model block from a rejected supplementary bank independently."""
import json, re, tempfile
from pathlib import Path
from banks import evaluate, WORK
from evidence import stream
from intake import PINS, dump
from replay import require


def replay():
    sources=json.loads((PINS/'advance-native.json').read_bytes())
    rejects={oid for oid,item in sources.items() if item['status'] not in ('agree','disagree')}
    results={}
    with tempfile.TemporaryDirectory(dir=WORK) as tmp:
        for oid,src in stream(rejects):
            chunks=re.split(rb'(?m)(?=^model )',src)[1:]
            results[oid]=[]
            for i,chunk in enumerate(chunks if len(chunks)>1 else [src]):
                _,status,n,judgments=evaluate((oid+'-'+str(i),chunk,Path(tmp)))
                require(n==len(judgments),'control count')
                results[oid].append(dict(status=status,controls=n,judgments=judgments))
    return results


if __name__=='__main__':
    result=replay()
    dump(PINS/'supplementary-blocks.json',result)
    for oid,rows in result.items():
        print(oid[:9],[(r['status'],r['controls']) for r in rows])
