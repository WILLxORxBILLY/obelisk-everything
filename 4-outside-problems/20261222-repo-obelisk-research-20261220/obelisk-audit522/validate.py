from source import *
from pypdf import PdfReader
for fname,cfile,n in [('Obelisk','Selections',301),('Folders','Folders',415),('Archive','Archive',107),('Evidence','Findings',17)]:
 doc=PdfReader('pdf/'+fname+'.pdf')
 rows=read(cfile+'.csv');assert len(rows)==n
 pages=[p.extract_text()for p in doc.pages];s='\n'.join(pages)
 missing=[x['id']for x in rows if not re.search(r'\b'+x['id']+r'\s*/',s)]
 print(fname,n,len(pages),missing,s.count('�'),min(map(len,pages)))
 assert not missing
 if fname=='Obelisk':
  assert len(re.findall(r'Rank \d+\s*/',s))==64
  print([(key,next(i+1 for i,p in enumerate(pages)if key+' /' in p))for key in ['J03','J10','J11','R01','R73']])
r=read('register.csv');m={x['source']for x in read('sources.csv')}
print('Missing locations',len([p for p in links(r) if not p.startswith('http') and not Path(p).exists()]))
assert not links(r)-m and len(set((x['collection'],x['id']) for x in r))==len(r)
print('All sources mapped, all keys unique',len(r))
