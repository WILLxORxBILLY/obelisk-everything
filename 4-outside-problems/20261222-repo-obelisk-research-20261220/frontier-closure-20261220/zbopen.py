import urllib.request as u, urllib.parse as p, urllib.error as e,json,time
queries=['ti:"phantom codes"','ti:"quantum soft-covering"','ti:"common information" & ti:"parity"','ti:"Wyner common information"','ti:"quantum weight reduction"','ti:"fermionic" & ti:"entropy"','ti:"stabilizer codes" & ti:"permutation"','ti:"Rényi" & ti:"optimizer"','ti:"quantum LDPC codes"']
for i,q in enumerate(queries):
 url='https://api.zbmath.org/v1/document/_search?'+p.urlencode({'search_string':q,'results_per_page':10})
 try:
  try:b=u.urlopen(url,timeout=16).read()
  except e.HTTPError as err:b=err.read()
  r=json.loads(b);rows=r.get('result') or []
  print(q,r['status']['internal_code'],r['status']['nr_total_results'],len(rows),url,flush=True)
  with open('zb-'+str(i)+'.json','w') as f:json.dump([{'id':x.get('id'),'title':x.get('title'),'doi':x.get('doi')} for x in rows],f)
 except Exception as err:print(q,type(err).__name__,flush=True)
 time.sleep(1.2)
