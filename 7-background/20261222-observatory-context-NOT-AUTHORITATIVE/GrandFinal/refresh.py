from pathlib import Path as P
import json,re,hashlib
def sha(b):return hashlib.sha256(b).hexdigest()
from collections import Counter
out={}
for i,name in [(5,'a685d232-66e8-4391-bae1-1eac9601502c'),(6,'706afae7-9ee5-4c2c-a8c9-9333c91603f7')]:
 f=P('/Users/will/.codex/attachments')/name/'Pasted text.txt'
 b=f.read_bytes();t=b.decode();norm=lambda t:re.sub(r'\s+',' ',re.sub(r'(?m)^> ?', '',t)).strip()
 doc=norm(t)
 a=P('src/'+str(i)).read_text()
 heads=list(re.finditer(r'(?m)^(\d+) (\d+\.\d+\.\d+) ([UAC]) ',a))
 tags=[]
 for j,m in enumerate(heads):
  v=norm(a[m.end():heads[j+1].start()if j+1<len(heads)else len(a)])
  status=('withheld' if v=='[withheld]' else 'exact'if v and v in doc else 'partial' if len(v)>100 and (v[:100]in doc or v[-100:]in doc) else 'unmatched')
  tags.append([j+1,m[2],m[3],status])
 out[i]=dict(file=str(f),bytes=len(b),digest=sha(b),stats=Counter(a[-1]for a in tags),positions=tags)
 print(i,out[i]['stats'])
P('pastes.json').write_text(json.dumps(out,indent=1))
for row in json.load(open('final.json'))['rows']:
 i=row['i'];p=P('final-'+str(i));b=P('src/'+str(i)).read_bytes()+(p.read_bytes()if p.exists()else b'')
 assert sha(b)==row['hash']
for i in range(1,5):P('final-H'+str(i)).write_bytes(P('delta-H'+str(i)).read_bytes())
