from pathlib import Path
import re,subprocess,json,os,csv,sys
os.environ['GH_PROMPT_DISABLED']='1'
def gh(p):
 r=subprocess.run(['gh','api',p],capture_output=True,timeout=90)
 if r.returncode:return {}
 return json.loads(r.stdout)
black=re.compile(r'(?i)(?:^|/)(?:node_modules|\.lake|\.claude|\.codex|vendor|\.env|credentials?|secrets?|passwords?|private|.venv|third_party|Mathlib|archives?/sessions|\.github/workflows)(?:/|$)|api[-_]?key|cryptanaly|cryptograph|discrete.log|\bRSA\b|\bAES\b|.pem$|keychain')
pat=re.compile(r'(?i)\.(?:tex|md|rst|pdf|lean|lyx|docx|typ|org|mdx|qmd|nb|ipynb|adoc|odt|pptx|rtf|obl|agda|thy|v|djvu|bib|texi|epub)$|(?:theorem|research|paper|manuscript|proof|conjecture|publication|preprint|pre-print|hypothes|proposition|corollar|synthesis|rigidity|no-go|novelty|derivation|arxiv|axiom|monograph|referee|dissertation|review|submission|finding|bound|lemma).*\.(?:txt|jsonl?|py|html|tsv|csv)$')
def valid(repo,p):
 if black.search(p):return False
 if 'canonicle' in repo and not re.search('(?i)obelisk|oblsk|theory|theorem|research/ideate|proof|final-pass|reconciliation|remaining-scope|open-items',p):return False
 return bool(pat.search(p))
if __name__=='__main__':
 with open('remote.csv','w') as f,open('tree-counts.csv','w') as c:
  w=csv.writer(f);w.writerow(['repo','sha','size','path','url'])
  z=csv.writer(c);z.writerow(['repo','tree','truncated','paths','kept','branches'])
  for rec in json.loads(Path('repositories.json').read_text()):
   n=rec['repository_full_name']
   try:
    root='repos/'+n;tree=gh(root+'/git/trees/HEAD?recursive=1');br=gh(root+'/branches?per_page=100');m=0
    for x in tree.get('tree',[]):
     if x['type']=='blob' and valid(n,x['path']):
      w.writerow([n,x['sha'],x.get('size',0),x['path'],'https://github.com/'+n+'/blob/'+rec['default_branch']+'/'+x['path']]);m+=1
    if br:
     with open('branchrefs.tsv','a') as b:
      for item in br:print(n,item['name'],item['commit']['sha'],file=b,sep='\t')
    z.writerow([n,tree.get('sha',''),tree.get('truncated','error'),len(tree.get('tree',[])),m,len(br)])
    print(n,len(tree.get('tree',[])),m,len(br),flush=True)
    c.flush();f.flush()
   except Exception as ex: print(n,type(ex).__name__)
