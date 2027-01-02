from read import *
from check import kernel,run
from trace import judge,ids
import collections
patterns=dict(revision=r'\b(?:correct(?:ed|ion|ing)?|retract\w*|withdr(?:aw|ew)\w*|mistake|counterexample|overclaim\w*|supersed\w*|falsif\w*|refut\w*)\b',claim=r'\b(?:theorem|proposition|lemma|corollary|proof|proved|conjecture|bound)\b',test=r'\b(?:replay\w*|verified|checked|passed|tested|receipt\w*|fail(?:ed|ure))\b',expression=r'\.obl\b|(?:covers|change|force|derive|reuse)\(',limitation=r'\b(?:open|unproved|assume\w*|unresolved|conditional|remains|limitation\w*|conjecture\w*)\b')
def make(n):
 seq=get(n);groups=[];prev=None
 for i,(k,(u,r,s,l,t,b)) in enumerate(seq,1):
  if (k,u)!=prev:
   prev=(k,u);groups.append(dict(k=k,u=u,start=i,source=s,line=l,keys={},hidden=False,final=False,user=False))
  g=groups[-1];g['end']=i;g['hidden']|=b=='[metadata only]';g['final']|=r=='A';g['user']|=r=='U'
  for name,pat in patterns.items():
   m=re.search(pat,b,re.I)
   if not m:continue
   name=('prompt' if r=='U' else 'response')+name.title()
   g['keys'].setdefault(name,[i,s,l,m.start(),m[0]])
 labels=['user','final','hidden']+[p+k.title()for k in patterns for p in ('prompt','response')]
 d={k:[int(g[k] if k in g else k in g['keys'])for g in groups]for k in labels}
 src=['model Inquiry { case ['+','.join('t'+g['k']+'u'+str(g['u'])for g in groups)+'] }']
 src+=[kernel.col(k,d[k]) for k in labels]+[kernel.col('one',[1]*len(groups))]
 src+=['read visible = other(one,hidden)','read paired = change(user,final)','read completePair = change(visible,paired)','read unlinked = change(responseClaim,other(one,responseExpression))','read revisit = change(responseRevision,responseClaim)','read unqualified = change(responseTest,other(one,responseLimitation))']
 receipt,w=kernel.run('\n'.join(src)+'\n','.')
 for k in ('completePair','unlinked','revisit','unqualified'):
  for g,v in zip(groups,receipt[k]):g[k]=v
 for a,b in [('responseClaim','unlinked'),('responseTest','unqualified'),('responseRevision','revisit'),('final','completePair'),('promptClaim','responseClaim'),('responseExpression','responseTest')]:
  src.append(judge(receipt[a],receipt[b])[0]+f' covers({a},{b})')
 src+=['prove covers([responseClaim,responseExpression],unlinked)','prove covers([responseTest,responseLimitation],unqualified)','prove covers([responseRevision,responseClaim],revisit)']
 f=Path(f'turns/{n}.obl');f.write_text('\n'.join(src)+'\n');a=run(f);assert a
 return dict(n=n,groups=groups,**a)
if __name__=='__main__':
 Path('turns').mkdir(exist_ok=True)
 a=[make(i)for i in range(1,63)]
 Path('turns.json').write_text(json.dumps(a))
 print(len(a),sum(len(z['groups'])for z in a),sum(z['checks']for z in a))
