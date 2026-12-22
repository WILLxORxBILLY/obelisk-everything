import json,glob,re
for f in sorted(glob.glob('sources/q*.json')):
 d=json.load(open(f))['data'];print(f,d['total'])
 for r in d['results'][:60]:
  z=r['id'].split('/')[-1]
  if z[:2]<'24' or not re.search('automorph|CNOT|permut|reversib|Wyner|resolvability|superadditivity|compression|synchroniz|serial encoding|hypercontract|convolut|non-Gaussianity|reverse Shannon|finite automata',r['title'],re.I):continue
  print(z,r['title'][:110])
