import json,re,collections
from pathlib import Path
A=json.load(open('letta.json'));Z=[]
for i,r in enumerate(A):
 if 279<=i<=287:continue
 y=[]
 for j,l in enumerate(open(r['file']),1):
  x=json.loads(l)
  if x['kind'] not in ('user','assistant'):continue
  t=x.get('text','')
  if re.search('crypt|hardness|ML-KEM|P vs NP|sk-[a-zA-Z0-9_-]{20}',t,re.I):continue
  if re.search(r'\bobelisk\b|three.mode|finite.contact|sharp onset|shared.setpoint|Obeliskal|η.?=.?(?:2|3)|rulio',t,re.I):y.append(t)
 s=' '.join(y)
 if y and re.search(r'proof|entropy|geometry|theorem|polarization|interaction|inference|field|observable|counterexample|gram matrix|prior art|rank.one',s,re.I):
  Z.append(i)
print(len(Z),Z[:100])
