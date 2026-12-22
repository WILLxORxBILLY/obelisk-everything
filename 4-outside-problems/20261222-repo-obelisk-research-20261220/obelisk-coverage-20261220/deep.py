from gaps import *
c=read('coverage.csv')
known={x['sha256']:x['source'] for x in read(I/'sources.csv') if x['sha256']}
docs={};cache={};matches=[]
for row in c:
 d=Path(row['root'])/row['folder']; hits=set(); own=set()
 for p in walk(d):
  if p.is_symlink() or any(q.lower() in {'mathlib','batteries','packages','proofwidgets','aesop','plausible','importgraph','qquote','qsort','lean4','qql','qqlib','std','lean','src'} for q in p.relative_to(d).parts[:-1] if q!='lean'):continue
  try:
   st=p.stat();key=st.st_ino,st.st_dev
   if st.st_size>80000000:continue
   if key not in cache:cache[key]=digest(p)
   h=cache[key]
  except OSError:continue
  own.add(h)
  if h in known:hits.add(h)
  if h not in docs:docs[h]=[str(p),1]
  else:docs[h][1]+=1
  matches.append(dict(file=p,sha256=h,prior=known.get(h,'')))
 row['hashes']=len(own);row['matched']=len(hits);row['unknown']=len(own-hits)
save('content.csv',c);save('paths.csv',matches)
index=[]
for h,(s,n) in docs.items():
 p=Path(s)
 if p.suffix!='.lean' or p.stat().st_size>4000000:continue
 body=p.read_text(errors='replace')
 if re.search('(?i)cryptanaly|discrete.?logarithm|key.recovery|rsa.attack|factorization.attack|password.crack|ml-kem|elliptic curve discrete',body):continue
 for i,l in enumerate(body.splitlines(),1):
  m=re.match(r'^\s*(?:@\[.*?\]\s+)?(?:(?:noncomputable|private|protected|public|local)\s+)*(theorem|lemma|axiom|conjecture)\s+([^ :({\[⦃\t]+)',l)
  if m:index.append(dict(name=m[2],kind=m[1],file=p,line=i,copies=n,sha256=h))
save('study-declarations.csv',index)
print(len(matches),len(docs),len(index))
