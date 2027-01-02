from sweep import *
exec(Path('work/screen.py').read_text().split('a=json.load')[0])
extra=r'quantum.*resolvability|fermionic|resolvability|non.gaussianity|majorana|common randomness|chain rule|bell sampling|activation.*quantum|quantum.*compression|signaling dimension|dimension witness|Clifford|contextual|stochastic realiz|Hadamard|quantum property'
with open('Venues.csv','w') as fp, open('VenueHits.csv','w') as hp:
 w=csv.writer(fp);h=csv.writer(hp);w.writerow(['venue','index','pass','parsed titles','matched titles']);h.writerow(['venue','index','title','signal'])
 for k,url in json.load(open('work/urltable.json')).items():
  p=Path('work/'+k+'.html')
  if not p.exists():w.writerow([k,url,'indexed search only','','']);continue
  pat={'QIP':'<u>(.*?)</u>','FOCS':'class="paper-title">(.*?)</span>'}.get(k,'<li>\\s*<b>(.*?)</b>')
  a=[clean(z) for z in re.findall(pat,p.read_text(),flags=re.S|re.I)]
  n=0
  for z in a:
   hits=[i for i,pat in {**topics,'extra':extra}.items() if re.search(pat,z,re.I)]
   if hits:h.writerow([k,url,z,' '.join(hits)]);n+=1
  w.writerow([k,url,'program titles',len(a),n])
