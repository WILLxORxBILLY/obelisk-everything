"""Compile the native angular extremizer and the D boost facet."""
from pathlib import Path
from collections import Counter
from functools import reduce
import os,sys,runpy,json,tempfile,subprocess
V=tuple(i for i in range(32) if i.bit_count()%2==0)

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

sets=[[i for i in V if i.bit_count()==4],[i for i in V if not i&1]]
for j,b in enumerate(sets):
    src+=f"read block{j} = {expr('other',(f'e{i}' for i in b))}\n"
src+='''read panel = [live,block0,block1]
prove covers(label,panel)
refute covers(panel,label)
refute covers(panel,history)
prove force(e30,1,block0,1)
prove force(e30,1,block1,1)
prove force(e0,1,block0,0)
prove force(e0,1,block1,1)
refute force(block0,1,block1,1)
refute covers(block0,block1)
'''
p=Path('Angular.obl')
if '--write' in sys.argv: p.write_text(src)
assert p.read_text()==src
with tempfile.TemporaryDirectory()as d:
    rows=runpy.run_path('../../frames/native.py')['check'](p,Path(d))
history=Counter()
for n,live in enumerate(rows['live']):
    i=sum(rows[f't{k+1}'][n]<<k for k in range(4))+(rows['parity'][n]<<4)
    assert i in V
    assert all(rows[f'block{j}'][n]==int(live and i in b) for j,b in enumerate(sets))
    if live: history[i,rows['t5'][n]]+=1
assert len(history)==32 and set(history.values())=={2}
assert list(map(len,sets))==[5,8] and set.intersection(*map(set,sets))=={30}
print('32 words and 112 productions, 64 live cases. D positive quartic witness 5, boost facet 8, intersection 1.')
