from remote import *
from collections import Counter
from urllib.parse import quote
import time
def tbl(p):return list(csv.DictReader(open(p+'.csv',encoding='utf-8-sig')))
r=tbl('remote');base={(x['repo'],x['sha'],x['path']) for x in r}
sha={x[1] for x in base}
main={x['tree'] for x in tbl('tree-counts')}
parsed=set(main)
c=Counter()
with open('branch-delta.csv','w') as f,open('branch-log.csv','w') as log:
 w=csv.writer(f);w.writerow('repo sha size path url branch new_across_branches'.split())
 z=csv.writer(log);z.writerow('repo branch head status size delta'.split())
 for row in open('branchrefs.tsv'):
  n,b,h=row.strip().split('\t')
  if 'canonicle' in n and not ('oversight' in n or re.search('(?i)obelisk|oblsk|geometry|theory|research|quantum|axiom|reconcil|final.pass|palm|palomar|three-layer',b)):continue
  if h in parsed:z.writerow([n,b,h,'seen head',0,0]);continue
  try:
   t=gh('repos/'+n+'/git/trees/'+h+'?recursive=1')
   if not t:z.writerow([n,b,h,'error',0,0]);continue
   parsed.add(h);m=0
   for x in t['tree']:
    p=x['path'];k=n,x['sha'],p
    if x['type']=='blob' and valid(n,p) and k not in base:
     w.writerow([n,x['sha'],x.get('size',0),p,'https://github.com/'+n+'/blob/'+h+'/'+quote(p),b,int(x['sha'] not in sha)])
     m+=1;sha.add(x['sha']);base.add(k)
   c[n]+=m;z.writerow([n,b,h,'truncated' if t['truncated'] else 'walked',len(t['tree']),m]);log.flush();f.flush()
  except Exception as ex:z.writerow([n,b,h,type(ex).__name__,0,0])
print(c)
