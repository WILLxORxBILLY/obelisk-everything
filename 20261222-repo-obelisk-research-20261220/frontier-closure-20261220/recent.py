import datetime as dt,time,urllib.request as u,urllib.parse as p,xml.etree.ElementTree as E,pathlib
now=dt.datetime.utcnow().replace(second=0,microsecond=0)
stamp=lambda d:d.strftime('%Y%m%d%H%M')
cats='quant-ph cs.IT math.IT math.OA math.FA cs.CC cs.DS math.CO math-ph stat.ML'.split()
for name,days,offset in [('now',2,0),('control',4,2)]:
 q='('+' OR '.join('cat:'+c for c in cats)+') AND submittedDate:['+stamp(now-dt.timedelta(days=days))+' TO '+stamp(now-dt.timedelta(days=offset))+']'
 url='https://export.arxiv.org/api/query?'+p.urlencode(dict(search_query=q,max_results=1000,sortBy='submittedDate',sortOrder='descending'))
 b=u.urlopen(url,timeout=50).read()
 pathlib.Path(name+'.xml').write_bytes(b)
 feed=E.fromstring(b)
 print(url,feed.find('{*}totalResults').text,len(feed.findall('{*}entry')),flush=True)
 time.sleep(3.5)
