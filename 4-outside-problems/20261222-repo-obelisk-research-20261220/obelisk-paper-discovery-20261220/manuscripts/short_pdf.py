from concurrent.futures import ProcessPoolExecutor
from pathlib import Path
from collections import defaultdict
from pypdf import PdfReader
import csv,hashlib,re,logging
logging.getLogger('pypdf').setLevel(logging.CRITICAL)
def read(path):
 try:
  r=PdfReader(path,strict=False)
  if not r.pages:return None
  t=(r.pages[0].extract_text() or '').strip()
  d=r.metadata or {}
  title=getattr(d,'title','') or ''
  if re.search(r'\b(?:cryptanalys|ecdlp|ffdhe|discrete.logarithm|key recover|sha[ -]?256 attack)\b',title+' '+t[:750],re.I):return None
  return path,len(r.pages),title,hashlib.sha256(Path(path).read_bytes()).hexdigest(),' '.join(t.split())[:850]
 except Exception:return None
if __name__=='__main__':
 paths=Path('pdf-paths.txt').read_text().splitlines()
 print(len(paths),flush=True)
 with ProcessPoolExecutor(5) as pool,open('pdf-heads.tsv','w',encoding='utf-8',newline='') as f:
  writer=csv.writer(f,delimiter='\t');writer.writerow(('source','pages','metadata_title','sha256','first_page_excerpt'))
  for result in pool.map(read,paths,chunksize=6):
   if result:writer.writerow(result)
