from moretexts import *
import logging,pypdf
logging.getLogger("pypdf").setLevel(logging.ERROR)
pattern=re.compile(r"(?i)\b(?:theorem|corollary|lemma|proposition|conjecture|open problem|counterexample|main result|sharp bound|hypothesis|no.go|exact minimum|classification|optimality|sharpness|proof|obstruction)\b")
bad=re.compile(r'(?i)cryptograph|cryptanaly|\bECDLP\b|\bRSA\b|discrete log|\bAES\b|@gmail|^https?://|^arXiv:|private key|api.key|sk-[A-Za-z0-9]{20}')
with open('pages.csv','w',encoding='utf-8-sig') as pages,open('pdfs.csv','w',encoding='utf-8-sig') as books:
 w=csv.writer(pages);v=csv.writer(books);w.writerow(['source','page','terms','excerpt']);v.writerow(['source','pages','hits','text_pages','sha256','opening'])
 for l in open('typeset.tsv'):
  ext,size,h,f=l.rstrip().split('\t')
  if ext!='.pdf' or re.search(r'/plates/|/open-probs-filed/|/p-vs-np/seed/|/sources/|/source/|/em-p\d|/\.build/|/reference/|/tmp/|/earlier-files/|/open-probs/|/external/|/arxiv|/source-|/references/',f,re.I):continue
  try:
   d=pypdf.PdfReader(f);n=len(d.pages);rows=[];count=0;title=''
   for i,page in enumerate(d.pages,1):
    s=' '.join(page.extract_text().replace('\x00','').split())
    if i==1:title=s[:130]
    if bad.search(s):continue
    if len(s)>60:count+=1
    m=pattern.search(s)
    if not m:continue
    body=s[max(0,m.start()-60):m.end()+460]
    if len(body)<65 or any(len(z)>135 for z in body.split()):continue
    body=re.sub(r'[\x00-\x08\x0b\x0c\x0e-\x1f]','[?]',body)
    if body.lstrip().startswith(('=','+','-','@')):body='… '+body
    rows.append([f,i,', '.join(dict.fromkeys(t.lower() for t in pattern.findall(s))),body])
   if bad.search(title):continue
   v.writerow([f,n,len(rows),count,h,title]);w.writerows(rows)
  except Exception as ex:print(f,str(ex)[:90],flush=True)
