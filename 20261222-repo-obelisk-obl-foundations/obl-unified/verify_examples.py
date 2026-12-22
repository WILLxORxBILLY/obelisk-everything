"""Compare rendered phone examples to recorded computational evidence."""
import json
from pathlib import Path
def data(name):return json.loads(Path(name+'.json').read_text())
pages=Path('tmp/pdfs/book.txt').read_text().split('\f')
def page(k):return pages[data('tmp/pdfs/plan')['dest'][k]-1]
traces=data('traces')
continuations=data('continuations')
for j,row in enumerate(traces[::10]):
    text=page('world'+str(j))
    assert 'Checkpoint  '+str(row['checkpoint']) in text
    assert 'Stored bits  '+row['key'] in text and 'Public replies  '+row['pub'] in text
    assert row['word'] in text and traces[10*j+1]['word'] in text
    cells=list(map(int,text.split('Next state\n')[1].split('World encoding')[0].split()))
    for k in range(4):
        w,b,x=continuations[40*j+k]
        assert [w,*cells[3*k:3*k+3]]==[row['checkpoint'],k,b,x]
for j in range(8):
    best=min(max(x[4 if j&2 else 3] for x in data('bounds') if x[0]==p and x[2]=='flip') for p in (['12'] if j&4 else ['12','21']))
    result=('Feasible' if best<=9+(j&1) else 'Blocked')+' / '+str(best)+' needed'
    assert result in ' '.join(page('lab'+str(j)).split())
for i,z in enumerate(data('Four')['payload']['result']['judgments'][:4]):
    ev=z['evidence']
    name=('Forced '+str(ev['value']).lower()) if ev['status']=='forced' else ev['status'].capitalize()
    assert name in page('forceDemo'+str(i))
print('All 32 next transitions, 8 cost selections and 4 local force results match.')
