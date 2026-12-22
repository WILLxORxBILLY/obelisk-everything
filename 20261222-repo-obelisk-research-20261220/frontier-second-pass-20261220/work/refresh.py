from importing import *
import sys, xml.etree.ElementTree as ET
dest=Path('work')/('arxiv-'+datetime.datetime.utcnow().strftime('%Y%m%d-%H%M%S'));dest.mkdir()
d=datetime.datetime.utcnow().replace(second=0,microsecond=0)
def query(q,a,b,typ):
 url='https://export.arxiv.org/api/query?'+u.urlencode({'search_query':'('+ ' OR '.join('cat:'+c for c in cats)+')'+(' AND submittedDate:['+a+' TO '+b+']' if typ=='submitted' else ''),'max_results':1000,'sortBy':'submittedDate' if typ=='submitted' else 'lastUpdatedDate','sortOrder':'descending'})
 t,st=get(url);(dest/(q+'.xml')).write_text(t);time.sleep(3.3)
 try:
  x=ET.fromstring(t);cnt=x.findtext('{*}totalResults');entries=x.findall('{*}entry')
  res=[[r.findtext('{*}id'),r.findtext('{*}published'),r.findtext('{*}updated'),' '.join(r.findtext('{*}title').split())] for r in entries]
  with (dest/(q+'.csv')).open('w') as f:csv.writer(f).writerows([['url','posted','updated','title']]+res)
  print(q,st,url,cnt,len(res),res[0][:3] if res else '',flush=True)
 except:print(q,st,'unparsed',flush=True)
for typ,a,b in [('now',d-datetime.timedelta(days=2),d),('control',d-datetime.timedelta(days=4),d-datetime.timedelta(days=2)),('end',datetime.datetime(2026,12,19),datetime.datetime(2026,12,20,23,59)),('updates',d,d)]:query(typ,a.strftime('%Y%m%d%H%M'),b.strftime('%Y%m%d%H%M'),'submitted' if typ!='updates' else typ)
found=json.loads(Path('../frontier-audit-20261220/work/titles.json').read_text());out={}
with (dest/'listing.csv').open('w') as f:
 w=csv.writer(f);w.writerow(['url','HTTP','total','parsed','newid','dates'])
 for c in cats+'math.DS math.GR math.PR math.RT math.OC math.ST math.CT math.AT math.NA cs.FL cs.DM cs.GT cs.LO cs.LG cs.AR cs.ET eess.SP physics.optics cond-mat.stat-mech cond-mat.str-el'.split():
  if len(sys.argv)>1 and c not in cats:continue
  for off in range(0,10000,2000):
   url=f'https://arxiv.org/list/{c}/2026-12?skip={off}&show=2000'
   if off==0:url=url.replace('skip=0&','')
   t,st=get(url);a=list(parse(t));time.sleep(3.3);m=re.search('Total of ([0-9,]+) entries',t);n=int(m[1].replace(',','')) if m else len(a)
   fresh=0
   for k,v in a:
    if k not in found and k not in out:fresh+=1
    if k not in found:out.setdefault(k,[v,[]])[1].append(c)
   dates=re.findall(r'(?:Mon|Tue|Wed|Thu|Fri|Sat|Sun),? \d+ [A-Za-z]+ 2026',t)
   w.writerow([url,st,n,len(a),fresh,' '.join(dict.fromkeys(dates))[:120]]);f.flush();print(c,st,n,len(a),fresh,flush=True)
   (dest/'titles.json').write_text(json.dumps(out))
   if st=='429':sys.exit()
   if n<=off+len(a) or not a:break
