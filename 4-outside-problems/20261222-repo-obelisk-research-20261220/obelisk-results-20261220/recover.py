import csv,collections,json,gzip,os,re,hashlib
from pathlib import Path
def csvrows(name):
 with open(name+'.csv',encoding='utf-8-sig') as f:return list(csv.reader(f))
leads={(p,int(i)) for p,i,*_ in csvrows('session-leads')[1:]}
pattern=re.compile(r'(?mi)^(?:#{1,5}\s+|\*\*)([^\n]{0,96}\b(?:theorem|conjecture|hypothesis|proposition|lemma|corollary|counterexample|impossibility|no-go|sharp threshold|sharp bound|open problem|separation|rigidity|obstruction|lower bound|upper bound|refutation|falsification|exact result|new result)\b[^\n]{0,84})$')
bad=re.compile(r'(?i)\b(crypto|ECDH|RSA|bitcoin|cryptology|blockchain|cybersecurity|browser|password|security|system prompt|exploit|vulnerability|factoring|elliptic curve|key recovery|AES|malware|hacking|seed phrase|mnemonic|encrypted|credentials?|prompt injection|leakage|vulnerable|social security|billing|clinica[l]|pathogen|transfection|virology|protein|PCR|plasmid|bacteria|biosecurity|bacterial|biosafety|bank account|medication|tor browser|malicious|antivirus|developer instructions)\b|cryptograph|cryptanaly|discrete log|private.key|/Users/[^w]|[\w.-]+@[a-z0-9-]+\.[a-z]+|sk-[\w-]{20,}|<script|<system|<codex|<developer|<tool|\b\d{3}[- .]\d{3}[- .]\d{4}\b')
# Keep only headings and bounded opening excerpts. Do not copy whole messages.
def trim(s):
 return ' '.join(re.sub(r'\[([^\]]+)\]\([^)]+\)',r'\1',s).replace('**','').replace('`','').split())
rows=[];seen=set()
for l in gzip.open('answers.gz'):
 p,n,dt,t=json.loads(l)
 if (p,n) not in leads or not re.search(r'(?i)obelisk|oblsk|palomar|otherness',t) or bad.search(t) or not os.path.isfile(p):continue
 for m in pattern.finditer(t):
  title=trim(m[1]).strip(' *#')
  if len(title)<8 or title.endswith('?'):continue
  body=re.split(r'(?m)^#{1,5} |^---',t[m.end():m.end()+1100])[0]
  body=trim(body)
  if len(body)<80 or body.startswith(('http','[','/','|','{','>')) or body[:150].lower() in seen:continue
  seen.add(body[:150].lower())
  if len(body)>750:body=body[:750].rsplit(' ',1)[0]+'…'
  rows.append(['Session excerpts','S-'+str(len(rows)+1).zfill(4),title,body,'session excerpt · unverified','Excerpt from an assistant response. Check corrections and proof scope in the originating thread. '+str(dt or '')[:19]+' · '+Path(p).name,p,n,''])
print('session extracts',len(rows))
with open('session-statements.csv','w',encoding='utf-8-sig') as f:
 w=csv.writer(f);w.writerow(csvrows('records')[0]);w.writerows(rows)
