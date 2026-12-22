from pathlib import Path as P
p=P('book.py');s=p.read_text().replace('Research2 Review Verification','Research2 Downloads Review Verification')
s=s.replace("P('Register.md').write_text",'''from page import pages
ledger+=['','## Additional transcript witnesses','','These records overlap. Page numbers describe blocks of the exported text. C entries come from conversations-000.zip. The D35 record is the complete local continuation.','','|ID|Location in source|Characters|Pages|','|---|---|---:|---:|']
for k,(name,n,h) in load('downloads/extra.json').items():
 p=P('notes')/(k+'.md')
 if not p.exists():continue
 t=pages(k)
 assert sha(''.join(t))==h
 title=p.read_text().splitlines()[0].strip('# ')
 links=f'[Reader report]({p}) · [Source map](downloads/extra.json)'
 chapter(k,title,'Downloads',p,raw=packed(json.dumps([[f'Page {i+1}','text',b]for i,b in enumerate(t)],ensure_ascii=False).encode()),count=len(t),links=links,masked=0)
 chapters[-1]['text']=re.sub(r'(?m)^Pages [0-9a-f ,·.-]+$','',chapters[-1]['text'])
 ledger.append(f'|[{k}]({p})|'+name.replace('|','/').replace('::',' → ')+f'|{n:,}|{len(t)}|')
P('Register.md').write_text''')
p.write_text(s)
p=P('book.html');s=p.read_text().replace('<option>Hermes</option>','<option>Hermes</option><option>Downloads</option>').replace(" a.querySelector('h1')?.after(q)",''' if(d.group==="Downloads") {q.querySelector('summary').textContent='Read the export · '+d.count+' pages';q.querySelector('small').textContent='Public text in source order. Page boundaries may cut across messages.'}
 a.querySelector('h1')?.after(q)''');p.write_text(s)
p=P('print.cjs');p.write_text(p.read_text().replace('Findings from 178 histories across Codex, Letta and Hermes','178 Codex, Letta and Hermes histories plus 31 transcript witnesses'))
p=P('test.cjs');p.write_text(p.read_text().replace("['Letta',24]","['Letta',24],['Downloads',31]"))
