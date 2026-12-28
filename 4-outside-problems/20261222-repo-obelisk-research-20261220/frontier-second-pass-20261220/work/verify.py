from pathlib import Path as P
import csv,re,json,urllib.parse as u,html,collections,hashlib
a=P('index.html').read_text()
links=[html.unescape(s) for s in re.findall(r'<a [^>]*href="([^"]+)"',a)]
bad=[]
for l in links:
 if l.startswith(('http','#','mailto:')):continue
 p=u.unquote(u.urlparse(l).path)
 if not P(p).exists():bad.append(l)
print('links',len(links),'web',len(set(x for x in links if x.startswith('http'))),'bad',len(set(bad)))
P('work/badlinks').write_text('\n'.join(sorted(set(bad))))
read=lambda s:list(csv.DictReader(open(s+'.csv',encoding='utf-8-sig')))
m=read('Matrix');assert len(m)==len({r['code'] for r in m})==50
assert set('%02d'%i for i in range(1,17))<=set(x['code'] for x in m)
for i,x in enumerate(m,1):
 assert int(x['rank'])==i
 for n in ['Novelty','Hardness','Domain','Obelisk','Scoop','Supersession','Wait']:
  assert x[n+' reason'] and ((1<=int(x[n])<=10) if n!='Wait' else -5<=int(x[n])<=5)
for n,num in [('Recheck',167),('Branch',33),('Expanded',269),('Sessions62',62),('Historical',151),('Decisions',167),('FisherIntervals',143),('Nine',283),('Cutoff',150)]:assert len(read(n))==num
assert all(x['match']=='True' for x in read('Branch'))
assert all(x['first review match']=='True' for x in read('Recheck'))
for n,num in [('shortlist',57),('manuscript',18)]:assert sum(r[n]=='True' for r in read('Decisions'))==num
for n,num in [('old fails',0),('both corrected fail',240),('cubic only fails',233)]:assert sum(int(r[n]) for r in read('Nine'))==num
print('All counts, numeric ranges, rationales, source checks and certificate counts passed.')
