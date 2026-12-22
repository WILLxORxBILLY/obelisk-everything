from source import *
from pypdf import PdfReader
s=read('Selections.csv');r=read('register.csv');new=read('Restored.csv');mf={x['source']:x for x in read('sources.csv')}
assert [(x['collection'],x['id'])for x in sel]==[(x['collection'],x['id'])for x in s[73:]]
assert all(x['source']in mf for x in r)
print(len(r),'total rows with manifest entry')
print('Changed files in addition set',[(Path(p).name)for p in links(new)if not p.startswith('http')and digest(p)!=mf[p]['sha256']])
print('Missing local locations',len([p for p in links(r) if not p.startswith('http') and not Path(p).exists()]))
print('Fields on 107',sum(bool(x['review_note'])for x in read('Archive.csv')))
print('Keys',len(set((x['collection'],x['id'])for x in r)))
for f in Path('pdf').glob('*.pdf'):
 pages=[p.extract_text()for p in PdfReader(f).pages]
 text='\n'.join(pages)
 assert '�' not in text
 ids=read('Archive.csv')if f.stem=='Archive' else new if f.stem=='Corrections'else s
 missing=[x['id']for x in ids if not re.search(r'\b'+x['id']+r'\s*/',text)]
 print(f.stem,len(ids),'IDs, missing',missing,'shortest',min(map(len,pages)))
 assert not missing
 if f.stem!='Archive':
  assert len(re.findall('RANK [0-9]+ /',text))==50
  print('pages',[(i+1, [x for x in ['R06','R16','R29','R31','R65','R73','RANK 5 /'] if x in t]) for i,t in enumerate(pages) if any(x in t for x in ['R06 /','R16 /','R29 /','R31 /','R65 /','R73 /','RANK 5 /'])][:8])
