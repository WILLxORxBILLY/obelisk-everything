from pypdf import PdfReader,PdfWriter
from pypdf.generic import NameObject
import glob,os,json,sys
for file in sorted(glob.glob('output/pdf/*.pdf')):
 r=PdfReader(file)
 dst=r.named_destinations
 obj={k.lstrip('/'):r.get_destination_page_number(v)+1 for k,v in dst.items()}
 name='tmp/'+os.path.basename(file)[:-4]+'.json'
 if 'finish' in sys.argv:
  assert obj==json.load(open(name))
  w=PdfWriter(clone_from=r)
  count=0
  for p in w.pages:
   for a in p.get('/Annots',[]):
    ann=a.get_object()
    if '/Dest' in ann:
     old=ann['/Dest']; dest=dst[old]
     arr=dest.dest_array
     arr[0]=w.pages[r.get_destination_page_number(dest)].indirect_reference
     ann[NameObject('/Dest')]=arr;count+=1
    elif '/A' in ann:assert ann['/A']['/URI'].startswith('http')
  with open(file+'.new','wb') as out:w.write(out)
  rr=PdfReader(file+'.new'); assert len(rr.pages)==len(r.pages)
  ids={p.indirect_reference.idnum for p in rr.pages}
  for p in rr.pages:
   for a in p.get('/Annots',[]):
    ann=a.get_object()
    if '/Dest' in ann:assert ann['/Dest'][0].idnum in ids
  os.replace(file+'.new',file)
  print(file,len(r.pages),'pages',count,'direct verified jumps')
 else:
  if os.path.isfile(name): print(name,'stable?',json.load(open(name))==obj)
  json.dump(obj,open(name,'w'))
