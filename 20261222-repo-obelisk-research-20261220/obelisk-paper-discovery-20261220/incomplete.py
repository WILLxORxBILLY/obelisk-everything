from remote import *
from works import read
from urllib.parse import quote
def scan(n,h,prefix=''):
 path='repos/'+n+'/git/trees/'+h
 t=gh(path+'?recursive=1')
 if t and not t.get('truncated'):
  for x in t['tree']:
   p=prefix+x['path']
   if x['type']=='blob' and valid(n,p):yield (x['sha'],x.get('size',0),p)
 elif t:
  for a in gh(path)['tree']:
   if a['type']=='tree' and a['path'] not in ['.cursor','.github','node_modules','vendor','.lake','.git','third_party']:
    yield from scan(n,a['sha'],prefix+a['path']+'/')
 else:print('failed',path,flush=True)
rows=read('branch-log.csv')
seen={(x['repo'],x['sha'],x['path']) for x in read('remote.csv')+read('branch-delta.csv')}
with open('overflow.csv','w') as f:
 w=csv.writer(f);w.writerow('repo sha size path url'.split())
 for item in rows+[dict(repo=x['repo'],head=x['tree'],status='truncated') for x in read('tree-counts.csv') if x['truncated']=='True']:
  n=item['repo'];h=item['head']
  if item['status']=='error':
   t=gh('repos/'+n+'/git/commits/'+h);print('archive',n,h,t.get('tree',{}).get('sha'),flush=True)
   if t.get('tree',{}).get('sha')=='4b825dc642cb6eb9a060e54bf8d69288fbee4904':continue
  elif item['status']!='truncated':continue
  count=added=0
  for k,size,p in scan(n,h):
   count+=1
   if (n,k,p) not in seen:
    w.writerow([n,k,size,p,'https://github.com/'+n+'/blob/'+h+'/'+quote(p)]);seen.add((n,k,p));added+=1
  print(n,h,count,added,flush=True);f.flush()
