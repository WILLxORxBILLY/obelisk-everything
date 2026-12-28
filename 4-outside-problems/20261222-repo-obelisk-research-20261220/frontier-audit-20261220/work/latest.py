from sweep import *
from xml.etree import ElementTree as ET
url=next(csv.DictReader(open('IndexChecks.csv')))['url']
s,status=get(url)
Path('work/window.xml').write_text(s)
print(status,ET.fromstring(s).findtext('{*}totalResults'),flush=True)
time.sleep(3.2)
log=[]
for c in cats:
 url='https://arxiv.org/list/'+c+'/new'
 s,status=get(url);a=list(parse(s))
 lines=[l for l in clean(s).split('Title:')[:1]]
 date=re.findall(r'(?:Mon|Tue|Wed|Thu|Fri|Sat|Sun)\w*,? \d+ [A-Za-z]+ 2026',s)
 header=' / '.join([clean(z)[:95] for z in re.findall('<h3.*?>(.*?)</h3>',s,re.S)])
 log.append([url,status,len(a),len(set(k for k,v in a)),','.join(dict.fromkeys(date))[:60],header[:290]])
 for b in s.split('<dt>')[1:]:
  m=re.search('href ?= ?"/abs/([^"]+)"',b);v=re.search('list-title.*?</span>(.*?)</div>',b,re.S);ab=re.search(r'<p class=.mathjax.>(.*?)</p>',b,re.S)
  if m and v:
   with open('work/new.jsonl','a') as f:print(json.dumps([c,m[1],clean(v[1]),clean(ab[1]) if ab else '']),file=f)
 with open('Updates.csv','w') as f:csv.writer(f).writerows([['url','status','parsed','distinct','date','sections']]+log)
 print(log[-1],flush=True)
 if status in ('429','503'):break
 time.sleep(3.2)
