from sweep import *
import pypdf,logging
logging.disable(logging.CRITICAL)
for x in json.load(open('downloads/docs.json')):
 if x['status']=='screened' and x['index']in [4,7,10,11,14,17,47,48,51]:
  doc=pypdf.PdfReader(io.BytesIO(fetch(x['path'])));a=doc.pages[0].extract_text();b=doc.pages[-1].extract_text()
  print(x['index'],x['p'],a[:140].replace('\n',' '),b[-110:].replace('\n',' '))
