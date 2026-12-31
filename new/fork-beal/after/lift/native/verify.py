"""Report 15. Verified stationary selector and charged PairFold native pipeline."""
import argparse
from itertools import product
import json
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory

HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parents[2]/"native"))
sys.path.insert(0,str(HERE.parent))
import replay
from replay import check,sha
import pair
BIN="b22ccb27b1bec7737ba31a36884b184b3ae9c62c18ac21b091aa79e704750606"
PIN="fc4906e4fd69126e2f9963921b5191199cdf1e13eb1a2f1e5d0b882ae5807352"
def certified(args):
    binary=args.binary.resolve()
    path=HERE/'Choose.obl'
    check(sha(path.read_bytes())==PIN,"source pin")
    with TemporaryDirectory() as d:
        test=replay.Replay(args,d)
        values=test.native("Choose")
        export=Path(d)/"Choose.lean"
        payload=json.loads(subprocess.check_output([binary,"certify",path,export],cwd=d))["payload"]
        proof=payload["result"].pop("lean_kernel")
        baseline=json.loads(path.with_suffix(".json").read_bytes())["payload"]
        baseline["result"].pop("lean_kernel",None)
        check(payload==baseline and payload["result"]["all_satisfied"],"payload")
        raw=export.read_bytes()
        check(raw==(Path(d)/"Raw.lean").read_bytes(),"raw mismatch")
        test.evidence("Choose.raw.lean",raw)
        n=len(payload["result"]["judgments"])+1
        check(proof["theorems_checked"]==n and proof["certificate_sha256"]==sha(raw),"certificate")
        check(proof["axiom_output"]==path.with_suffix(".lean.log").read_text().splitlines(),"reports")
        print("Unedited certify exit 0 with StandardReplay.",n,"theorems. SHA256",sha(raw))
        return values

def main(args):
    check(sha(args.binary.resolve().read_bytes())==BIN,"CLI pin")
    print("obelisk-lang",BIN)
    replay.HERE=HERE
    return certified(args)

def gate_run(test,name,src):
    b=src.encode()
    (test.work/name).write_bytes(b)
    out,_=test.run(test.binary,"run",name)
    doc=json.loads(out)['payload']
    check(doc['input']['source_sha256']==sha(b),'native input')
    return doc['result']['values'],sha(out)
def read(test,need,actual,values,armed):
    head,body=emit.contact(need,actual,values,armed)
    z,digest=gate_run(test,'Tap.obl',head+body)
    payload=[sum(z[f'bit{i}'][j]<<i for i in range(22)) for j in range(2)]
    assert z['seen']==armed
    assert z['ok4']==[int(armed[j] and need[j]==actual[j]) for j in range(2)]
    assert payload==[v*k for v,k in zip(values,armed)]
    for k in 'AB':assert z['rest'+k]['answers']==json.loads(head.split('compare = ')[1].split('\n')[0])[5+'AB'.index(k)]
    return dict(need=need,actual=actual,armed=armed,confirmed=z['ok4'],payload=payload,
                src=sha((head+body).encode()),digest=digest)
def check_pipeline(args,values):
    doc=json.loads((HERE.parent/'pair.json').read_text())
    records=[]
    costs=[]
    p=emit.contact([1,2],[1,4],[17,67],[1,1])
    assert ''.join(p)==(HERE/'Tap.obl').read_text()
    body=p[1]
    with TemporaryDirectory() as d:
        ctrl=replay.Replay(args,d)
        streams={tuple(z['taps']):[] for z in doc['chosen']}
        for j,w in enumerate(doc['masks']):
            assert list(map(lambda i:values[f'a{i}'][j],range(1,6)))==w['bits']
            active=values['ready'][j]
            S=([1 if values['o1'][j] else 5,2 if values['i2'][j] else 4] if active else [])
            assert S==w['sel']==list(pair.select(w['bits']))
            S=tuple(S)
            if not S:continue
            assert all(w['bits'][i-1] for i in S)
            x=[(7*k+j)%9 for k in range(21)]
            original=x
            allread=[]
            taps=[]
            for tick in range(5):
                # Independent trusted sensor interface. No unqueried values enter the controller.
                x=pair.tick(x)
                need=[5*tick+i for i in S]
                inputs=[sum(a for (_,z),a in zip(pair.slots,x) if z<i) for i in S]
                result=read(ctrl,need,need,inputs,[1,1])
                if result['confirmed']!=[1,1]:raise ValueError('incomplete prefix')
                taps.append(result)
                allread.extend(result['payload'])
            streams[S].append((original,pair.margins(original)[:-1]+allread))
            records.append(dict(mask=w['bits'],taps=S,source=original,records=taps))
        assert len(records)==18
        print('18 native mask schedules, 90 ticks, 180 protected scalars. 14 blocked before acquisition.')
        print('Tap common body',sha(body.encode()),'turns',body.count('turn('),
              'other',body.count('other('),'change',body.count('change('),'comparisons',body.count('compare('))
        bad=[]
        for p in doc['chosen']:
            S=tuple(p['taps'])
            for o in p['omissions']:
                j=o['slot']
                b0=j%2
                need=[5*(j//2)+a for a in S]
                wrong=list(need)
                wrong[b0]=5*(j//2)+3
                disabled=[1,1]
                disabled[b0]=0
                old=o['first'][j-b0:j-b0+2]
                injected=o['second'][j-b0:j-b0+2]
                omit=read(ctrl,need,need,old,disabled)
                subst=read(ctrl,need,wrong,injected,[1,1])
                forged=read(ctrl,need,need,injected,[1,1])
                assert omit['confirmed']==subst['confirmed']==disabled and forged['confirmed']==[1,1]
                bad.append(dict(pair=S,slot=j,omit=omit,replace=subst,forged=forged))
                streams[S].extend([(o['left'],o['margins'][:-1]+o['first']),
                                   (o['right'],o['margins'][:-1]+o['second'])])
        print('40 omitted, 40 wrong slot, 40 same-tag false payloads. Only the false trusted ingress evades the guard.')

        for p in doc['chosen']:
            S=tuple(p['taps'])
            data=streams[S]
            data.extend((x,pair.vector(x,S)) for x in pair.ident(21))
            rows=[v for _,v in data]
            fake=rows[0].copy()
            fake[11]=4095*4
            E,meta=emit.inverse(p,rows+[fake],4095)
            src=E.finish()
            z,digest=gate_run(ctrl,"Inverse.obl",src)
            result=emit.unpack(z,meta)
            assert z[meta['accepted']]==[1]*len(rows)+[0]
            for i,(expected,v) in enumerate(data):
                assert sum(expected)<=4095
                assert list(result[i])==[p['divide']*c for c in expected]
                assert pair.vector(expected,S)==v
            costs.append(dict(taps=S,src=sha(src.encode()),reply=digest,trials=len(rows)+1,bytes=len(src.encode()),
                              **{k:meta[k] for k in ['width','inputs','sums','products']},denominator=p['divide']))
            print('Native inverse',S,len(rows),'nonnegative, 1 impossible. Source bytes',len(src),
                  'integer width',meta['width'],'change',meta['products'],'other',meta['sums'])
        evidence=dict(schedule=records,invalid=bad,inverse=costs)
        ctrl.evidence("runs.json",(json.dumps(evidence,separators=(',',':'))+'\n').encode())

if __name__=='__main__':
    sys.path.insert(0,str(HERE))
    import emit
    parser=argparse.ArgumentParser()
    parser.add_argument("binary",type=Path)
    parser.add_argument("--kernel",type=Path,required=True)
    parser.add_argument("--record",action="store_true")
    args=parser.parse_args()
    check_pipeline(args,main(args))
    print("PASS")
