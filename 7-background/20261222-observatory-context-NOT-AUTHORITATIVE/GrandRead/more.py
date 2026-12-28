from inventory import *
D=json.load(open('positions.json'));lst=json.load(open('../GrandFinal/letta.json'))
extra=[135,138,159,165,198,225,236,368,100,403,420,49,271,370,352]
for i in extra:
 p=lst[i]['file'];k='L'+str(i);q=[];lines=[]
 for j,l in enumerate(open(p),1):
  x=json.loads(l);r=x['kind']
  if r not in ('user','assistant'):continue
  s=x.get('text','');ss=protect(s);n=len(q)+1
  q.append([n,f'{k}.{j}',r,sha(s),len(s),'complete'if ss==s else 'private token removed'])
  lines.append(f'{n} {k}.{j} {r} {ss}\n')
  if special.search(s):print(k,n,'review')
 txt=''.join(lines);P('history/'+k).write_bytes(txt.encode());D[k]=dict(name=k,hash=sha(txt),rows=q)
 print(k,len(q),len(txt))
P('corpus.json').write_text(json.dumps(D,ensure_ascii=False))
