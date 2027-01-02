"""Read the original charged bank. Compile schedules and keep hidden J values separate."""
from pathlib import Path
from collections import Counter
from panels import schedule, ED
import os,sys,runpy,json,tempfile,subprocess
assert __debug__
dictionary=json.loads(subprocess.check_output([os.environ['B'],'dict']))['payload']['result']
words='model port line case word bit read compare other change branch turn braid produce witness compose compile enact covers force switch perp cancel derive reuse reversible build encode decide perp_inf prove refute'.split()
assert [d['token'] for d in dictionary['entries']]==words
print('Original 32 words matched')
def run(name,src):
 p=Path(name+'.obl')
 if '--write' in sys.argv:p.write_text(src)
 assert p.read_text()==src
 with tempfile.TemporaryDirectory()as t:return runpy.run_path('../../frames/native.py')['check'](p,Path(t))
def row(a):return '['+','.join(map(str,a))+']'
src=Path('../../coherence27/balanced/Six.obl').read_text().split('w05 =')[0]
assert src.count('produce(')==112
for i in range(4):src+=f'read t{i} = change(live,b0{i+1})\n'
for j in [1,2,3]:src+=f'read s{j} = other(t0,t{j})\n'
src+="""read s12 = other(other(s1,s2),change(s1,s2))
read finish = other(other(s12,s3),change(s12,s3))
read first = [live,s1,s2,s3]
prove covers(first,finish)
read h = other(t2,t3)
read base = other(other(s1,h),change(s1,h))
read last = other(change(t0,other(live,s1)),change(t2,other(live,h)))
read incident = other(base,last)
read route = [live,s1,h,last]
prove covers(route,incident)
read xy = [live,s1,h]
refute covers(xy,incident)
refute covers(first,incident)
refute covers(incident,finish)
refute covers(finish,incident)
prove force(incident,1,finish,1)
"""
for i in range(4):
 src+=f'read omit{i} = '+row(['live']+[f't{j}'for j in range(4)if i!=j])+f'\nrefute covers(omit{i},incident)\nrefute covers(omit{i},finish)\n'
 if i:src+=f'read less{i} = '+row(['live']+[f's{j}'for j in [1,2,3]if i!=j])+f'\nrefute covers(less{i},finish)\n'
v=run('Readout',src)
L=[i for i,x in enumerate(v['live'])if x]
assert len(L)==64
T=Counter()
for i in L:
 q=tuple(v['t%d'%j][i] for j in range(4))
 T[q]+=1
 j=sum(b<<k for k,b in enumerate(q))
 assert bool(v['finish'][i])==bool(schedule(q))
 assert bool(v['incident'][i])==((0,j)in ED)
 assert all(bool(v['incident'][i])==(tuple(sorted((k,k^j)))in ED)for k in range(16))
assert T=={tuple((j>>k)&1 for k in range(4)):4 for j in range(16)}
print('120 grades, 64 live, 16 compressed labels x4. All translations, incidence and schedule checked.')
# Two local labels share every paid test, and a third marks a remote split
# completion. Their exact realizability is proved in the text.
src="""model Joint { case [standard,flex,split] }
read labels = [1,1,1]
read thin = [1,1,1]
read thick = [1,1,0]
read star = [1,1,0]
read full = [1,0,0]
read observed = [labels,thin,thick,star]
refute covers(labels,thick)
refute covers(thin,star)
refute covers(observed,full)
refute force(thick,1,full,1)
prove force(full,1,star,1)
"""
run('Separations',src)
