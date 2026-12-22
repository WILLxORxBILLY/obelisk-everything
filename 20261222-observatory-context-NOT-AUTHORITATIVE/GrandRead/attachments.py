from source import *
found={}
for k in D:
 for n,(key,r,s)in enumerate(whole(k),1):
  if r not in ('U','user'):continue
  for p in re.findall(r'/Users/will/\.codex/attachments/[0-9a-f-]{36}/Pasted text.*?\.txt',s):
   found.setdefault(p,[]).append([k,n])
print(len(found),sum(P(f).exists()for f in found),sum(P(f).stat().st_size for f in found if P(f).is_file()))
P('pass/attachments.json').write_text(json.dumps(found))
norm=lambda s:re.sub(r'\s+',' ',re.sub(r'(?m)^> ?', '',s)).strip()
materials=collections.defaultdict(set)
for k in D:
 for j,(l,r,s)in enumerate(whole(k),1):
  t=norm(s)
  if len(t)>100:materials[t].add(l)
summary=[]
for p,owners in found.items():
 s=P(p).read_text(errors='replace');t=norm(s)
 summary.append([owners[0],len(t),len(special.findall(s)),len(sensitive.findall(s)),sha(s),p])
print(sorted([r[:4]for r in summary],key=lambda r:-r[1])[:18])
P('pass/pasted.json').write_text(json.dumps(summary))
