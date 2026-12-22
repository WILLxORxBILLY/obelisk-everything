from scans import *
from collections import defaultdict
repos=[r['location'] for r in table(old/'git-roots.csv') if 'canonicle' in r['location'].lower() and 'Personal' not in r['location'] and r['status']=='walked']
data={x['sha']:x for n in ('AdjacentLeads','RemoteDelta') for x in table(n+'.csv') if 'canonicle' in x['repo']}
env=dict(os.environ,GIT_NO_LAZY_FETCH='1',GIT_OPTIONAL_LOCKS='0',GIT_TERMINAL_PROMPT='0',GIT_ALLOW_PROTOCOL='file')
res={}
for p in repos:
 if not P(p).exists():continue
 a=subprocess.run(['git','-C',p,'cat-file','--batch-check'],text=True,input='\n'.join(data)+'\n',capture_output=True,env=env)
 for l in a.stdout.splitlines():
  if ' blob ' in l:res.setdefault(l.split()[0],p)
f,w=rows('RemoteRecovery','sha path local source')
for k,r in data.items():w.writerow([k,r['path'],int(k in res),res.get(k,'')])
f.close()
print('found',len(res),len(data),'archives',sum(k in res for k,r in data.items() if r['path'].endswith('.tar.gz')),flush=True)
