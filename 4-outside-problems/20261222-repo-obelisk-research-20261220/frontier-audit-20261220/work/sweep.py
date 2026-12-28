import re,html,json,os,time,subprocess,csv,datetime,urllib.parse as u
from pathlib import Path
def get(url):
 r=subprocess.run(['curl','-LsS','--max-time','35','-w','\n%{http_code}',url],stdout=subprocess.PIPE)
 return r.stdout.decode(errors='replace').rsplit('\n',1)
cats='quant-ph cs.IT math.IT math.OA math.FA cs.CC cs.DS math.CO math-ph stat.ML'.split()
def clean(t):return ' '.join(html.unescape(re.sub('<[^>]*>','',t)).split())
def parse(t):
 for b in t.split('<dt>')[1:]:
  a=re.search('href ?= ?"/abs/([^"]+)"',b);tt=re.search('list-title.*?</span>(.*?)</div>',b,re.S)
  if a and tt:yield (a[1],clean(tt[1]))
def run():
 found={};log=[]
 for c in cats:
  for ep in ['2026-12','recent']:
   url=f'https://arxiv.org/list/{c}/{ep}?show=2000'
   if ep=='2026-12' and c=='quant-ph':t=Path('work/list.html').read_text();status='200'
   else:t,status=get(url);time.sleep(3.2)
   a=list(parse(t));m=re.search('Total of (.*?) entries',t)
   dates=re.findall(r'(?:Mon|Tue|Wed|Thu|Fri|Sat|Sun),? \d+ [A-Za-z]+ 2026',t)
   log.append([url,status,m[1] if m else '',len(a),a[0][0] if a else '',a[-1][0] if a else '', ', '.join(dict.fromkeys(dates))[:170]])
   print(log[-1],flush=True)
   for k,v in a:
    if k not in found:found[k]=[v,[]]
    found[k][1].append(c+'/'+ep)
   Path('work/titles.json').write_text(json.dumps(found,ensure_ascii=False))
   with open('Listings.csv','w') as f:csv.writer(f).writerows([['link','http','stated_count','parsed','first_id','last_id','day_headings']]+log)
   if status in ['429','503']:return
 if True:
  for key in ['2612.29426','2612.25000']:
   t,status=get('https://arxiv.org/abs/'+key);time.sleep(3.2)
   print(key,status,clean(t[t.find('submission-history'):][:1150])[:340],flush=True)
if __name__=='__main__':run()
