import gzip,json,re,csv,collections,os,sys,hashlib
from pathlib import Path
skip=re.compile(r'/(?:tool-results|scratch/arxiv|src/arxiv|arxiv|papers/\d{4}\.|references|papers/pdf|third.party|literature|venv|vendor|Mathlib|uv-cache|\.git|\.cargo|\.rustup|\.system_generated|\.kernel-state|agent-tools|transcripts|site-packages|target/debug|target/release|deps|.cache|node_modules|skills|plugins|Claude-Backups|outputs|private-mixed|logs)/|/\.?[Ss]ecret|\.output\.|/(?:transcript|chat|prompt|inputs?|conversation|history|session|messages|dialogue|turns|rollout|verbatim|prompts|sources|transcripts|session[-_]log|agent|notes[-_]for)[.0-9_-]|/AGENTS.md|/CLAUDE.md|/memory/|/sessions/|/\.letta/|/downloads?/papers/|/tool[-_]results|/corpus/.*/arxiv|/papers/\d{4}\.',re.I)
scope=re.compile(r'(?:/obelisk[-_/ .]|/quantum-obelisk|/Obelisk/|/oblsk|/qntm-oblsk|/palomar|/open-probs/|/YES/|/OBELISK_SYNTHESIS/|/OBELISK-OUTSIDE-GIT|/\.codex/visualizations/.*/Obelisk|/Obelisk[a-z-]*\.lean)',re.I)
bad=re.compile(r'cryptanaly|crypto(?:graph|system)|\bECDLP|\bECDH\b|\bML-KEM\b|\bAES[-0-9 ]|\bRSA\b|\bSHA-?\d+ (?:collision|preimage|attack)|\bLWE\b|discrete log(?:arithm)?\b|integer factori[sz]ation|secp256|system prompt|BEGIN (?:RSA |OPENSSH )?PRIVATE|api.key|password|sk-[a-zA-Z0-9]{18}|@gmail\.com|access.token|bearer |ssh-rsa|<environment_context>|tool_call|<system>|exec_command',re.I)
headline=re.compile(r'(?im)^(?:#+[ \t]*|\*\*|\s*[-+] \*\*|\\begin\{)(?:[0-9.a-z -]{0,22})?(?:theorem|proposition|lemma|corollary|conjecture|hypothesis|open question|counterexample|result|no-go|sharp|main result|impossibility|lower bound|upper bound|classification|exact |obstruction|falsifi|negative result|proof of|claim|experiment|refutation)\b[^\n]{0,250}')
token=re.compile(r'(?i)\b(theorem|proof|conjecture|hypothesi[sz]|hypothes[ie]s|lemma|corollary|proposition|obstruction|counterexample|lower bound|upper bound|establish|prove[ds]?|impossible|sharp|experiment|held.out|falsif\w+|refuted|open problem|novelty|priority|prior art|manuscript|verified|asymptotic|optimal|exactly)\b')
def short(t,n):return ' '.join(t.split())[:n]
def key(t):return hashlib.sha256(t.strip().encode()).hexdigest()
def writer(f,header):
 a=csv.writer(open(f,'w',encoding='utf-8-sig'));a.writerow(header.split());return a
d=writer('studies.csv','path line title markers lead sha256')
c=writer('passages.csv','path line heading excerpt')
a=writer('session-leads.csv','snapshot_path line timestamp search_terms')
lean=writer('declarations.csv','path line kind name')
seen=set();sn=set();scores=collections.Counter()
for fname in sys.argv[1:]:
 for l in gzip.open(fname):
  p,h,t=json.loads(l)
  if h in seen:continue
  seen.add(h)
  if not scope.search(p) or skip.search(p) or bad.search(p):continue
  if p.endswith('.lean'):
   offset=0;ln=1
   for m in re.finditer(r'(?m)^[ \t]*(?:@\[[^\n]*?\]\s*)?(?:(?:private|public|protected|noncomputable|local)\s+)*(theorem|lemma|axiom)\s+([\w.\'₀-₉]+)',t):
    ln+=t.count('\n',offset,m.start());offset=m.start()
    if not bad.search(m[2]):lean.writerow([p,ln,*m.groups()]);scores['decl']+=1
   continue
  if not p.lower().endswith(('.md','.tex','.typ','.org','.txt')) or len(t)<160 or bad.search(t):continue
  hits=collections.Counter(x.lower() for x in token.findall(t))
  if not hits or (p.endswith('.txt') and len(hits)<4):continue
  lines=t.splitlines()
  title=next((x for x in lines[:50] if x.startswith(('# ','\\title{'))),Path(p).stem)
  inds=[i for i,x in enumerate(lines) if token.search(x) and len(x)>50 and not x.startswith(('!','|--','/','[','    ','{','<','http','#','- [','import '))]
  if not inds:continue
  ix=inds[0];lead=short(' '.join(lines[ix:ix+5]),520)
  if any(len(s)>250 for s in lead.split()):continue
  d.writerow([p,ix+1,short(title,160),', '.join(k for k,v in hits.most_common(9)),lead,h]);scores['studies']+=1
  if not p.endswith(('.md','.tex','.org','.typ')):continue
  for m in headline.finditer(t):
   i=t.count('\n',0,m.start());s=short(t[m.end():m.end()+1050].split('\n#')[0],750)
   if len(s)<60 or key(s) in sn or any(len(z)>230 for z in s.split()):continue
   sn.add(key(s));c.writerow([p,i+1,short(m[0],220),s]);scores['passages']+=1
print(scores)
for l in gzip.open('answers.gz'):
 p,i,ts,t=json.loads(l)
 if not re.search('obelisk|oblsk|palomar|otherness|Clifford',t,re.I) or bad.search(t):continue
 a.writerow([p,i,ts,', '.join(sorted(set(x.lower() for x in token.findall(t))))])
