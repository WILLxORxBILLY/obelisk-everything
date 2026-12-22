from works import *
root=W/'full-scale-audit-2026-12-19'
cold=root/'full_pass_results.jsonl'
records=[json.loads(x) for x in cold.open()];rows=[];proofs=[]
for j,x in enumerate(records,1):
 p=Path(x['path']);stat=x['verdict'];ok=p.exists() and hashlib.sha256(p.read_bytes()).hexdigest()==x['sha256']
 status='Matches audit input' if ok else 'Input changed or unavailable'
 scope=f"Historical audit, {status.lower()}. {x['thm_count']} declarations reported. {x['vacuity_count']} vacuity flags. Compile status {x['compile_status']}. This is a file-level check."
 s=p.read_text(errors='replace') if ok else ''
 if blocked(s+str(p)):continue
 hits=list(re.finditer('(?m)^(?:@\\[[^\\n]*?\\]\\s+)?(?:(?:private|protected|noncomputable) )?(?:theorem|lemma)\\s+([^\\s(:]{1,130})',s))
 for m in hits:
  k=s.count('\n',0,m.start())+1
  proofs.append([f'Lean-{j:03}',m[1],str(p),k,clean(s[m.start():m.start()+1200].split(':=')[0],620),stat,x['sha256']])
 n,v,l=getpart(s,True)
 rows.append([f'Lean-{j:03}',x['suite']+' · '+p.stem,v or 'See the audit entry for this source and its recorded verdict.',stat,scope,str(p) if ok else str(cold),l if ok else j,str(cold) if ok else '',x['sha256'],int(ok),len(hits)])
save('formal.csv',rows,'id title statement status scope source line companion sha256 match headers')
save('formal-declarations.csv',proofs,'id name source line declaration audit sha256')
print('formal',len(records),len(rows),sum(x[-2] for x in rows),len(proofs),Counter(x[3] for x in rows))
