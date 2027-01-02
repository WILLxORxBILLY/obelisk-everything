"""Classify the exceptions in the historical-only native sample."""
import gzip,json,re,sys,tempfile
from pathlib import Path
from intake import PINS,git,dump
from replay import require, WORK
from banks import execute
from dialects import test, BIN, sp

def check(root):
    exceptions={}
    for line in gzip.open(root/'bank-results.tsv.gz','rt'):
        oid,k,n,v=line.split('\t')
        if k=='agree':
            continue
        data=git('cat-file','blob',oid)
        if k=='disagree':
            bad=[x['evidence'] for x in execute(data)[1] if not x['satisfied']]
            pairs=[[e['least_false'],e['least_true']] for e in bad]
            require(pairs==[[0,2],[2,0]],oid)
            exceptions[oid]=dict(free=pairs)
            continue
        with tempfile.TemporaryDirectory(dir=WORK) as tmp:
            path=Path(tmp)/'past.obl'
            path.write_bytes(data)
            r=sp.run([BIN,'run',path],capture_output=True,timeout=30)
            if r.returncode>0 and b"cannot shadow reserved 32-word dictionary token 'model'" in r.stderr:
                a,b=data.decode().split('}',1)
                count=test(path,a+'}'+re.sub(r'\bmodel\b','modelFlag',b))
                require(count==6,oid)
                exceptions[oid]=dict(renamed_model_binding=count)
            else:
                require(r.returncode>0 and b'cannot implicitly cast Profile to Port' in r.stderr,oid)
                exceptions[oid]=dict(rejection='profile-as-port')
    dump(root/'exceptions.json',exceptions)

if __name__=='__main__':
    check(Path(sys.argv[1]) if len(sys.argv)>1 else PINS/'earlier')
