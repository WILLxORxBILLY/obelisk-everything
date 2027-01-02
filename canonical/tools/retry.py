"""Bounded second pass for large banks and independent models. No source mutation."""
from pathlib import Path
import gzip, json, re, subprocess as sp, sys, tempfile, hashlib
from banks import BIN, WORK, PINS, git, dump, compressed

def large(src):
    with tempfile.TemporaryDirectory(dir=WORK) as wd:
        path=Path(wd)/'bank.obl'
        path.write_bytes(src)
        try:
            with (Path(wd)/'receipt').open('w+b') as out:
                r=sp.run(['prlimit','--as=3221225472','--cpu=90','--fsize=134217728','--core=0',
                          '--',BIN,'run',path],stdout=out,stderr=sp.PIPE,timeout=180)
                if r.returncode==0 or (r.returncode==2 and b'did not match computed verdict' in r.stderr):
                    out.seek(0)
                    rows=json.load(out)['payload']['result']['judgments']
                    return ['agree' if r.returncode==0 else 'disagree',
                        [[j['head'],j['mode'],j['verdict'],int(j['satisfied'])] for j in rows]]
                for key,frag in [('memory',b'memory allocation'),('mask',b'truth mask'),
                                 ('arity',b'arguments'),('type',b'type'),('syntax',b'expected')]:
                    if frag in r.stderr:
                        return [key,[]]
                return ['interrupted' if r.returncode<0 else 'unresolved',[]]
        except sp.TimeoutExpired:
            return ['timeout',[]]

def main(root):
    cache=WORK/('retry-'+hashlib.sha256(BIN.read_bytes()+Path(__file__).read_bytes()).hexdigest())
    cache.mkdir(mode=0o700,exist_ok=True)
    rows=[]
    for line in gzip.open(root/'bank-results.tsv.gz','rt'):
        oid,status,*_=line.split('\t')
        if status in ('agree','disagree'):
            continue
        data=git('--no-lazy-fetch','cat-file','blob',oid)
        blocks=re.split(rb'(?m)(?=^model )',data)[1:]
        for ix,src in enumerate(blocks if len(blocks)>1 else [data]):
            block=str(ix+1 if len(blocks)>1 else 0)
            receipt=cache/(oid+'.'+block)
            if not receipt.exists():
                record=large(src)
                receipt.write_text(json.dumps(record))
            status,results=json.loads(receipt.read_bytes())
            print(oid[:10],block,status,len(results),flush=True)
            rows.append([oid,block,status,json.dumps(results,separators=(',',':'))])
    print(compressed(root/'retry.tsv.gz',rows))
if __name__=='__main__':
    main(Path(sys.argv[1]) if len(sys.argv)>1 else PINS)
