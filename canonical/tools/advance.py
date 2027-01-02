"""Recheck the separate post-census delta without publishing path inventories."""
from collections import Counter
from pathlib import Path
import argparse, json, re, tempfile
from intake import PINS, git, dump
from banks import evaluate
from replay import WORK, require

def validate(root):
    snapshot=json.loads((root/'manifest.json').read_bytes())
    queue=json.loads((root/'advances.json').read_bytes())
    blobs=set()
    for key,item in queue['changes'].items():
        base,tip=item['base'],item['tip']
        require(snapshot['refs'][key]['oid']==base,key)
        git('merge-base','--is-ancestor',base,tip)
        require(git('rev-parse',tip+'^{tree}').decode().strip()==item['tree'],key)
        require(int(git('rev-list','--count',base+'..'+tip))==item['commits'],key)
        rows=git('diff','--raw','--no-abbrev','--no-renames','-z',base,tip).split(b'\0')
        paths=Counter(info.split()[-1].decode() for info in rows[:-1:2])
        require(paths==item['paths'],key)
        for info,path in zip(rows[::2],rows[1::2]):
            _,mode,_,oid,_=info.split()
            if mode.startswith(b'100') and path.endswith(b'.obl'):
                blobs.add(oid.decode())
    return sorted(blobs)

def compare(results):
    # Require byte equality except for model name and the requested polarity.
    def normalize(oid):
        data=re.sub(rb'(?m)^model [a-zA-Z0-9_]+ ',b'model _ ',git('cat-file','blob',oid),count=1)
        return re.sub(rb'(?m)^(prove|refute)\s',b'? ',data)
    def verdicts(item):
        return [(r[0],r[2]) for r in item['judgments']]
    groups={}
    for oid,item in results.items():
        if item['status']=='agree':
            groups.setdefault(normalize(oid),[]).append(oid)
    for oid,item in results.items():
        if item['status']=='disagree':
            item['matching_banks']=sorted(k for k in groups.get(normalize(oid),[])
                                         if verdicts(item)==verdicts(results[k]))
            require(item['matching_banks'],oid)
        require(item['controls']==len(item['judgments']) and item['status'] in ('agree','disagree'),oid)

def run(root):
    with tempfile.TemporaryDirectory(dir=WORK) as tmp:
        results={}
        for oid in validate(root):
            _,label,controls,rows=evaluate((oid,git('cat-file','blob',oid),Path(tmp)))
            results[oid]=dict(status=label,controls=controls,judgments=rows)
    compare(results)
    dump(root/'advance-native.json',results)
    print(Counter(v['status'] for v in results.values()),sum(v['controls'] for v in results.values()))

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('registry',type=Path,nargs='?',default=PINS)
    run(p.parse_args().registry)
