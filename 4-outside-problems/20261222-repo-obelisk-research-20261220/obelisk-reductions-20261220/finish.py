from pypdf import PdfReader,PdfWriter
from pypdf.annotations import Link
from pypdf.generic import NameObject
from pathlib import Path
from PIL import Image
import subprocess,io
r=PdfReader('raw.pdf');dest=r.named_destinations
jumps={key:r.get_destination_page_number(d)+1 for key,d in dest.items()}
print(len(r.pages),jumps)
w=PdfWriter(clone_from=r); count=0
for i,p in enumerate(w.pages):
 for a in p.get('/Annots',[]):
  ann=a.get_object()
  if '/Dest' in ann:
   d=dest[ann['/Dest']]; ar=d.dest_array;ar[0]=w.pages[r.get_destination_page_number(d)].indirect_reference
   ann[NameObject('/Dest')]=ar;count+=1
  elif '/A'in ann:assert ann['/A']['/URI'].startswith('http')
 if i:w.add_annotation(page_number=i,annotation=Link(rect=(2,574,94,600),target_page_index=0))
pdf='output/pdf/Obelisk-Reductions.pdf'
w.write(pdf)
b=PdfReader(pdf);ids={p.indirect_reference.idnum for p in b.pages}
for p in b.pages:
 for a in p.get('/Annots',[]):
  if '/Dest'in a.get_object():assert a.get_object()['/Dest'][0].idnum in ids
print('verified jumps',count+len(b.pages)-1)
txt=subprocess.check_output([str(Path.home()/'.cache/codex-runtimes/codex-primary-runtime/dependencies/native/poppler/poppler/bin/pdftotext'),'-layout',pdf,'-']).decode()
Path('reader.txt').write_text(txt)
pages=txt.strip('\f').split('\f')
print('short',[(i+1,len(t),t[40:90])for i,t in enumerate(pages) if len(''.join(t.split()))<230])
print([(e,txt.count(e))for e in ['XXMATH','NaN','undefined','�','/Users/','](']])
selection=sorted(set(jumps.values())|{5,8,14,22,36,48,53,len(pages)}) 
for i,k in enumerate(selection):
 if k>len(pages):continue
 if i%12==0:sheet=Image.new('RGB',(4*284,3*493),'#ccc')
 a=subprocess.check_output(['pdftoppm','-singlefile','-f',str(k),'-scale-to','490','-png',pdf],stderr=subprocess.DEVNULL)
 img=Image.open(io.BytesIO(a));sheet.paste(img,((i%4)*284,(i%12//4)*493));sheet.save('qa'+str(i//12)+'.png')
