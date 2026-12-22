import csv,json,pathlib,sys
for a in csv.DictReader(open('../obl-settlement-20261220/authority/residuals.tsv'),delimiter='\t'):
 if a['registry_id'] in sys.argv[1:]:
  import itertools
  z=json.loads(next(itertools.islice(open(a['primary_source_path']),int(a['primary_source_line'])-1,None)))
  t=z['payload']['content'][0]['text']
  j=t.find(a['original_claim'][:12])
  print(a['registry_id'],j,len(t),t[max(0,j-640):j+600])
