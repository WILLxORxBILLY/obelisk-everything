from lstat import *
for k,i,n,b,a,c,ii,m,h in sorted(allrows,key=lambda r:-r[8]):
 if 279<=i<=287:continue
 p=L[k][0];y=[]
 for line in open(p):
  x=json.loads(line)
  if x['kind']!='user':continue
  s=re.sub(r'<system-reminder>.*?</system-reminder>','',protect(x.get('text','')),flags=re.S);s=' '.join(s.split())
  if s.startswith('<task-notification>') or not s or special.search(s):continue
  if not y or 'obelisk'in s.lower():y.append(s)
 if y:print(i,'|',y[0][:110],'|',y[-1][:110]if len(y)>1 else '')
