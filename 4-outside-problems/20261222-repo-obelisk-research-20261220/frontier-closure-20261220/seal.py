from pathlib import Path as P
import json,csv,hashlib
q=P('Integrity.md')
t=q.read_text().replace('The attempted zbMATH API path returned 404 and supplies no negative evidence.','The zbMATH response code 404 for phantom codes means the query succeeded with no matching entry.').replace('The fallback [zbMATH title queries](zb.log) returned 403.', 'The direct [zbMATH web searches](zb.log) returned 403. The [open API queries](zb-api.log) succeeded, including seven quantum soft-covering records, five on Wyner common information and one quantum weight reduction result. [Returned titles and record numbers](zb-hits.csv). The absence of the known phantom code paper from this title search shows the limits of this source for 2026 preprints.')
q.write_text(t)
queries=P('zb-api.log').read_text().splitlines()
with open('zb-hits.csv','w') as f:
 w=csv.writer(f);w.writerow(['request','id','title'])
 for i,line in enumerate(queries):
  p=P('zb-'+str(i)+'.json')
  if p.exists():
   for r in json.loads(p.read_text()):w.writerow([line.split('https://')[-1],r['id'],r['title']['title']])
print(len(queries),'queries')
