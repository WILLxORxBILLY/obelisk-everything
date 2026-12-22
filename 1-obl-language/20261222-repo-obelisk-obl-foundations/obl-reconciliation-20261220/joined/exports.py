from inventory import *
import zipfile,logging
from pypdf import PdfReader
logging.disable(logging.CRITICAL)
extensions=set('.py .ts .jsonl .json .rs .js .swift .lean .obl .log .md .markdown .txt .html .htm .rst .yaml .toml .xml .tex .csv .tsv .ndjson .typ .jl .mjs .cpp .h .java'.split())
rx=[re.compile(b'(?i)'+x) for x in [rb'obelisk|otherness|factspace|qntm.oblsk',rb'\.obl\b',rb'singular context|each expression|expression is|markov',rb'determinism|handoff|provenance|execution law|semantic dictionary',rb'F22|F23|F24|formulation envelope']]
def screen(f):
 h=hashlib.sha256();n=0;a=[False]*len(rx);tail=b''
 while b:=f.read(512*1024):
  h.update(b);n+=len(b)
  for i,r in enumerate(rx):a[i]=a[i] or bool(r.search(tail+b))
  tail=b[-96:]
 return [n,h.hexdigest(),*map(int,a)]
def analyze(p):
 rows=[];name=str(p.relative_to(H));ext=p.suffix.lower()
 try:
  if ext in ('.docx','.zip'):
   with zipfile.ZipFile(p) as z:
    rows.append([name,'','directory',len(z.infolist())])
    for x in z.infolist():
     if x.is_dir() or Path(x.filename).suffix.lower() not in extensions:continue
     if x.file_size>256*1024**2:rows.append([name,x.filename,'large',x.file_size]);continue
     try:
      with z.open(x) as f:rows.append([name,x.filename,'member',*screen(f)])
     except Exception as e:rows.append([name,x.filename,type(e).__name__])
  elif ext in extensions:
   with p.open('rb') as f:rows.append([name,'','file',*screen(f)])
  elif ext=='.pdf' and re.search(r'obel|obl|arken|synthes|gemini|grok|cursor|claude|expression|session|codex|canonicle',p.name,re.I):
   import io
   r=PdfReader(str(p))
   for i,page in enumerate(r.pages):
    try:rows.append([name,i+1,'page',*screen(io.BytesIO(page.extract_text().encode()))])
    except Exception as e:rows.append([name,i+1,type(e).__name__])
 except Exception as e:rows.append([name,'',type(e).__name__])
 return rows
if __name__=='__main__':
 paths=[]
 for d in ['Downloads','Developer/obelisk-session-logs','Developer/obelisk-replay-archives','Developer/obelisk-review-artifacts','Developer/obelisk-v8','ArkenOS/qntm-oblsk/obelisk/spec','Documents/Archives/Obelisk']:
  for r,dirs,files in __import__('os').walk(H/d):
   dirs[:]=[x for x in dirs if x not in {'.git','.local','node_modules','target','.lake','.venv','vendor'}]
   paths.extend(p for x in files if (p:=Path(r)/x).is_file() and not p.is_symlink() and p.suffix.lower() in extensions.union({'.zip','.docx','.pdf'}))
 book=collections.Counter()
 with open(D/'exports.tsv','w') as out,concurrent.futures.ProcessPoolExecutor(4) as pool:
  w=csv.writer(out,delimiter='\t');w.writerow(['file','memberOrPage','mode','sizeOrCount','digest','obelisk','obl','owner','method','late'])
  for result in pool.map(analyze,sorted(paths),chunksize=3):
   for row in result:w.writerow(row);book[row[2]]+=1
 print(len(paths),book)
