from scans import *
from collections import defaultdict
import datetime
first=base.parent/'frontier-audit-20261220'
def save(n,a):
 with open(n+'.csv','w',encoding='utf-8-sig') as f:
  w=csv.DictWriter(f,list(a[0]));w.writeheader();w.writerows(a)
def count(xs,key):return sum(int(x[key]) for x in xs)
def h(p):return digest(p.read_bytes())
s={}
new=list(table('Proofs.csv'))
orig=list(map(json.loads,open('../full-scale-audit-2026-12-19/full_pass_results.jsonl')))
def valid(x):return x['Lean exit']==x['axioms exit']=='0' and not (set(x['axioms'].split())-{'Classical.choice','propext','Quot.sound'})
fresh={x['SHA-256']:x for x in new if valid(x)}
deck=list(table('../obelisk-results-20261220/audit-match.csv'))
assert all(h(P(x['file']))==x['sha256'] and x['sha256'] in fresh for x in deck)
s['companion']=sum(int(fresh[x['sha256']]['theorem entries']) for x in deck)
s['plus']=sum(int(x['theorem entries']) for x in new if x['group'] in ['M03','M08','M07'] and valid(x))
rows=[]
for i,r in enumerate(orig):
 p=P(r['path']);k=h(p) if p.exists() else '';t=fresh.get(k,{});passed='PASS' in r['verdict']
 res='current source passed' if t else 'historical only' if passed else 'current not established'
 if i in [109,84]:res='absent historical file, checked successor'
 if i in [91,111]:res='scratch failure, checked repair'
 if i==16 and not t:res='tactic errors in current source, stopped after diagnosis'
 if i==149 and not t:res='no complete positive check'
 rows.append(dict(row=i+1,source=r['path'],prior=r['compile_status'],priorSHA=r['sha256'],currentSHA=k,revision='same' if k==r['sha256'] else 'changed' if k else 'absent',resolution=res,log=t.get('log',''),was_failure=int(not passed)))
save('Historical',rows);s['failcounts']=dict(Counter(x['resolution'] for x in rows if x['was_failure']));s['samefail']=sum(x['was_failure'] and x['revision']=='same' and x['resolution']=='current source passed' for x in rows)
s['proofhashes']=len(fresh);s['leanentries']=sum(int(x['theorem entries']) for x in fresh.values())
s['warn']=sum('warning:' in P(x['log']).read_text() for x in fresh.values())
r=list(table('Typesetting.csv'))
for x in r:
 d=P('typeset')/x['id'];q=d/'main.pdf';z=d/'main.tex';out=subprocess.check_output(['pdfinfo',q],text=True);t=(d/'main.log').read_text(errors='replace')
 x.update({'final pages':re.search(r'Pages:\s+(\d+)',out)[1],'final pdf':str(q),'final pdf sha':h(q),'final tex sha':h(z),'edited':h(z)!=x['input sha256'],'overfull':t.count('Overfull'),'unresolved references':sum('undefined' in l.lower() and ('reference' in l.lower() or 'citation' in l.lower()) for l in t.splitlines())})
save('TypesetFinal',r);s['pages']=sum(int(x['final pages']) for x in r);s['over']=sum(x['overfull'] for x in r);s['references']=sum(x['unresolved references'] for x in r)
for n in ['Recheck','Branch','CertificateResolution','Messages','Adjacent','RemoteHeads','RemoteScreen','RemoteDelta','AdjacentLeads','GitLab','GitLabDelta','Watch','Neighbors','CitedWorks','DepositQueries']:
 a=list(table(n+'.csv'));s[n]=len(a)
 if n=='Messages':s['streams']={k:[len(b)]+[count(b,f) for f in ['records','decoded_messages','linked_thread','compressed','malformed']] for k in sorted(set(x['channel'] for x in a)) for b in [[x for x in a if x['channel']==k]]}
 if n=='Adjacent':s['adj']=dict(Counter(x['status'] for x in a))
 if n=='CitedWorks':s['resolved']=sum(bool(x['OpenAlex']) for x in a)
 if n=='RemoteHeads':s['changed']=count(a,'differs_from_first');s['trees']=len(set((x['repo'],x['commit']) for x in a))
 if n=='DepositQueries':s['querypass']=sum(x['http']=='200' for x in a)
 if n=='GitLab':s['gl']=count(a,'entries')
 if n=='Watch' or n=='Neighbors':s[n+'tags']=dict(Counter(x['channel'] for x in a))
a=list(table('ConversationLeads.csv'));s['leads']=len(set(x['message_sha256'] for x in a))
asses=[
('01 11 14 16 17 18 19 21 23 24 27 35 39 42 49 55 56 57 58 59 60 61','Internal','Keep stipulations, source history, tools and experimental evidence separate from proofs.'),
('02 03 04 06 07 08 09 12 15 22 25 26 28 29 30 31 32 34 37 38 40 41 44 45 46 48 50 51 52 54 62','10/11','Bind admissible futures, initialization, outputs and reversibility before merging.'),
('05 20 33','05/06/14','State the available physical observables and charge assumptions.'),
('10','Topology','Carry the symmetry and gauging restrictions into the comparison.'),
('13','S12','Use the restricted writer and the classical optimum together.'),
('36 47','13','Include the communication and record reuse model.'),
('43','CUT','Keep the small-cube certificate with the graph extension.'),
('53','SCAN','Use exact right-congruence classes and the hidden comparator event.')]
a=[]
for i in range(1,63):
 d=P('../Pass62/studies');p=d/(str(i)+'.md');q=p.with_suffix('.obl');t=p.read_text();ls=t.splitlines()
 k,action=next((r,b) for x,r,b in asses if '%02d'%i in x.split())
 line=max((l for l in ls[1:] if len(l)>80),key=lambda l:len(re.findall('(?i)exact|minimum|obstruction|theorem|sharp|counterexample|fals|proof|claim|forced|necessary|rank|independent|regret|bound|overlap|every|lower|upper|suffic',l)),default='')
 a.append(dict(session=i,title=ls[0].lstrip('# '),study=str(p.resolve()),sha256=h(p),expression=h(q) if q.exists() else '',route=k,action=action,signal=line[:560]))
save('Sessions62',a);s['expressions']=sum(bool(x['expression']) for x in a)
for n in ['Decisions','Expanded']:
 a=list(table(first/(n+'.csv')))
 for r in a:
  k=r['id']
  if k=='MS149':r.update(route='S14 · October 29 prior existence result, assess only the length tradeoff',bucket='2',depth='Direct prior-art match')
  if k in ['D10','D71','D11']:r.update(route=k,bucket='3',decision='Include the all-horizon formula in the reversible execution paper.')
  if k=='D11':r.update(decision='Promote the all-length block classification. Check the anchored endpoint induction independently.')
  if k=='X01':r.update(decision='240 saved dual lists fail after correcting both rows. Remove the nine-mode claim.')
  if n=='Decisions' and k=='H12':r['vs register']='No register hash. Three secondary manifest matches.'
  if n=='Decisions':
   comp=[x for x in deck if x['id']==k]
   r['fresh companion modules checked']=len(comp)
   r['second review']='See Proofs.csv and typesetting record' if comp else 'See Proofs.csv' if k in ['M03','M07','M08'] else 'See dossier and inherited decision'
 save(n,a)
P('work/state.json').write_text(json.dumps(s,indent=1));print(s)

