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
