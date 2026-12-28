from pathlib import Path
import hashlib,json,re,csv
d=json.load(open('data/files.json'));rows=[];headers=[]
for key,x in d.items():
 b=Path('sources',key).read_bytes();assert hashlib.sha256(b).hexdigest()==x['sha']
 if key.endswith('pdf'):continue
 s=b.decode();lines=s.splitlines()
 if key.endswith('lean'):
  depth=0
  for i,l in enumerate(lines):
   clean='';j=0
   while j<len(l):
    if depth==0 and l[j:j+2]=='--':break
    if l[j:j+2]=='/-':depth+=1;j+=2;continue
    if depth and l[j:j+2]=='-/':depth-=1;j+=2;continue
    if not depth:clean+=l[j]
    j+=1
   m=re.match(r'^\s*(?:@\[[^\]]+\]\s*)*(?:(?:private|protected|noncomputable|unsafe|partial|local|scoped|public)\s+)*(theorem|lemma|def|abbrev|inductive|structure|class|axiom|instance|example)\s+([^\s:(\[\{]+)',clean)
   if not m:continue
   st=' '.join([clean.strip()]+[a.strip() for a in lines[i+1:i+10]]).split(':=')[0][:720]
   rows.append([key,i+1,m[1],m[2],st,' '.join(x['direct'] or x['turns'])])
 else:
  for i,l in enumerate(lines):
   h=re.match(r'^(?:#{1,6} |\\(?:sub)*section\*?\{)(.+)',l)
   if h:headers.append([key,i+1,h[1].strip()[:210],' '.join(x['direct'] or x['turns'])])
for name,arr,cols in [('Declarations',rows,['source','line','kind','name','excerpt','turns']),('Sections',headers,['source','line','heading','turns'])]:
 with open(name+'.tsv','w') as out:
  w=csv.writer(out,delimiter='\t');w.writerow(cols);w.writerows(arr)
from collections import Counter
print(len(d),Counter(k.split('.')[-1] for k in d),len(rows),len(headers),Counter(r[2] for r in rows))
Path('data/index.json').write_text(json.dumps(dict(decls=rows,sections=headers),ensure_ascii=False))
