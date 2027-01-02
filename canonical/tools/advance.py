"""Recheck the separate post-census delta without publishing path inventories."""
from collections import Counter
from pathlib import Path
import argparse, hashlib, json, re, tempfile
from intake import check_branch_base, PINS, git, dump
from evidence import stream
from banks import evaluate, execute
from replay import WORK, require

def validate(root):
    snapshot=json.loads((root/'manifest.json').read_bytes())
    queue=json.loads((root/'advances.json').read_bytes())
    blobs=set()
    for key,item in queue['changes'].items():
        base,tip=item['base'],item['tip']
        check_branch_base(snapshot,queue,key,item)
        git('merge-base','--is-ancestor',base,tip)
        require(git('rev-parse',tip+'^{tree}').decode().strip()==item['tree'],key)
        require(int(git('rev-list','--count',base+'..'+tip))==item['commits'],key)
        rows=git('diff','--raw','--no-abbrev','--no-renames','-z',base,tip).split(b'\0')
        paths=Counter(info.split()[-1].decode() for info in rows[:-1:2])
        require(paths==item['paths'],key)
        batches=[rows]
        mids=item.get('checkpoints',[]) or ([item['intermediate']] if 'intermediate' in item else [])
        if mids:
            chain=[base,*mids,tip]
            for start,end in zip(chain,chain[1:]):
                git('merge-base','--is-ancestor',start,end)
                batches.append(git('diff','--raw','--no-abbrev','--no-renames','-z',start,end).split(b'\0'))
        for batch in batches:
            for info,path in zip(batch[::2],batch[1::2]):
                _,mode,_,oid,_=info.split()
                if mode.startswith(b'100') and path.endswith(b'.obl'):
                    blobs.add(oid.decode())
    return sorted(blobs)

def unpaired(oid,source):
    status,rows=execute(source)
    require(status=='disagree',oid)
    witnesses={}
    for i,row in enumerate(rows):
        if row['satisfied']:
            continue
        e=row['evidence']
        if 'collision' in e:
            label,values='collision',e['collision']
        elif 'least_false' in e:
            label,values='both',[e['least_false'],e['least_true']]
        elif 'least_witness' in e:
            label,values='forced',[e['least_witness']]
        elif 'decoder' in e:
            label,values='decoder',[e['attained_classes']]
        elif e=={'status':'infeasible'}:
            label,values='infeasible',[]
        elif row['head'] in ('build','compile','perp','derive'):
            # Bind the exact proof object without publishing user-defined formulas.
            raw=json.dumps(e,sort_keys=True,separators=(',',':')).encode()
            witnesses[str(i)]=[row['head'],hashlib.sha256(raw).hexdigest()]
            continue
        else:
            raise ValueError(oid,i,list(e))
        require(all(type(k) is int and k>=0 for k in values),oid)
        witnesses[str(i)]=[label,*values]
    return witnesses

def compare(results,collect=False):
    # Require byte equality except for model name and the requested polarity.
    sources=dict(stream(results))
    def normalize(oid):
        data=re.sub(rb'(?m)^model [a-zA-Z0-9_]+ ',b'model _ ',sources[oid],count=1)
        return re.sub(rb'(?m)^(prove|refute)\s',b'? ',data)
    def verdicts(item):
        return [(r[0],r[2]) for r in item['judgments']]
    groups={}
    for oid,item in results.items():
        if item['status']=='agree':
            groups.setdefault(normalize(oid),[]).append(oid)
    for oid,item in results.items():
        if item['status'] in ('type','multiple-models','other'):
            require(item==dict(status=item['status'],controls=0,judgments=[]),oid)
            require(execute(sources[oid])==(item['status'],[]),oid)
            continue
        if item['status']=='disagree':
            item['matching_banks']=sorted(k for k in groups.get(normalize(oid),[])
                                         if verdicts(item)==verdicts(results[k]))
            if not item['matching_banks']:
                if collect:
                    item['witnesses']=unpaired(oid,sources[oid])
                missing={str(i) for i,r in enumerate(item['judgments']) if not r[3]}
                require(set(item['witnesses'])==missing and missing,oid)
        require(item['controls']==len(item['judgments']) and item['status'] in ('agree','disagree'),oid)

def evaluate_large(oid,data):
    from retry import large
    status,rows=large(data)
    flipped,n=re.subn(rb'(?m)^(\s*)(prove|refute)\b',
        lambda m:m[1]+(b'prove' if m[2]==b'refute' else b'refute'),data)
    other,control=large(flipped)
    require(status=='agree' and other=='disagree' and len(rows)==n==len(control)>0,oid)
    require(all(x[0]==y[0] and x[1]!=y[1] and x[2]==y[2] and x[3]!=y[3]
                for x,y in zip(rows,control)),oid)
    return dict(status=status,controls=n,judgments=rows,resource_class='90 CPU seconds')

def run(root):
    with tempfile.TemporaryDirectory(dir=WORK) as tmp:
        results={}
        for oid in validate(root):
            data=git('cat-file','blob',oid)
            if oid=='9f9653b399dd6d89929995af4bfd3d1d3d946b18':
                results[oid]=evaluate_large(oid,data)
                continue
            _,label,controls,rows=evaluate((oid,data,Path(tmp)))
            results[oid]=dict(status=label,controls=controls,judgments=rows)
    compare(results,collect=True)
    dump(root/'advance-native.json',results)
    print(Counter(v['status'] for v in results.values()),sum(v['controls'] for v in results.values()))

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('registry',type=Path,nargs='?',default=PINS)
    run(p.parse_args().registry)
