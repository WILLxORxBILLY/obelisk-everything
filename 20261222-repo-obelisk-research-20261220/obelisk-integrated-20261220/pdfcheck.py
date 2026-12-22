from pypdf import PdfReader
from pathlib import Path
from collections import Counter
import csv,re
for file in sorted(Path('pdf').glob('*.pdf'),key=lambda p:p.stat().st_size):
 r=PdfReader(file); pages=list(r.pages);ids={p.indirect_reference.idnum for p in pages}
 n=0;part=[]
 for i,page in enumerate(pages):
  for ref in page.get('/Annots',[]):
   a=ref.get_object();dest=a['/Dest']
   assert dest[0].idnum in ids
   assert all(0<=float(v)<=limit for v,limit in zip(a['/Rect'],[420,704,420,704]))
   n+=1
  if len(pages)<300 or i in {0,1,len(pages)-1}:part.append(page.extract_text())
 assert n==len(pages)+len(r.outline)-1
 if file.stem=='Obelisk':
  t='\n'.join(part)
  for x in csv.DictReader(open('Selections.csv',encoding='utf-8-sig')):
   assert re.search(r"\b"+re.escape(x['id'])+r"\s*/",t),x['id']
 if file.stem=='Assessment':assert len(re.findall('RANK [0-9]+ /','\n'.join(part)))==50
 print(file.name,len(pages),'pages',n,'tappable internal links verified.',flush=True)
