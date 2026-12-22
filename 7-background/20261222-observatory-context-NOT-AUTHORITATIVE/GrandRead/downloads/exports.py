import json,zipfile,collections,re,hashlib
from pathlib import Path as P
H=P.home()/'Downloads'
def get(k):return zipfile.ZipFile(H/k)
def claudes():
 for j,a in enumerate(json.loads(get('conversations-000.zip').read('conversations.json'))):
  msgs=[(x['sender'],x['text'])for x in a['chat_messages']]
  if 'obelisk' in str(a).lower():yield j,a,msgs
def numbered(name):
 for i,line in enumerate(get(name).read('transcript.jsonl').splitlines(),1):
  x=json.loads(line);r=x.get('type')
  if r not in ('user','assistant'):continue
  c=x['message']['content']
  s=c if isinstance(c,str)else '\n'.join(t.get('text','')for t in c if t['type']=='text')
  if s:yield i,r,s
if __name__=='__main__':
 for j,a,m in claudes():print(j,a['name'][:80],len(m),sum(len(x[1])for x in m),sum('obelisk'in x[1].lower()for x in m))
 for n in ['session-export-1794528621215.zip','session-export-1796623683070.zip']:
  x=list(numbered(n));print(n,len(x),sum(len(t[2])for t in x),x[0][2][:100])
