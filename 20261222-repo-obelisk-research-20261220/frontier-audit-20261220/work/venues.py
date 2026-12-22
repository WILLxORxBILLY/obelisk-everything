from sweep import *
exec(Path('work/screen.py').read_text().split('a=json.load')[0])
v={'STOC':'stoc/stoc2026','FOCS':'focs/focs2026','ITCS':'innovations/innovations2026','SODA':'soda/soda2026','COLT':'colt/colt2026','ISIT':'isit/isit2026'}
urls={k:'https://dblp.org/db/conf/'+t+'.html' for k,t in v.items()}
urls.update(QIP='https://qip2026.lu.lv/programme/accepted-papers/',TIT='https://dblp.org/db/journals/tit/tit72.html')
extra=r'quantum.*resolvability|fermionic|resolvability|non.gaussianity|majorana|common randomness|chain rule|bell sampling|activation.*quantum|quantum.*compression|signaling dimension|dimension witness|Clifford'
with open('Venues.csv','w') as fp, open('VenueHits.csv','w') as hp:
 w=csv.writer(fp);h=csv.writer(hp);w.writerow(['venue','index','status','parsed titles','matched titles']);h.writerow(['venue','index','title','signal'])
 for k,url in urls.items():
  t,status=get(url)
  if k=='QIP':
   a=[clean(z) for z in re.findall('<strong[^>]*>(.*?)</strong>',t,flags=re.S) if len(clean(z))>14];Path('work/qip-sample').write_text(t[25000:26500])
  else:a=[clean(z) for z in re.findall('<span class="title"[^>]*>(.*?)</span>',t,flags=re.S)]
  n=0
  for z in a:
   hits=[i for i,pat in {**topics,'extra':extra}.items() if re.search(pat,z,re.I)]
   if hits:h.writerow([k,url,z,' '.join(hits)]);n+=1
  w.writerow([k,url,status,len(a),n]);fp.flush();hp.flush();time.sleep(3)
