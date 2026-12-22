import urllib.request as u,urllib.parse as p,re
for url in ['https://scholar.google.com/scholar?q=%22phantom+codes%22+%22distance%22+permutation+logical+CNOT','https://mathscinet.ams.org/mathscinet/search/publications.html?pg1=ALLF&s1=phantom%20codes','https://api.zbmath.org/v1/document/_search?search_string=ti%3A%22Phantom%20Codes%22']:
 try:
  with u.urlopen(url,timeout=20) as f:
   s=f.read().decode(errors='ignore');print(url,f.status,len(s),re.findall('<title>(.*?)</title>',s)[:1],[(t,s.lower().count(t)) for t in ['captcha','sign in','unusual traffic','gs_ri','mathscinet','permutation','quantum','phantom codes']],flush=True)
 except Exception as e:print(url,type(e).__name__,getattr(e,'code',''))
