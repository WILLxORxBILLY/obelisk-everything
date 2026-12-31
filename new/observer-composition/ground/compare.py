"""Replay the Guarded instrument from peer source against the published native hashes."""
import os,sys
from pathlib import Path
sys.path[:0]=['peer','../witness/peer']
from guard import CASES,compile_case,csv,interpreter,digest,json
for key,expected in zip(CASES,Path("peer/guard.log").read_text().splitlines(),strict=True):
    raw,q,h,v,nxt,cost=compile_case(key)
    n=interpreter(os.environ['B'],raw,q)
    z=[key,csv(v),nxt,*cost,len(raw),sum(map(len,q.values())),n,digest(raw),h,digest(json.dumps(q,sort_keys=True).encode())]
    assert ' '.join(map(str,z))==expected
    print("Blueprint replay",key,cost,nxt,"all hashes and native reversals passed",flush=True)
