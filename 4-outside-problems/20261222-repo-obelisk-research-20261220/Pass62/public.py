from review import *
import hashlib
a=json.load(open('lineage.json'))
for t in a['records']:
 if t['name']!='P VS NP':continue
 d=rows(t['id']);resolved=0
 for j,(p,n,h) in enumerate(t['segments']):
  look={v[3]:v for v in d if v[2]==j}
  for i,l in enumerate(open(p,'rb'),1):
   if i not in look:continue
   q=json.loads(l)['payload']['item']
   s='\n'.join(b.get('text','[attachment]') for b in q['content'])
   if re.search(r'crypt|\bRSA\b|discrete log|lattice attack|preimage|collision attack|factori[sz]|\bECD|\bKEM\b|\bLWE\b|\bAES\b|\bSHA\b|one.way function|\bHC4\b|\bSAT\b|key recovery|\bNP.complete|\bNP.hard|sk-[\w-]{24,}',s,re.I):continue
   if not re.search(r'obelisk|\.obl|entropy|observ|admiss|interact|otherness|replay|distin|logic|ownership|generat|agent|memor|choice|comparison|orthogon|charge|horizon|particip|query|prior|word|session|register|executable|input|record|hand.off|reduc|field|symmetr|calculus|evaluat|expression|compiler|alphabet|theorem|lean|witness|operation',s,re.I):continue
   look[i][-1]=s;resolved+=1
 print(t['id'][:8],resolved)
 t['masked']=len(d)-resolved
 (Path('sessions')/(t['id']+'.js')).write_text('show('+json.dumps(d,ensure_ascii=False)+')')
json.dump(a,open('lineage.json','w'),indent=1)
