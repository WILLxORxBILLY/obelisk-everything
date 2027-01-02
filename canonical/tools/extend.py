"""Replay missing native inputs after an independently audited baseline."""
import collections, json, tempfile
from pathlib import Path
from advance import validate, evaluate, evaluate_large, compare, WORK, PINS
from intake import dump
from evidence import stream
from replay import require

def run():
    dest=PINS/'current/native.json'
    prior=json.loads((PINS/'advance-native.json').read_bytes())
    results=json.loads(dest.read_bytes()) if dest.exists() else {}
    ids=set(validate(PINS))
    require(not results.keys() & prior.keys() and (results.keys()|prior.keys()) <= ids,'changed baseline')
    todo=ids-prior.keys()-results.keys()
    print(len(todo),'new native sources',flush=True)
    with tempfile.TemporaryDirectory(dir=WORK) as tmp:
        for i,(oid,data) in enumerate(stream(todo)):
            _,label,n,rows=evaluate((oid,data,Path(tmp)))
            if label in ('timeout','runtime','limit'):
                try:
                    results[oid]=evaluate_large(oid,data)
                except (AssertionError,ValueError,RuntimeError,SystemExit):
                    results[oid]=dict(status=label,controls=n,judgments=rows)
            else:
                results[oid]=dict(status=label,controls=n,judgments=rows)
            if i%50==49:
                dump(dest,results)
                print(i+1,flush=True)
    dump(dest,results)
    print(collections.Counter(v['status'] for v in results.values()),sum(v['controls'] for v in results.values()),flush=True)
    compare(results,collect=True)
    dump(dest,results)

if __name__=='__main__':
    run()
