from scans import *
exec(open('work/remote.py').read().split('known=')[0])
import functools
a=list(table('RemoteScreen.csv'))
seen={r['sha'] for n in ['branch-delta.csv','remote.csv','gitlab.csv'] for r in table(old/n)}|{r['sha'] for r in table('RemoteDelta.csv')}
f,w=rows('Adjacent','repo branch commit count status new')
g,v=rows('AdjacentLeads','repo commit branch path sha')
@functools.lru_cache(None)
def walkgit(repo,sha,deep):
 d,st=gh(f'repos/{repo}/git/trees/{sha}'+('?recursive=1' if deep else ''),'(.truncated|tostring),(.tree[]|[.type,.sha,.path]|@tsv)')
 if st or not d:return [],False
 if d[0]=='true':return walkgit(repo,sha,False)
 out=[];ok=True
 for x in d[1:]:
  ty,obj,p=x.split('\t',2)
  if ty=='blob':
   if not skip.search(p):out.append((obj,p))
  elif ty=='tree' and not deep:
   children,t=walkgit(repo,obj,True);ok=ok and t;out+=[(k,p+'/'+j) for k,j in children]
 return out,ok
for x in sorted(a,key=lambda x:(x['status']!='API failed',x['status']!='partial')):
 if x['status']=='tree':continue
 repo,b,c=x['repo'],x['branch'],x['commit'];new=0
 if x['status']=='API failed':
  info,_=gh(f'repos/{repo}/git/commits/{c}','.tree.sha')
  if info==['4b825dc642cb6eb9a060e54bf8d69288fbee4904']:
   w.writerow([repo,b,c,0,'empty',0]);f.flush();continue
 data,ok=walkgit(repo,c,x['status']!='partial' and not repo.endswith('/canonicle'))
 for k,p in data:
  if k in seen or not re.search('obelisk|oblsk|reconcil|remaining-scope|OPEN-ITEMS|qntm-obl',p,re.I) or not re.search(r'(?i)\.(md|txt|lean|rst|pdf|tex|obl|typ|qmd|docx|zip|tgz|7z|tar|gz|zst)$',p):continue
  seen.add(k);v.writerow([repo,c,b,p,k]);new+=1
 w.writerow([repo,b,c,len(data),'tree' if ok else 'partial',new]);f.flush();g.flush()
 if len(data)>30000:walkgit.cache_clear()
 time.sleep(.3)
