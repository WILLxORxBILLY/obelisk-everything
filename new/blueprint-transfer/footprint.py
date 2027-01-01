"""Match every live call to a judgment-tested input and price its expanded CLI source."""
import json
from collections import Counter,defaultdict
from compile24 import P,step,pin
from ledger import measures
from trials import digest
def records(k):
    return [json.loads(l) for l in (P/f'evidence/{k}.jsonl').read_text().splitlines()]
def main():
    frames={v['src']:v for v in records('frames') if not v['failed']}
    assert len(frames)==1840
    calls=Counter()
    spans=defaultdict(list)
    kinds=defaultdict(list)
    templates={(b,k):step(b,k) for b in 'EU' for k in (True,False)}
    for row,log in zip(records('native'),(P/'evidence/live.jsonl').read_bytes().splitlines(keepends=True),strict=True):
        assert digest(log)==row['transfer']
        trial=json.loads(log)
        b=trial['bank']
        total=Counter()
        for name,back in [('forward',False),('inverse',True)]:
            for event in trial[name]:
                resident=[x[:] for x in trial['installed']]
                resident[7]=event[5:7]
                assert resident[9]==event[11:13]
                text=templates[b,back].replace('@INPUT@',pin(b,resident,event[7],None if back else event[0]))
                src=digest(text.encode())
                assert frames[src]['packet']==event and len(frames[src]['flips'])==1
                calls[src]+=1
                total.update(measures(text))
                total.update(bytes=len(text.encode()))
        for k,n in total.items():spans[b,k].append(n)
    assert sum(calls.values())==12672 and set(calls)==set(frames)
    print('12672 reconstructed live requests covered by all 1840 admitted native inputs with verified reversed judgments')
    for b in 'EU':
        for t,k in sorted(spans):
            if t==b:
                v=spans[t,k]
                print(b,k,min(v),max(v),sum(v))
if __name__=='__main__':main()

