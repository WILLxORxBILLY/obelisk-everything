"""Verify the sign classes of the spectral split."""
from pathlib import Path
from collections import Counter
from functools import reduce
import os,sys,runpy,json,tempfile,subprocess

assert __debug__
dictionary=json.loads(subprocess.check_output([os.environ['B'],'dict']))['payload']['result']
words='model port line case word bit read compare other change branch turn braid produce witness compose compile enact covers force switch perp cancel derive reuse reversible build encode decide perp_inf prove refute'.split()
assert [d['token'] for d in dictionary['entries']]==words
src=Path('../../matrix30/graph/Encoder.obl').read_text().split('read tail')[0]
assert src.count('produce(')==112

src+='''read full = [live,t1,t2,t3,t4,t5]
read head = other(t1,t2)
read low = other(t3,t4)
read pm = change(t1,t2)
read mp = change(t3,t4)
read first = change(pm,change(other(live,t3),other(live,t4)))
read last = change(mp,change(other(live,t1),other(live,t2)))
read unmixed = other(first,last)
read mixed = change(head,low)
read balanced = other(unmixed,mixed)
read signs = [live,t1,t2,t3,t4]
read block = [live,head,low,balanced]
prove covers(signs,block)
refute covers(block,signs)
refute covers(signs,full)
prove force(mixed,1,balanced,1)
prove force(mixed,1,unmixed,0)
prove force(unmixed,1,balanced,1)
prove force(unmixed,1,head,0)
prove force(unmixed,1,low,0)
refute force(balanced,1,head,1)
refute force(balanced,1,low,0)
'''
p=Path('Split.obl')
if '--write' in sys.argv:p.write_text(src)
assert p.read_text()==src
with tempfile.TemporaryDirectory() as d:
    rows=runpy.run_path('../../frames/native.py')['check'](p,Path(d))
C=Counter()
for i,live in enumerate(rows['live']):
    x=tuple(rows['t'+str(j)][i] for j in range(1,5))
    assert rows['balanced'][i]==(sum(x)==2)
    assert rows['mixed'][i]==(sum(x)==2 and x[0]!=x[1])
    assert rows['unmixed'][i]==(sum(x)==2 and x[0]==x[1])
    if rows['balanced'][i]: C[x]+=1
assert len(C)==6 and set(C.values())=={4}
print('32 native words, 112 productions. All six sign orders, four mixed and two unmixed.')
