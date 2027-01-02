"""Native comparison and future quotient, followed by a pointed history collision."""
from source import checks,vec,data,run
from pathlib import Path
import json,subprocess,os
def main():
 h=['model Residual { port [P,Q] compare = [2,1] }','line pair = line(P,Q)',
    'zero = other(P,P)','pq = other(P,Q)','case inputs = [zero,P,Q,pq]',
    'read first = compare(P,inputs)','read second = compare(Q,inputs)',
    'read meet = change(first,second)','stable = compile(inputs,meet,[turn(P),turn(Q)])']
 q=[(False,'reuse(inputs,meet,[turn(P),turn(Q)])'),
    (True,'compile(inputs,meet,[turn(P),turn(Q)],4)'),
    (False,'compile(inputs,meet,[turn(P),turn(Q)],3)'),
    (True,'reuse(inputs,stable,[turn(P),turn(Q)])'),
    (True,'reversible(inputs,stable,meet,[turn(P),turn(Q)])')]
 for k in ['P','Q']:
  h+=['case next'+k+' = '+vec('turn('+k+','+v+')'for v in ('zero','P','Q','pq'))]
  for p in ['P','Q']:
   h+=['read '+k+p+' = compare('+p+',next'+k+')']
   for j in range(4):
    q.append((bool(((j^(1 if k=='P' and j&2 else 2 if k=='Q' and j&1 else 0)) & (2 if p=='P' else 1))),f'force(stable,{j},{k+p},1)'))
 # Class numbers come from compile. Acquire without assuming its enumeration.
 first=checks('Compile',h,q[:5])
 classes=first[1]['evidence']['class_of']
 assert len(set(classes))==4
 for i in range(5,len(q)):
  b,e=q[i];j=(i-5)%4
  q[i]=(b,e.replace(f'stable,{j},',f'stable,{classes[j]},'))
 probe=run('AskMaps',h+['prove '+expr for _,expr in q[5:]],2)
 bits=[int(x['satisfied']) for x in probe]
 assert bits==[int(x) for x,_ in q[5:]]
 steps=[[2*bits[8*a+j]+bits[8*a+4+j] for j in range(4)]for a in range(2)]
 checks('Action',h,q)
 print('Native future classes',classes)
 # All three pasts end in Q. Six adaptive continuation maps suffice on
 # the four grades, by the group closure of the two native permutations.
 words={tuple(range(4)):''};todo=list(words)
 for m in todo:
  for i,t in enumerate(steps):
   y=tuple(t[v] for v in m)
   if y not in words:words[y]=words[m]+'PQ'[i];todo.append(y)
 assert len(words)==6 and steps[0][steps[0][2]]==2
 # Past is indexed backwards from Q, stopping after 0 or 2 hits, or repeating forever.
 cap=[0,2,None]
 acted=[int(z!=0)for z in cap];bounded=[int(z is not None)for z in cap]
 began=[int(b and e)for b,e in zip(bounded,acted)]
 names=['f'+str(i) for i in range(6)]
 lines=['model Pasts { port [P,Q] compare = [2,1] }','line pair = line(P,Q)',
        'case ends = [Q,turn(P,turn(P,Q)),Q]']
 # Each case carries a finite representative of the present. The infinite
 # extension is a mathematical construction in the accompanying proof.
 for n,w in zip(names,words.values()):
  terms=['Q','turn(P,turn(P,Q))','Q']
  for a in w:terms=[f'turn({a},{x})'for x in terms]
  lines+=['case cut'+n+' = '+vec(terms),f'read {n} = change(compare(P,cut{n}),compare(Q,cut{n}))']
 for k,v in [('acted',acted),('bounded',bounded),('began',began)]:lines+=['read '+k+' = '+vec(v)]
 tests=[(False,'covers('+vec(names)+','+t+')')for t in ['acted','bounded','began']]
 tests+=[(False,'covers([acted],began)'),(False,'covers([bounded],began)'),
   (True,'derive([acted,bounded],began)'),(False,'force(acted,1,began,1)'),(False,'force(bounded,1,began,1)')]
 checks('Pasts',lines,tests)
 req=dict(op='finite',input=dict(records=[0]*3,targets=began,probes=[acted,bounded]))
 out=json.loads(subprocess.check_output([os.environ['FINITE']],input=json.dumps(req).encode()+b'\n'))
 assert out['repair']['minimum']==2
 (data/'cases.json').write_text(json.dumps(dict(steps=steps,classes=classes,
    continuations=[dict(word=w,map=m)for m,w in words.items()],
    prior_hits=cap,core_request=req,core_result=out),indent=1)+'\n')
 print('Continuation maps',list(words.values()),'Core minimum within menu',out['repair']['minimum'])
if __name__=='__main__':main()
