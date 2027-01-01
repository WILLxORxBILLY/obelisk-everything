"""Check the compiler ledger independently on every emitted body."""
import re,json,zipfile
from pathlib import Path
from collections import Counter
D=Path(__file__).resolve().parent
def ledger():
    jobs=[json.loads(line) for line in (D/'evidence/jobs.jsonl').read_text().splitlines()]
    totals={}
    with zipfile.ZipFile(D/'native/routes.zip') as z:
        for j in jobs:
            label=j['label']; steps=j['graphSteps']; c=j['cut']; prep=int(j['prep']!=None)
            kind='all' if label.startswith('all') else 'ten'
            row=z.read(label+'.obl').decode()
            instructions=row.splitlines()[4:-7]
            body='\n'.join(instructions)
            costs=sum((Counter(a) for a in j['cost'].values()),Counter())
            assert costs['declarations']==len(instructions)==257+11*c+prep
            assert costs['multiply']==costs['read']==body.count('read(')==steps+73
            assert costs['compare']==body.count('compare(')==306+4*c+8*prep
            assert costs['word']==body.count('word(')==10 and 'produce(' not in row
            assert costs['sign']==body.count('"sign"')==12
            assert costs['graph']==costs['profile']==steps==2*c+9 and body.count('turn(')==2*steps
            assert costs['inverse']==body.count('"inv"')==c
            assert costs['change']==body.count('change(')==9
            assert costs['checkLanes']==335+2*c+10*prep
            assert costs['covers']==13+prep and costs['other']==body.count('other(')
            assert costs['other']==(57 if label[len(kind)]=='E' else 59)+prep
            assert body.count('enact(')==steps+73+12+c
            assert len(re.findall(r'^G[0-9]+ = turn\(',body,re.M))==steps
            assert sum(l.startswith(('prove','refute')) for l in row.splitlines())==7
            costs.update(bytes=j['bytes'],leaves=j['leafOccurrences'],writes=steps-1,
                         refusals=1,checks=7,entryMinus=j['inputSign'])
            totals.setdefault(kind,Counter()).update(costs)
    for k,t in totals.items():print(k,dict(sorted(t.items())))
    for c in range(5,11):
        group=[j for j in jobs if j['cut']==c and j['label'].startswith('all')]
        print('paid path',c,'routes',len(group),'source bytes',min(j['bytes'] for j in group),max(j['bytes'] for j in group))
    masks=Counter()
    for r in (D/'audit/traces.jsonl').read_text().splitlines():
        j=json.loads(r)
        if j['kind']=='all' and not j['mode']:masks[j['late_mask'].bit_count()]+=1
    print('late sign costs',sorted(masks.items()),'sum',sum(k*n for k,n in masks.items()))
if __name__=='__main__':ledger()
