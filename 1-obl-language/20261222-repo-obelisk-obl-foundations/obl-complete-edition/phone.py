"""Complete and verify the phone PDF. Run using the primary runtime with pypdf installed."""
from pathlib import Path
from pypdf import PdfReader,PdfWriter
from pypdf.annotations import Link
from pypdf.generic import Fit
import json,re,collections
r=PdfReader('tmp/pdfs/print.pdf')
dest={k:r.get_destination_page_number(v) for k,v in r.named_destinations.items()}
w=PdfWriter(clone_from=r)
for i,page in enumerate(r.pages):
 H=float(page.mediabox.height)
 for start,end,name in [(24,80,'/top'),(80,154,'/contents'),(158,229,'/decisions'),(234,301,'/packet')]:
  w.add_annotation(i,Link(rect=(start,H-30,end,H-3),target_page_index=dest[name],fit=Fit.fit()))
p=Path('output/pdf/Obelisk-Complete.pdf')
with p.open('wb')as f:w.write(f)
x=PdfReader(p);hits=collections.Counter()
assert dest=={k:x.get_destination_page_number(v)for k,v in x.named_destinations.items()}
index={pg.indirect_reference.idnum:i for i,pg in enumerate(x.pages)}
print(len(x.pages),'pages',len(dest),'named destinations',p.stat().st_size,'bytes')
for i,page in enumerate(x.pages):
 for a in page.get('/Annots',[]):
  a=a.get_object();d=a['/Dest']
  if isinstance(d,list):j=index[d[0].idnum]
  else:j=dest[d]
  assert j in range(len(x.pages))
  hits[j]+=1
assert all(hits[t]>0 for t in dest.values())
print('verified',sum(hits.values()),'internal links')
print({k:v+1 for k,v in dest.items()if 'row' not in k})
text=[page.extract_text()for page in x.pages]
assert len(text)==len(x.pages) and all(t.strip() for t in text)
Path('tmp/pdfs/out.txt').write_text('\f'.join(text))
print('short pages',[(i+1,len(t)) for i,t in enumerate(text)if len(t)<240])
for n,s in enumerate([json.load(open('../obl-implementation-edition/successors.json'))[:8],json.load(open('../obl-implementation-edition/successors.json'))[8:],json.load(open('../obl-implementation-edition/taps.json'))]):
 for i,row in enumerate(s):
  k=dest[f'/row{n}r{i}'];assert f"restores {row['checkpoint']}" in text[k]
  assert 'Record '+''.join(map(str,row['record'])) in text[k]
  assert all('next table '+str(v) in text[k]for b,v in row['successors'])
  assert 'Same bits under other decoders' in text[k]
print('all 24 record pages, 96 next-table outcomes and navigation checked')
for s in ['O22.1','O14.1','O6.3','TwoTap','fifth and seventh','closed','pilot','admission','A1 and A2']:assert s in ' '.join(text),s

assert all('/word%02d'%j in dest for j in range(1,33))
assert all('/g%d'%j in dest for j in range(1,16))
assert 'Sections`' not in ''.join(text)
print('32 word destinations and 15 foundation sections present')
