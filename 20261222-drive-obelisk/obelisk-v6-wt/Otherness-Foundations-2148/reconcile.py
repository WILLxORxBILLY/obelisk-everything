"""Compare every study constant and check the transitive dependencies by a fixed point."""
from pathlib import Path
if not __debug__:raise RuntimeError("Use assertions")
import hashlib,json,csv,collections,os
os.chdir(Path(__file__).resolve().parent)
plan=json.loads(Path('plan.json').read_text());old={x.split()[0] for x in Path('../Obeliskal-Theory/SHA256SUMS').read_text().splitlines()}
old.update(x.split()[0] for x in Path("../Otherness-Discoveries-2006/SHA256SUMS").read_text().splitlines())
old.update(x.split()[0] for x in Path("../Otherness-Foundations-2036/SHA256SUMS").read_text().splitlines())
mods=set();targets=set();sig={};diff=dups=ex=decs=0
with open('declarations.tsv','w') as t,open('checks.tsv','w') as f:
 tt=csv.writer(t,delimiter='\t');tt.writerow('group file name kind private internal unsafe closure'.split())
 ff=csv.writer(f,delimiter='\t');ff.writerow('group module sha256 prior_edition constants theorem_records excluded_definitions identical_helpers'.split())
 for g,items in plan.items():
  log=Path('logs',g,'audit.log').read_text().splitlines()
  ker=Path('logs',g,'kernel.log').read_text().splitlines()
  passes={s.split()[1]:list(map(int,s.split()[2:])) for s in ker if s.startswith('PASS ')}
  assert set(passes)==set(items),g
  assert all(s.split()[0] in ['PASS','EXCLUDED','IDENTICAL'] for s in ker if s.strip())
  obs={i[0]:i for i in (json.loads(s[4:]) for s in log if s.startswith('OBS!'))}
  assert set(obs)==set(items)
  rows=[json.loads(s[4:]) for s in log if s.startswith('AXS!')]
  graph={};used=collections.defaultdict(list)
  for attrs,exported,fresh,external,refs in rows:
   m,n,k,priv,inter,unsafe=attrs
   assert k!='axiom' and (unsafe=='false' or k=='definition')
   assert set(exported)|set(fresh)|set(external) <= {'propext','Classical.choice','Quot.sound'},(g,m,n)
   assert n not in graph or graph[n]==(set(external),set(refs)),(g,n)
   graph[n]=(set(external),set(refs));used[m].append((n,k));diff+=int(set(fresh)!=set(exported))
   tt.writerow([g,m+'.lean',n,k,priv,inter,unsafe,','.join(sorted(fresh))])
  closure={n:set(edge[0]) for n,edge in graph.items()}
  while True:
   hit=False
   for n,(a,refs) in graph.items():
    for dep in refs:
     if not closure[dep]<=closure[n]:
      closure[n]|=closure[dep];hit=True
   if not hit:break
  for attrs,_,fresh,_,_ in rows:assert set(fresh)==closure[attrs[1]],(g,attrs[1])
  for m,item in items.items():
   h=item['sha256'];p=Path('input',g,m+'.lean')
   assert hashlib.sha256(p.read_bytes()).hexdigest()==h
   assert obs[m][1]==f'BUILD/{g}/{m}.olean'
   exclude=[s.split(maxsplit=2)[2] for s in ker if s.startswith('EXCLUDED '+m+' ')]
   repeat=[s.split(maxsplit=2)[2] for s in ker if s.startswith('IDENTICAL '+m+' ')]
   assert all((n,'definition') in used[m] for n in exclude)
   assert all((n,'theorem') in used[m] for n in repeat)
   total,nt=passes[m]
   assert len(used[m])==int(obs[m][2])==total+len(exclude),(g,m)
   assert sum(k=='theorem' for n,k in used[m])==nt,(g,m)
   mods.add(h)
   if item['target']:targets.add(h)
   sig[h]=nt;ex+=len(exclude);dups+=len(repeat);decs+=total
   ff.writerow([g,m,h,h in old,len(used[m]),nt,len(exclude),len(repeat)])
print(len(plan),'groups;',sum(map(len,plan.values())),'module occurrences;',len(mods),'distinct file contents;',len(mods-old),'absent by hash in all previous editions')
print(len(targets),'distinct selected sources;',len(targets-old),'absent by hash among targets')
print(decs,'kernel records excluding',ex,'partial or unsafe generated definitions;',dups,'identical theorem entries among kernel records')
print(sum(sig.values()),'theorem entries by unique file hash;',sum(sig[h] for h in mods-old),'in files absent by hash.')
print(diff,'stored vs fresh dependency differences. Fixed point agrees with every fresh traversal. No nonstandard axiom.')
print('PASS')
