from lstat import *
dest=[]
for k,(p,i,rows)in L.items():
 tags=collections.Counter();y=[]
 for line in open(p):
  x=json.loads(line)
  if x['kind']!='user':continue
  t=protect(x.get('text',''));s=' '.join(re.sub(r'<system-reminder>.*?</system-reminder>','',t,flags=re.S).split())
  if s.startswith('<task-notification>')or not s:continue
  tag='delegated' if 'This message is from agent' in t[:600]else 'user'
  tags[tag]+=1
  if tag=='user' and not special.search(s):y.append(s[:120])
 if i!=None:dest.append([i,k,tags,y[:1]])
json.dump(dest,open('letta-roles.json','w'))
for i,k,t,y in dest:
 if t['user']:print(i,t['user'],t['delegated'],str(y)[:101])
print(len(dest),sum(t['user']>0 for i,k,t,y in dest))
