from pathlib import Path as P
p=P('reconcile.py')
s=p.read_text().replace("todoid={", """judgments={x.split('|',2)[0]:x.split('|',2)[1:] for x in P('tmp/judgement.txt').read_text().splitlines() if x.strip()}
assert len(judgments)==107
todoid={""").replace("r['archive state']='Source '+state+'. Comparison pending.'","assert state=='digest matches'; r['archive state']=judgments[n][0]+' · source verified'").replace("r['archive comparison']=x['comparison']+' · '+x['review_note']","r['archive comparison']=judgments[n][1]+' See '+x['comparison']+'.' if x['comparison'] else judgments[n][1]")
s=s.replace("with open('register.csv'","""newmat=read('Matrix',P('.'))
oldprogram={x['id']:x for x in data if x['section']=='Programs'}
for x in newmat:
 k=x['code']
 if k not in oldprogram:
  row=dict.fromkeys(data[0],'');row.update(id=k,collection='Publication programs',section='Programs',program=k);data.append(row)
 else: row=oldprogram[k]
 names='Novelty Hardness Domain Obelisk Scoop Supersession Wait'.split()
 row.update(title=x['title'],source='Matrix.csv',line=str(int(x['rank'])+1),statement=x['formulation'],scope=x['referee finding'],evidence=x['verdict']+' · '+x['readiness'],decision=x['action'],wave=x['wave'],tags='Rank '+x['rank'],review=' · '.join(q+' '+x[q] for q in names),details='\\n'.join(q+' · '+x[q+' reason'] for q in names)+'\\n'+x['comparisons'])
def add(record):
 row=dict.fromkeys(data[0],'');row.update(record);data.append(row)
for x in out:add(dict(id=x['id'],collection='Folder screening',section='Folders',title=x['title'],statement=x['scope'],scope=x['limit'],evidence='Source screen',source=x['locator'],line=x['line'],tags=x['folder']))
leads=[]
for i,l in enumerate(P('tmp/studies.txt').read_text().splitlines(),1):
 if not l.strip():continue
 k,t,c,scope=l.split('|',3);r=out[int(k)-1]
 y=dict(id=f'L{i:02d}',collection='Folder findings',section='Supplement',title=t,statement=c,scope=scope,evidence='F'+k,source=r['locator'],line=r['line'],tags=r['folder'],decision='See the original study for assumptions. No independent priority credit.',wave='3' if k in ['024','019','033','149','175','393','398','408','277']else '2' if k in ['221','077','327','411']else 'A')
 add(y);leads.append(y)
emit('Leads',leads)
print('integrated',len(data),len(leads))
with open('register.csv'""")
p.write_text(s)
p=P('make.cjs')
s=p.read_text().replace("['Restored studies',extra.slice(44)],","['Restored studies',extra.slice(44)],['Follow-up findings',require('./tmp/Leads.json')],").replace("i<=2?","i<=3?").replace("284 reading entries and 269 overlapping library records.","284 reading entries, follow-up findings and 269 overlapping library records.").replace("The 107 earlier archive gaps are marked on the corresponding library entries.","All 107 open archive items now have individual assessments in the register. Proving priority is a separate task.").replace('A matching digest establishes provenance only.', 'Each now has a separate mathematical assessment in the register. A matching digest establishes provenance only.')
s=s.replace("if((h.offsetTop-c.offsetTop)%715>230)c.classList.add('long')","if((h.offsetTop-c.offsetTop)%715>230)c.classList.add('long')")
s=s.replace("Foundations reader · ','","Foundations reader · ','")
p.write_text(s)
