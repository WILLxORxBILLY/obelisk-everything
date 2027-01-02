from inventory import *
a=json.load(open('corpus.json'))
F=json.load(open('pass/tails.json'));current='2026-12-20T21:59:12.587Z'
for k,ext in F.items():
 p=A[int(k)-1]['segments'][0][0];cut={j for j,t,r,n,c in ext if t<=current};extra=[];m=a[k];rows=m['rows']
 rows[:]=json.load(open('positions.json'))[k]['rows']
 for j,line in enumerate(open(p,'rb'),1):
  if j in cut:
   e=json.loads(line);item=e['payload']['item'];s='\n'.join(x.get('text','[attachment]')for x in item['content'])
   assert s==protect(s)and not special.search(s)
   r='U' if item['type']=='UserMessage'else 'C' if item.get('phase')=='commentary'else 'A'
   n=len(rows)+1;l=f'{k}.1.{j}';rows.append([n,l,r,sha(s),len(s),'complete'])
   extra.append(f'{n} {l} {r} {s}\n')
 h=''.join(extra);P('history/add'+k).write_bytes(h.encode());m['hash']=sha(P('history/'+k).read_bytes()+h.encode())
 print(k,len(cut),len(h))
P('corpus.json').write_text(json.dumps(a,ensure_ascii=False))
