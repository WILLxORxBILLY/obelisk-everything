from scans import *
def gh(route,q):
 a=subprocess.run(['gh','api',route,'--paginate','--jq',q],capture_output=True,text=True,env=dict(os.environ,GH_PROMPT_DISABLED='1'),timeout=110)
 if a.returncode:print(route,a.returncode,a.stderr[:98],flush=True)
 return a.stdout.splitlines(),a.returncode
known={(r['repo'],r['head']) for r in table(old/'branch-log.csv') if r['status']=='walked'}
prior={(r[0],r[1]):r[2] for r in csv.reader(open(old/'branchrefs.tsv'),delimiter='\t')}
seen={r['sha'] for n in ['branch-delta.csv','remote.csv','gitlab.csv'] for r in table(old/n)}
f,w=rows('RemoteHeads','repo branch commit differs_from_first prior_tree')
g,v=rows('RemoteScreen','repo branch commit status paths newFiles')
h2,w2=rows('RemoteDelta','repo commit branch path sha size')
heads={}
for r in table(old/'tree-counts.csv'):
 repo=r['repo'];data,st=gh('repos/'+repo+'/branches?per_page=100','.[]|[.name,.commit.sha]|@tsv')
 print(repo,len(data),st,flush=True)
 for line in data:
  b,c=line.split('\t')
  w.writerow([repo,b,c,int(prior.get((repo,b))!=c),int((repo,c) in known)])
  heads.setdefault((repo,c),[]).append(b)
f.close()
for (repo,c),bs in sorted(heads.items(),key=lambda t:'canonicle' in t[0][0]):
 if (repo,c) in known:continue
 if 'canonicle' in repo and not any(re.search('(?i)obeli|oblsk|math|reconcil|handoff|theory|proof|research|session|archive|foundat|quantum',b) for b in bs):
  v.writerow([repo,bs[0],c,'adjacent · name only','','']);continue
 data,st=gh(f'repos/{repo}/git/trees/{c}?recursive=1','(.truncated|tostring),(.tree[]|select(.type=="blob")|[.sha,.size,.path]|@tsv)')
 if st or not data:v.writerow([repo,bs[0],c,'API failed','','']);continue
 fresh=0
 for l in data[1:]:
  z,sz,p=l.split('\t',2)
  if z in seen or skip.search(p) or not re.search(r'(?i)\.(lean|md|tex|typ|rst|pdf|obl|nb|ipynb|org|wl|adoc|docx|qmd|thy)$',p):continue
  if any(x in ignore for x in p.split('/')):continue
  if 'canonicle' in repo and not re.search('(?i)obelisk|oblsk|reconcil|remaining-scope|OPEN-ITEMS|/research/|theorem',p):continue
  w2.writerow([repo,c,bs[0],p,z,sz]);fresh+=1;seen.add(z)
 v.writerow([repo,bs[0],c,'partial' if data[0]=='true' else 'tree',len(data)-1,fresh]);g.flush();h2.flush()
 print(repo,c[:7],len(data),fresh,flush=True);time.sleep(.17)
