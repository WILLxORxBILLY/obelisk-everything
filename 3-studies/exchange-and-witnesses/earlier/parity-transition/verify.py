"""Replay all finite checks. Python >=3.9. Exact integer arithmetic for every count."""
from transition import profile,letter,summarize
from census import census
import json
from pathlib import Path
import sys

def main():
    rows=[]
    for n in [*range(5,257),500,501,1000,1001]:
        entry=summarize(n)
        vals=profile(n)
        winners=[letter(t) for t in vals[3:]]
        last=entry['last_non_O']
        changes=[q for q in range(3,n+1) if winners[q-3]!=winners[q-2]]
        assert changes==list(range(3,last+1))
        entry['restricted_changes']=len(changes)
        if n<=64:
            exact=census(n)
            assert exact['winners']==winners and last==exact['Q']
            entry.update(exact)
            entry['maxima']=[str(max(t)) for t in vals[3:]]
        rows.append(entry)
    return rows

if __name__=='__main__':
    dst=Path(__file__).with_name('results.json')
    r=main()
    if sys.argv[1:]==['--save']:
        dst.write_text(json.dumps(r,indent=1)+'\n')
    else:
        assert r==json.loads(dst.read_text())
    print('All checks passed.')
    print('All weight classes up to side 64, cells checked:',sum(x['weights_per_alphabet']*(x['side']-1) for x in r if x['side']<=64))
    for x in r:
        if x['side'] in [12,24,32,48,62,63,64,100,101,200,201,500,501,1000,1001]:
            print(x['side'],x['last_non_O'],x['last_E'],x['terminal'])
