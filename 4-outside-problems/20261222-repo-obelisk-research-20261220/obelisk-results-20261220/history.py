from pathlib import Path
import csv,subprocess,re,hashlib,collections
roots=[Path('../../obelisk-'+s).resolve() for s in ['v4','v6','v7']]+[Path.home()/'ArkenOS/qntm-oblsk/obelisk']
seen={l.split('\t')[0] for f in ['local-hash.tsv','vault-hash.tsv'] for l in open(f) if '\t' in l}
def git(*args):return subprocess.check_output(['git','-C',str(root),*args],env={**__import__('os').environ,'GIT_NO_LAZY_FETCH':'1','GIT_OPTIONAL_LOCKS':'0'})
with open('git-history.csv','w',encoding='utf-8-sig') as f:
 w=csv.writer(f);w.writerow(['repository','blob','path','sha256','headline','matched_words'])
 for root in roots:
  if not (root/'.git').exists():continue
  refs=git('for-each-ref','--format=%(refname)').splitlines()
  if not refs:continue
  ls=git('rev-list','--objects','--all').decode(errors='replace').splitlines();names={}
  for l in ls:
   h,_,p=l.partition(' ')
   if p.lower().endswith(('.md','.tex','.org','.typ','.lean')) and not re.search('(?i)transcript|session|prompt|conversation|diary|token|credential|mathlib|vendor|extern|node_modules|\.lake/|private|[/.]env|api[-_]key|auth/|\.claude|\.codex|/skills/|/papers/\d|scratch/arxiv|/tool[-_]results',p):names[h]=p
  sizes=git('cat-file','--batch-all-objects','--batch-check=%(objectname) %(objectsize)').decode().splitlines()
  ids=[l.split()[0] for l in sizes if l.split()[0] in names and int(l.split()[1])<2000000]
  cnt=collections.Counter()
  for start in range(0,len(ids),200):
   batch=ids[start:start+200];q=subprocess.run(['git','-C',str(root),'cat-file','--batch'],input=('\n'.join(batch)+'\n').encode(),stdout=subprocess.PIPE,check=True)
   j=0
   for h in batch:
    k=q.stdout.index(b'\n',j);num=int(q.stdout[j:k].split()[-1]);j=k+1;b=q.stdout[j:j+num];j+=num+1;hd=hashlib.sha256(b).hexdigest()
    if hd in seen:cnt['seen']+=1;continue
    seen.add(hd);s=b.decode(errors='replace')
    if re.search('(?i)cryptanaly|cryptograph|discrete.log|\\bRSA\\b|\\bAES\\b|@gmail|api[_ -]?key|<script|password|private key',s):continue
    tags=set(z.lower() for z in re.findall(r'\b(?:theorem|lemma|conjecture|hypothesis|proof|refuted|counterexample|sharp|prior art|novelty|proposition|empirical|experiment)\b',s,re.I))
    if not tags:continue
    title=re.search('(?m)^(?:# |theorem |lemma |\\\\title[{])(.{4,145})',s)
    w.writerow([root,h,names[h],hd,title[1] if title else '',', '.join(sorted(tags))]);cnt['new']+=1
  print(root,len(refs),len(ls),len(ids),cnt,flush=True)
