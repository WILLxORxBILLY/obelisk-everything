"""Check the orbit membership experiment on the original live record family."""
from pathlib import Path
from collections import Counter
from functools import reduce
import os,sys,runpy,json,tempfile,subprocess
from orbit import V

assert __debug__
dictionary=json.loads(subprocess.check_output([os.environ['B'],'dict']))['payload']['result']
words='model port line case word bit read compare other change branch turn braid produce witness compose compile enact covers force switch perp cancel derive reuse reversible build encode decide perp_inf prove refute'.split()
assert [d['token'] for d in dictionary['entries']]==words
src=Path('../../matrix30/graph/Encoder.obl').read_text().split('read tail')[0]
assert src.count('produce(')==112

def expr(name,items):
    return reduce(lambda u,v:f'{name}({u},{v})',items)
src+='''read parity = other(other(t1,t2),other(t3,t4))
read label = [live,t1,t2,t3,t4,parity]
read history = [live,t1,t2,t3,t4,t5]
prove covers(history,label)
refute covers(label,history)
refute covers(label,t5)
'''
for i in V:
    tests=[f't{r+1}' if i>>r&1 else f'other(live,t{r+1})' for r in range(4)]
    src+=f"read e{i} = {expr('change',tests)}\n"

sets=[tuple(i^u for u in (0,3,29)) for i in V]
for j,b in enumerate(sets):
    src+=f"read block{j} = {expr('other',(f'e{i}' for i in b))}\n"
src+='read panel = [live,'+','.join(f'block{j}' for j in range(len(sets)))+']\n'
src+='''prove covers(label,panel)
prove covers(panel,label)
refute covers(panel,history)
prove force(e0,1,block0,1)
prove force(e3,1,block0,1)
prove force(e5,1,block0,0)
refute force(block0,1,block1,1)
prove force(e29,1,block0,1)
refute covers(block0,block1)
'''
path=Path('Orbit.obl')
if '--write' in sys.argv:path.write_text(src)
assert path.read_text()==src
with tempfile.TemporaryDirectory()as d:
    rows=runpy.run_path('../../frames/native.py')['check'](path,Path(d))
history=Counter()
panel={}
for n,live in enumerate(rows['live']):
    i=sum(rows[f't{k+1}'][n]<<k for k in range(4))+(rows['parity'][n]<<4)
    bits=tuple(rows[f'block{k}'][n] for k in range(len(sets)))
    assert i in V and bits==tuple(int(live and i in b) for b in sets)
    assert all(rows[f'e{j}'][n]==int(live and i==j) for j in V)
    if live:
        history[i,rows['t5'][n]]+=1
        panel[i]=bits
assert len(history)==32 and set(history.values())=={2}
assert len(set(panel.values()))==16
assert all(sum(b)==3 for b in panel.values())
print('32 words, 112 productions, 64 live cases. History multiplicity 2, D multiplicity 4.')
print('16 exact membership bits,',len(set(panel.values())),'distinct live outputs. Hidden bit unresolved.')
print('Seeds', [sum(bits[k] for bits in panel.values()) for k in range(len(sets))])
