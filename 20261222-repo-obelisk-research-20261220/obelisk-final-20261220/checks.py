from pathlib import Path as P
import csv,re,hashlib
def read(n):return list(csv.DictReader(open(n+'.csv',encoding='utf-8-sig')))
m=read('Matrix')
assert len(m)==len(set(r['code'] for r in m))==50
assert all(x['rank']==str(i+1) for i,x in enumerate(m))
assert set('%02d'%i for i in range(1,17))<=set(x['code'] for x in m)
for x in m:
 for key in ['Novelty','Hardness','Domain','Obelisk','Scoop','Supersession','Wait']:
    a=int(x[key]);assert (-5<=a<=5 if key=='Wait' else 1<=a<=10) and len(x[key+' reason'])>=15,(x['code'],key)
 if x['code'].isdigit() or int(x['rank'])<=7:assert all(x[k] for k in ['formulation','referee finding','comparisons']),x['code']
assert len(read('Selections'))==167 and len(read('Library'))==269
assert all(r['final bucket'] in ['1','2','3','A'] for r in read('Selections')+read('Library'))
print('50 unique scorecards, 16 principal programs, 350 scores and reasons, 167 + 269 routing records passed')
for f,n in [('inputs',54),('closure',56)]:
 rows=P(f+'.log').read_text().splitlines(); assert len(rows)==n and all(x.endswith(': OK') for x in rows)
print('110 archived verification entries passed')
for p in P('recheck').rglob('*'):
 if p.is_file(): assert p.read_bytes()==(P('../b03a-frontier-20261220')/p.relative_to('recheck')).read_bytes(),p
for p in [P('frontier/Graph.lean'),P('logic/Foundations.lean')]:
 body=re.sub('/-.*?-/|--[^\n]*','',p.read_text(),flags=re.S)
 assert not re.search(r'\b(axiom|admit|sorry|unsafe|native_decide|implemented_by)\b',body)
for name in ['logic','frontier']:
 assert P(name+'/kernel.log').read_text().strip().endswith('PASS')
 print(name,len(P(name+'/proof.log').read_text().splitlines()),'axiom output lines, direct kernel replay passed')
log=P('Lean.log').read_text()
assert 'compiled 24 modules' in log and 'Nanoda type checker' in log and log.strip().endswith('PASS')
print('B03a 24 modules, unchanged compared with study, export replay passed')
for f,s in [('return','mismatches 0'),('graph','59310'),('menus','36720'),('lifts','256'),('sources','PASS'),('frontier/check','1337'),('tripod/retest','8285')]:
 assert s in P(f+'.log').read_text(),f
print('all finite receipts present')
