import json,itertools
from pypdf import PdfReader
from pathlib import Path
import subprocess,re
from PIL import Image
p=Path('tmp/pdfs')
plan=json.loads((p/'plan.json').read_text())
file='output/pdf/Obelisk-Unified.pdf'
d=plan['dest'];r=PdfReader(file)
print(len(r.pages))
nums={x.indirect_reference.idnum:i+1 for i,x in enumerate(r.pages)}
pages=[];links=[]
for i,page in enumerate(r.pages):
 t=page.extract_text();pages.append(t)
 for link in page.get('/Annots',[]):
  obj=link.get_object();target=obj['/Dest'];links.append([i+1,nums[target[0].idnum]])
  x,y,a,b=map(float,obj['/Rect']);assert 0<=x<a<=380 and 0<=y<b<=682
assert links==[[i,d[k]]for i,k in plan['links']]
assert not plan['flags']
print('verified',len(links),'taps')
(p/'book.txt').write_text('\f'.join(pages))
print('short',[(i+1,len(t))for i,t in enumerate(pages) if len(t)<125][:18])
print('issues',[(i+1,l[:64])for i,t in enumerate(pages)for l in t.splitlines() if re.search(r'file:|\]\(|://|Users/|�|\*\*|\x00',l)][:15])
links=set(map(tuple,links))
assert set(a for a,b in links)==set(nums.values()) and set(b for a,b in links)==set(nums.values())
assert len(d)==len(set(d))
for i in range(2,114): assert (i,i+1) in links
for i in range(8):
 for b in (1,2,4):assert (d['lab'+str(i)],d['lab'+str(i^b)]) in links
for i in range(16):assert (d['words'],d['term'+str(i)]) in links
assert all(x in pages[3].lower() for x in ('is both','is neither','isn’t'))
print('all destinations reachable, next links, controls and dictionary checked')
chosen=['pg'+str(i)for i in range(1,len(pages)+1)]+['home','last']
for i,k in enumerate(chosen):
 j=d[k]
 subprocess.run(['pdftoppm','-f',str(j),'-l',str(j),'-r','77','-png','-singlefile',file,str(p/k)],check=True)
 if i%4==0:z=Image.new('RGB',(4*322,580),'#ccc')
 a=Image.open(p/(k+'.png'));a.thumbnail((318,576));z.paste(a,((i%4)*322,0))
 if i%4==3:z.save(p/f'view{i//4}.png')

