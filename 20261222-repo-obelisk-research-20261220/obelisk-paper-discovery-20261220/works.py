from pathlib import Path
from collections import Counter, defaultdict
import re,csv,os,json,hashlib
D=Path.home()/'Developer';W=D/'obelisk-v6-wt';O=W/'obelisk-results-20261220';H=Path.home()
def read(p):
 with open(p,encoding='utf-8-sig') as f:return list(csv.DictReader(f))
def save(fn,rows,keys):
 with open(fn,'w',encoding='utf-8-sig') as f:
  w=csv.writer(f);w.writerow(keys.split());w.writerows(rows)
def clean(s,n=650):
 s=' '.join(s.split()).strip()
 return s[:n].rsplit(' ',1)[0]+' …' if len(s)>n else s
def blocked(s):return re.search(r'(?i)cryptanaly|cryptograph|discrete.log|\bRSA\b|\bAES\b|api[_ -]?key|private key|@gmail|access[_ -]?token|BEGIN [A-Z]* PRIVATE|keychain|password|secp256|ECDLP',s)
exc=re.compile(r'(?i)(?:^|/)(?:raw|\.git|\.lake|\.venv|\.cache|node_modules|__pycache__|site-packages|vendor|olean[s]?|\.claude|\.codex|\.letta|Mathlib|libraries|downloads|papers/arxiv|transcripts?|rollouts?|third_party|\.rustup|\.agents|chats?|skills|_from-tmp.*?|_rescued.*?|private|tool[-_]results?|external|logs|\.obsidian|lab/wpapers|tests/fixtures|arxiv|secrets|references/[^/]+)(?:/|$)|(?i:transcript|conversation|raw.session|[/-]prompt[s_-]?\.|\.min\.|/AGENTS\.md|/CLAUDE.md|/SKILL.md|tool.calls|user[-_]input|instructions\.md|verbatim|session.dump|/tmp_b\d|token.json|arxiv\.org|/package-lock)')
def first(p,s):
 m=re.search(r'(?im)^(?:#\s+|\\title\s*\{|title:\s+|= |/[-]!\s*#\s+)([^\n]{3,210})',s)
 t=m[1].strip(' #{}"') if m else p.stem
 if t.lower() in ['report','result','readme','proof','theorems','evidence','read','main','index','theory','note','synthesis','results','notes','audit','summary','brief','final report','open questions','theorem']:t=p.parent.name+' · '+t
 return clean(t,180)
def getpart(s,lean=False):
 if lean:
  a=list(re.finditer(r'(?m)^(?:(?:private|protected|noncomputable) )?(?:theorem|lemma)\s+([^\s(:]{1,100})',s))
  if not a:return 0,'',1
  m=max(a,key=lambda m:(bool(re.search('(?i)main|iff|sharp|unique|complete|exact|minimal|bound|threshold|impossible|classification|counterexample|recovery',m[1])),m.start()))
  return len(a),clean(s[m.start():m.start()+1100].split(':=')[0]),s.count('\n',0,m.start())+1
 chunks=[];n=0
 for m in re.finditer(r'(?:\A|\n\s*\n)(\S[\s\S]*?)(?=\n\s*\n|\Z)',s[:90000]):
  v=m[1].strip()
  if v.startswith(('```','---','|','![','http','\\usepackage','\\documentclass','<','import ')) or len(v)<55 or re.match(r'^#.*\n?$',v):continue
  if 'file:///' in v or 'session_id' in v or len(v)>12000:continue
  u=v[:480]
  score=2*bool(re.search(r'(?i)\b(prove|proves|proved|exact|sharp|counterexample|forces?|obstruction|optimal|lower bound|if and only if|impossible|necessary|suffices|conjectur\w*|hypothesi\w*|theorem|separation|admits)\b',u))
  score+=4*bool(re.match(r'(?i)^[>*#\s_-]*(?:main result|main theorem|what was proved|result\b|theorem\b|claim\b|conclusion|abstract|what holds|verdict|proposition|answer\b|finding\b|summary\b|conjecture\b|hypothesis\b|\\begin\{(?:abstract|theorem))',u))
  if score>=2:n+=1
  if re.search(r'(?i)reproduce|running the|python3|\.py\b|replay|bibliogr|sha256|git status|\.lean\b|\.log\b',u):score-=2
  if len(v)>160:score+=1
  chunks.append((score,-m.start(1),v))
 if not chunks:return 0,'',1
 _,idx,v=max(chunks)
 return n,clean(v,880),s.count('\n',0,-idx)+1
if __name__=='__main__':
 old=read(O/'register.csv');direct={x[k] for x in old for k in ['source','companion']};oldsha={x['sha256'] for x in read(O/'sources.csv') if x['sha256']};broad={x['sha256'] for x in read(O/'studies.csv')}
 by=defaultdict(list);paths=[];tot=Counter();seen={};rows=[];fc=Counter()
 bases=[W,D/'obelisk-v7/research/v7',D/'obelisk-v7/research',D/'obelisk-v7/research/codex-studies',D/'obelisk-v6/research',D/'obelisk-v6/lane',D/'obelisk-v6/lemmas',D/'obelisk-v8',D/'obelisk-frontier/lanes',D/'obelisk-frontier-lean',D/'obelisk-target',D/'obelisk-v7-wt',D/'lean-push',H/'ArkenOS/qntm-oblsk/.arkenos/harvest',H/'ArkenOS/qntm-oblsk/obelisk',H/'ArkenOS/obelisk-palomar',H/'ArkenOS/obelisk-v7-ship',H/'quantum-obelisk',H/'.codex/worktrees']
 visited=set()
 for base in bases:
  if not base.is_dir():continue
  for group in sorted(base.iterdir()):
   if group.name.startswith('.') or group.resolve() in bases or group.is_symlink() or group.name in ['obelisk-results-20261220','obelisk-paper-discovery-20261220','full-scale-audit-2026-12-19','earlier-files','codex-sources','v7-worktree','worktrees','_rescued-20261209-late','_from-tmp-20261209','target','oleans','tools','node_modules','sessions','output','tmp','raw','transcripts','cache','logs','env','dist','sources','bin'] or exc.search(str(group)):continue
   if group.is_file() and group.suffix.lower() not in ['.md','.rst','.lean','.tex','.typ','.obl','.qmd']:continue
   name=str(group)
   by[name]=[]
   for d,ds,fs in os.walk(group) if group.is_dir() else [(str(base),[],[group.name])]:
    ds[:]=[x for x in ds if not x.startswith('.') and x not in ('bin','venv','target','dist','out','build','testdata','codex-sources','earlier-files','site','fixtures') and not exc.search(d+'/'+x)]
    for file in sorted(fs):
     p=Path(d)/file
     if p.suffix.lower() not in ['.md','.rst','.lean','.tex','.typ','.obl','.qmd','.adoc','.org','.mdx'] or exc.search(str(p)) or p in visited:continue
     visited.add(p)
     try:
      if not p.is_file() or not 100<=p.stat().st_size<=3000000:continue
      b=p.read_bytes();s=b.decode(errors='replace')
     except OSError:continue
     if blocked(s+' '+str(p)) or '\x00' in s[:1024]:continue
     h=hashlib.sha256(b).hexdigest();link='direct' if str(p) in direct else 'same bytes' if h in oldsha else 'in old broad index' if h in broad else 'outside old study list'
     paths.append([name,str(p),h,link]);fc[link]+=1
     if h in seen:
      by[name].append((seen[h],str(p)));continue
     lean=p.suffix.lower()=='.lean';n,v,l=getpart(s,lean)
     if not v:continue
     typ='Lean declaration' if lean else 'Typeset source' if p.suffix in ('.tex','.typ') else 'Obelisk language' if p.suffix=='.obl' else 'Study excerpt'
     t=first(p,s)
     if lean and t==p.stem:t=t+' · '+v.split(' ')[1][:65]
     score=min(n,7)+min(len(s)//1200,6)+3*(p.stem.lower() in ('readme','report','results','result','theorems','proof','synthesis','read','main','final','study'))+min(0,-len(p.parts)+len(group.parts)+1)
     pos=len(rows);rows.append([f'W{pos+1:05}',t,v,typ,link,str(p),l,'',name,h,n,score]);seen[h]=pos;by[name].append((pos,str(p)))
 save('study-paths.csv',paths,'group path sha256 prior')
 save('works.csv',rows,'id title statement status scope source line companion group sha256 markers score')
 idx=[]
 for g,items in by.items():
  if not items:idx.append([g,0,0,'','','','','']);continue
  m=sorted(items,key=lambda i:(rows[i[0]][-1],-len(i[1])),reverse=True)
  k,p=m[0];y=rows[k];idx.append([g,len(items),sum(int(rows[i][10]) for i,p in items),y[0],y[1],p,y[6],y[2]])
 save('study-folders.csv',idx,'group documents markers id title path line excerpt')
 print('docs',len(rows),'groups',len(idx),'with texts',sum(bool(x[1]) for x in idx),fc)
