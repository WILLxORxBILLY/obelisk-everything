from inventory import *
extensions={}
for m in A:
 for ix,(path,n,digest)in enumerate(m['segments'],1):
  if path.endswith('.zst'):continue
  ext=[]
  with open(path,'rb')as f:
   for j,line in enumerate(f,1):
    if j<=n or b'"item_completed"'not in line[:400]:continue
    ev=json.loads(line);item=ev['payload']['item']
    if item['type'] not in ('UserMessage','AgentMessage'):continue
    r='U' if item['type']=='UserMessage'else 'C' if item.get('phase')=='commentary'else 'A'
    s=protect('\n'.join(x.get('text','[attachment]')for x in item['content']))
    ext.append([j,ev['timestamp'],r,len(s),len(special.findall(s))])
  if ext:extensions[m['i']]=ext
print({k:(len(v),v[0],v[-1])for k,v in extensions.items()});print(extensions.get(1,[])[:20])
P('pass/tails.json').write_text(json.dumps(extensions,indent=1))
