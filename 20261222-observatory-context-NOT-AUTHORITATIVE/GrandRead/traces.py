import sys,json
sys.path.insert(0,'../Grand150')
D=json.load(open('corpus.json'))
def get(n):
 E=[];u=0
 for k,l,role,h,length,status in D[str(n)]['rows']:
  a=l.split('.');r={'user':'U','assistant':'A'}.get(role,role);u+=r=='U'
  E.append((a[0],(u,r,a[1]if len(a)==3 else '1',a[-1],0,h if status!='excluded' else '[metadata only]')))
 return E
from check import run,kernel
import json,hashlib,collections
from pathlib import Path
T=Path('traces');T.mkdir(exist_ok=True)
def ids(items):
 d={};return [d.setdefault(t,len(d)) for t in items]
def judge(source,target):
 f={};collision=None
 for j,(s,t) in enumerate(zip(source,target)):
  i=f.setdefault(s,j)
  if target[i]!=t:return 'refute',[i+1,j+1]
 return 'prove',None
def trace(n):
 seq=get(n);m=len(seq);cases=[];body=[];roles=[];current=[];occ=[];masked=[]
 for j,(k,(u,r,s,l,t,b)) in enumerate(seq):
  cases.append('i'+k+'s'+str(s)+'l'+str(l));body.append((b,None if b!='[metadata only]' else j));roles.append(r);current.append((k,u));occ.append((k,s,l));masked.append(int(b=='[metadata only]'))
 tag=ids(body);words=ids(current)
 assert len(set(occ))==len(seq)
 actions=[(i+1 if i<m-1 else i) for i in range(m)]
 visible=[('UCA'.index(r),u)for r,u in zip(roles,masked)]
 now=ids(visible);future=now;depth=0
 while True:
  q=ids((future[j],future[a])for j,a in enumerate(actions))
  if q==future:break
  depth+=1;future=q
 lead=ids((tag[j],roles[j])for j in range(m))
 nextbody=[tag[j]for j in actions];end=[int(j==m-1)for j in range(m)]
 nextrole=[now[j] for j in actions]
 src=['model Trace { case ['+','.join(cases)+'] }']
 logs={}
 def col(name,x):
  src.append(kernel.col(name,x));logs[name]=x
 for k,x in [('textKey',tag),('roleKey',now),('traceKey',future),('laterRole',nextrole),('laterTrace',[future[j]for j in actions]),('utterance',lead),('nextText',nextbody),('ordinalKey',list(range(m))),('entryKey',words),('terminal',end),('isUser',[int(x=='U')for x in roles]),('isFinal',[int(x=='A')for x in roles]),('hidden',masked),('unit',[1]*m)]:col(k,x)
 src+=['read disclosed = other(unit,hidden)','read availableAnswer = change(disclosed,isFinal)','read visibleQuestion = change(disclosed,isUser)']
 logs['availableAnswer']=[int(r=='A' and not h)for r,h in zip(roles,masked)]
 logs['visibleQuestion']=[int(r=='U' and not h)for r,h in zip(roles,masked)]
 evidence={}
 for a,b in [('textKey','nextText'),('utterance','nextText'),('roleKey','laterRole'),('entryKey','availableAnswer'),('traceKey','laterTrace'),('ordinalKey','nextText'),('roleKey','visibleQuestion'),('traceKey','availableAnswer')]:
  verdict,pair=judge(logs[a],logs[b]);src.append(f'{verdict} covers({a},{b})');evidence[a+'→'+b]=pair
 p=T/(str(n)+'.obl');p.write_text('\n'.join(src)+'\n');result=run(p)
 if not result:raise ValueError(n)
 return dict(n=n,cases=m,omitted=sum(masked),depth=depth,classes=len(set(future)),witnesses=evidence,**result)
if __name__=='__main__':
 a=[trace(i) for i in D]
 Path('timeline.json').write_text(json.dumps(a,indent=1))
 print(len(a),sum(r['cases']for r in a),sum(bool(r['witnesses']['textKey→nextText'])for r in a),max(r['depth']for r in a))
