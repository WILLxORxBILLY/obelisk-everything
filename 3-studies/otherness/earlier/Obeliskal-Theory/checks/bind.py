from pathlib import Path
import os,logging
os.chdir(Path(__file__).resolve().parent.parent)
logging.getLogger('pypdf').setLevel(logging.ERROR)
from pypdf import PdfReader, PdfWriter
p=Path('output/pdf')
sources=[p/'Otherness.pdf',Path('output/prior/Atlas.pdf'),Path('output/prior/Exchange-and-Reconstruction.pdf')]
w=PdfWriter()
N=[]
for src,title in zip(sources,['The Obeliskal Theory of Otherness','What Obelisk recovers · Formula Atlas','Exchange and reconstruction · 17 papers']):
 r=PdfReader(src)
 print(title,len(r.pages),len(r.named_destinations),len(r.outline))
 N.append(len(r.pages))
 w.append(r,outline_item=title,import_outline=True)
assert N==[36,18,46]
w.add_metadata({'/Title':'The Obeliskal Theory of Otherness · Collected edition','/Subject':'Research edition incorporating the Formula Atlas and Exchange and Reconstruction'})
with open(p/'Collected.pdf','wb') as out:w.write(out)
r=PdfReader(p/'Collected.pdf');assert len(r.pages)==sum(N)
print('Collected',len(r.pages),'pages',len(r.named_destinations),'named destinations')
for i in [1,2,19,30,34,35]:
 t=r.pages[i]; a=t['/Annots'].get_object()
 print('Page',i+1,len(a),'links')
 for link in a:
  obj=link.get_object()
  if '/A' in obj and obj['/A']['/S']=='/GoTo':
   k=obj['/A']['/D']
   if isinstance(k,str):assert k in r.named_destinations,k
checks=0
start=0
for src in sources:
 orig=PdfReader(src)
 for j,pg in enumerate(orig.pages):
  for a in pg.get('/Annots',[]):
   entry=a.get_object()
   action=entry.get('/A',{})
   if action.get('/S')!='/GoTo':continue
   name=action['/D']
   if isinstance(name,str):
    assert name in r.named_destinations and name in orig.named_destinations,name
    assert r.get_destination_page_number(r.named_destinations[name])==start+orig.get_destination_page_number(orig.named_destinations[name]),name
    checks+=1
 start+=len(orig.pages)
print('Verified',checks,'internal link destinations')
