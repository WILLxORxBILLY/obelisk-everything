"""Run reviewed Fundamental's data-only 'run' path. Keep receipts private."""
import argparse, collections, concurrent.futures, gzip, hashlib, json, os, re, subprocess, tempfile
from pathlib import Path
from intake import PINS, compressed, git, dump
from replay import RUST, WORK
BIN=RUST/"target/release/obelisk-lang"

def execute(data):
    with tempfile.TemporaryDirectory(dir=WORK) as tmp:
        path=Path(tmp)/'bank.obl'
        path.write_bytes(data)
        try:
            with (Path(tmp)/'out').open('w+b') as out:
                p=subprocess.run(['prlimit','--as=805306368','--cpu=15','--fsize=67108864',
                    '--core=0','--',BIN,'run',path],cwd=tmp,env={'PATH':os.defpath},
                    stdout=out,stderr=subprocess.PIPE,timeout=30)
                out.seek(0)
                if p.returncode in (0,2) and out.peek(1):
                    result=json.load(out)['payload']['result']
                    return ('agree' if p.returncode==0 else 'disagree'),result['judgments']
        except subprocess.TimeoutExpired:
            return 'timeout',[]
        for key,frag in [('mask','truth mask'),('arity','arguments'),('multiple-models',"token 'model'"),
                         ('type','type'),('syntax','expected'),('binding','unknown'),('limit','memory allocation')]:
            if frag.encode() in p.stderr:
                return key,[]
        return ('runtime' if p.returncode<0 else 'other'),[]

def evaluate(task):
    oid,data,cache=task
    receipt=cache/oid
    if receipt.is_file():
        return json.loads(receipt.read_bytes())
    status,rows=execute(data)
    labels=[]
    for i,r in enumerate(rows):
        if r['index']!=i or r['mode'] not in ('prove','refute') or not re.fullmatch('[a-zA-Z_0-9]+',r['head']):
            raise ValueError(oid)
        labels.append([r['head'],r['mode'],r['verdict'],int(r['satisfied'])])
    controls=0
    if rows:
        # Verdict clauses are not definitions. Compare all outputs under a joint
        # polarity reversal, retaining only fully aligned controls.
        flipped,n=re.subn(rb'(?m)^(\s*)(prove|refute)\b',lambda m:m[1]+(b'prove' if m[2]==b'refute' else b'refute'),data)
        if n==len(rows):
            _,test=execute(flipped)
            if len(test)==n and all(a['head']==b['head'] and a['mode']!=b['mode'] and
                a['satisfied']!=b['satisfied'] and a['verdict']==b['verdict'] and
                a['evidence']==b['evidence'] for a,b in zip(rows,test)):
                controls=n
    record=[oid,status,controls,labels]
    tmp=receipt.with_suffix('.tmp')
    tmp.write_text(json.dumps(record))
    tmp.replace(receipt)
    return record

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('registry',type=Path,nargs='?',default=PINS)
    parser.add_argument('--jobs',type=int,default=3)
    args=parser.parse_args()
    root=args.registry
    cache=WORK/('bank-'+hashlib.sha256(BIN.read_bytes()+Path(__file__).read_bytes()).hexdigest())
    cache.mkdir(exist_ok=True,mode=0o700)
    ids=[]
    with gzip.open(root/'anchors.tsv.gz','rt') as src:
        for line in src:
            oid,fmt,kind,_=line.split('\t')
            if fmt=='obl' and kind=='source':
                ids.append(oid)
    def tasks():
        p=subprocess.Popen(['git','--no-lazy-fetch','cat-file','--batch'],stdin=subprocess.PIPE,stdout=subprocess.PIPE)
        for oid in ids:
            p.stdin.write((oid+'\n').encode())
            p.stdin.flush()
            header=p.stdout.readline().split()
            if header[:2]!=[oid.encode(),b'blob']:
                raise SystemExit('Fetch the pinned blob '+oid)
            data=p.stdout.read(int(header[2]))
            if p.stdout.read(1)!=b'\n':
                raise SystemExit('bad stream')
            yield oid,data,cache
        p.stdin.close()
        if p.wait():
            raise SystemExit('cat-file failed')
    counts=collections.Counter()
    heads=collections.Counter()
    nums=collections.Counter()
    def results():
        with concurrent.futures.ThreadPoolExecutor(args.jobs) as pool:
            for i,(oid,status,n,labels) in enumerate(pool.map(evaluate,tasks()),1):
                counts[status]+=1
                nums['joint_flip_controls']+=n
                nums['empty_success']+=int(status=='agree' and not labels)
                for head,mode,verdict,sat in labels:
                    heads[head]+=1
                    nums['matched' if sat else 'mismatched']+=1
                if i%1000==0:
                    print(i,counts,nums,flush=True)
                yield [oid,status,str(n),json.dumps(labels,separators=(',',':'))]
    sha=compressed(root/'bank-results.tsv.gz',results())
    info=dict(files=counts,judgments=nums,heads=heads,sha256=sha,
              scope='Fundamental with stand-in. Per-blob outcomes in evaluator order. Joint reversal only.')
    dump(root/'banks.json',info)
    print(info)
if __name__=='__main__':
    main()
