"""Render published data as closed Lean statements. No pass flags are imported."""
from pathlib import Path
import json
here = Path(__file__).resolve().parent
def load(s):
    return json.loads((here.parent/'pins'/s).read_bytes())

def cases():
    paths = load("all-seeds-shortest-replay.json")
    gates = load("nine-role-gate-results-20270101.json")["all"]["results"]
    layouts = load("simultaneous-axis-replay.json")["simultaneous"]
    assert len(gates) == 270 and len(layouts) == 10
    seen = set()
    for tag in 'EU':
        for path in paths[tag]['paths']:
            seed = path['seed']
            row = gates[len(seen)]
            assert (tag, seed) == (row['tag'], row['seed']) and (tag, seed) not in seen
            seen.add((tag, seed))
            p = row['negative']
            assert p['sign'] == 1 and row['positive'] == dict(p,sign=0)
            yield (tag,seed,path['path'],path['final'],p['target'],p['prep'],p['order'],p['writes'])
    assert len(seen) == 270
    for row in layouts:
        yield (row['tag'],row['h'],row['ops'],row['final'],7,None,[36,96,67,99,100],18)

def phrase(row):
    tag,seed,ops,final,target,prep,order,writes = row
    p = [tuple(ij) for ij in ops]
    extra = [] if prep is None else [(final.index(prep),target)]
    return 'certificate {} {} {} {} {} {} {} {}'.format(
        str(tag=='U').lower(),seed,p,final,target,extra,order,writes)

def program(rows,size=5):
    out = ['import Census', 'namespace Gate', 'set_option maxHeartbeats 4000000',
           'set_option maxRecDepth 10000', '']
    for j in range(0,len(rows),size):
        label = 'batch%03d'%j
        out += ['theorem '+label+' :', '  ('+' &&\n   '.join(map(phrase,rows[j:j+size]))+
                ') = true := by decide +kernel', '#print axioms '+label, '']
    return '\n'.join(out+['end Gate',''])

if __name__=='__main__':
    print(program(list(cases())),end='')
