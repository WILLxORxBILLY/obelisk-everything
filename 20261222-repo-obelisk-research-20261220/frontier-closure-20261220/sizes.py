import csv,subprocess as s
for r in csv.DictReader(open('../frontier-second-pass-20261220/AdjacentLeads.csv')):
 if r['path'].endswith('.tar.gz') and r['repo'].endswith('build'):
  print(r['sha'],s.check_output(['gh','api','repos/'+r['repo']+'/contents/'+r['path'].rsplit('/',1)[0]+'?ref='+r['commit'],'--jq','.[] | select(.name=="source.tar.gz") | .size'],timeout=30).decode().strip(),flush=True)
