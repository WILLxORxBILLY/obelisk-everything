from sweep import *
topics=['"Wyner" "noisy parity"','"binary linear constraint" Pauli dimension','"phase retrieval" symmetric bilinear forms','"binary shifts" Toeplitz','"feedback" "four messages" binary symmetric channel','Hadamard cross-polytope simplex cube']
with open('IndexChecks.csv','w') as f:
 w=csv.writer(f);w.writerow(['source','query','url','http','extent','visible response sample'])
 for src,base in [('arXiv API','https://export.arxiv.org/api/query?'),('Google Scholar','https://scholar.google.com/scholar?q='),('zbMATH','https://zbmath.org/?q='),('MathSciNet','https://mathscinet.ams.org/mathscinet/search/publications.html?pg1=ALLF&s1=')]:
  for query in topics if src!='arXiv API' else ['('+ ' OR '.join('cat:'+c for c in cats)+') AND submittedDate:[202612180000 TO 202612202359]']:
   url=base+(u.urlencode({'search_query':query,'max_results':20}) if src=='arXiv API' else u.quote(query))
   t,status=get(url);msg=clean(re.sub('<(script|style).*?</\\1>','',t,flags=re.S))[:160]
   w.writerow([src,query,url,status,len(t),msg]);f.flush(); print(src,status,msg[:115],flush=True)
   if status!='200' or re.search('unusual traffic|robot|denied|sign in|just a moment|enable javascript|captcha|attention required|blocked|consent|not available',msg,re.I):break
   time.sleep(3.5)
