from works import *
from localgit import getbatch
from remote import black
def getsha(b):return hashlib.sha1(b'blob '+str(len(b)).encode()+b'\0'+b).hexdigest()
def paths():
 leads=read('leads.csv')
 sizes={int(x['size'] or 0) for x in leads}
 matches=defaultdict(list)
 for x in read('remote.csv')+read('branch-delta.csv')+read('overflow.csv')+read('gitlab.csv'):
  if x['sha'] not in matches:matches[x['sha']]=[]
 try:
  old=read('study-paths.csv')
 except:old=[]
 paths=sorted(set([x['path'] for x in read(O/'studies.csv')+old]+[x['source'] for x in read(O/'sources.csv')]),key=lambda p:('/Volumes' in p,len(p)))
 new=[]
 for p in paths:
  if '!' in p or p.startswith('/Volumes/') or not p.lower().endswith(('.md','.tex','.lean','.txt','.typ','.org','.qmd','.rst')):continue
  try:
   if Path(p).stat().st_size>3000000:continue
   b=Path(p).read_bytes();h=getsha(b)
   if h in matches:new.append([h,p])
  except OSError:continue
 save('git-matches.csv',new,'sha path')
 local={x[0] for x in new};print(len(local),'local hashes')
 L=[x for x in leads if x['via']=='remote' and x['sha'] not in local]
 print('still unmatched',len(L),Counter(x['score'] for x in L))
 U=[]
 for x in L:
  p=x['path']
  if not x['repo'].startswith('WILLxORxBILLY/'):continue
  if re.search(r'(?i)materials?/|/\d+[-_]dossier|/historical/|/lit/|/test/|/tests/|/private/|/founding-downloads/|/prompts?|/prompt[-_]|/commerce/|/meetings/|/20261030-theory-bundle|/probes/|before/|/program-design|/symbol_map|/coverage/|/plans/|\.agents|/0[1-9]-cluster-ledgers|/tc-\d+|/changelog|/node_modules|/\.codex/|/staging/|/session|/tooling/|/rollout|/diary/|/developer__',p):continue
  if int(x['score'])>=4 or (int(x['score'])>=2 and re.search('(?i)conjecture|theorem|breakthrough|no-go|rigidity|manuscript|preprint|necessary|optimality|law.md|main-result|novelty|findings-mathematics|feedback_results|experimental-results|sharp-|proofs?.md',Path(p).name)):U.append(x)
 Path('fetch.json').write_text(json.dumps(U))
 print('targeted',len(U),Counter(x['repo'].split('/')[-1] for x in U))
if __name__=='__main__':paths()
