from sweep import *
import pypdf,logging
logging.disable(logging.CRITICAL)
plus={}
def add(k,p,s):
 assert not special.search(s) and not sensitive.search(s)
 P('history/'+k).write_text(s)
 plus[k]=[p,len(s),sha(s)]
for x in json.load(open('downloads/docs.json')):
 if x['status']=='screened' and x['index']in [1,4,7,10,11,14,17,42,47,48,51]:
  doc=pypdf.PdfReader(io.BytesIO(fetch(x['path'])))
  s='\n'.join('[PDF page '+str(j)+']\n'+p.extract_text()for j,p in enumerate(doc.pages,1));add('P'+str(x['index']),x['path'],s)
for j,p in enumerate(['SESSION-TRANSCRIPT_1.md','SIDE-CHAT-TRANSCRIPT.md','THIS-SIDE-CHAT.md','TRANSCRIPT-20261110-20261112.md','session_transcript_and_technical_synthesis.md','transcript.md'],1):add('M'+str(j),p,(H/p).read_text())
P('downloads/extended.json').write_text(json.dumps(plus,indent=1))
from page import pages
for k in plus:print(k,len(pages(k)),plus[k][0][:45])
print(len(plus),sum(x[1]for x in plus.values()))
