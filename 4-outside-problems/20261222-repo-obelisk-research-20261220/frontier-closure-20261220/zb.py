import urllib.request as u, urllib.parse as p,re,time
for term in ['ti:"phantom codes"','ti:"quantum soft-covering"','ti:"Wyner common information"','ti:"quantum weight reduction"','ti:"fermionic" & ti:"entropy"']:
 try:
  url='https://zbmath.org/?q='+p.quote(term)
  with u.urlopen(url,timeout=12) as f:
   b=f.read().decode(errors='ignore')
   print(url,f.status,len(b),re.findall(r'<title>(.*?)</title>',b,re.S)[:1],len(set(re.findall('zbMATH Open|Zbl [0-9.]+|Zbl\\s+[0-9.]+',b))),re.findall(r'.{0,18}(?:documents found|results found|No results|No documents|document-count).{0,25}',b)[:1],flush=True)
 except Exception as e:print(term,type(e).__name__,getattr(e,'code',''),flush=True)
 time.sleep(1)
