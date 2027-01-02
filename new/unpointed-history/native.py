"""Learn candidate responses with force. No hidden actor supplied to candidate enumeration."""
from acquire import *
def main():
 r=json.loads((data/'rows.json').read_text());g=[r[e]for e in E]
 B=lambda x,y:(r[x]&y).bit_count()%2
 O=json.loads((data/'search.json').read_text())['orbits']
 h=head(g)+['case bank = '+vec(f'a{i}'for i in range(256)),
             'read blank = '+vec([0]*256)]
 qs=[];tags=[];frozen=[]
 for v in range(1,8):
  W=[i for i in X if all((i>>j&1)==(i>>(j^v)&1)for j in range(8))]
  assert len(W)==15
  frozen+=W
  h+=[f'case fixed{v} = '+vec(f'a{i}'for i in W),f'read zero{v} = '+vec([0]*len(W))]
  for a in W:
   qs.append(f'force(zero{v},0,compare(a{a},fixed{v}),0)')
   tags.append((v,a))
 checks('Fixed',h,[(True,q)for q in qs]+[(False,f'force(zero1,0,compare(a1,fixed1),0)')])
 frozen=sorted(set(frozen));assert len(frozen)==71
 # For a free translation orbit x let the cases be all response shifts, including zero.
 # The positive checks below reject only erased contacts with already stationary cases.
 trials=[o[0]for o in O if len(o)==8]
 h=head(g)+['case bank = '+vec(f'a{i}' for i in range(256)),
            'read ones = '+vec([1]*256)]
 for j,w in enumerate(frozen):h+=[f'read f{j} = compare(a{w},bank)']
 ts=[];summary=[]
 for x in trials:
  # Select admissible shifts with direct hot checks. Native difference bit reads
  # B(shift,w) for original positive tests. A nonzero discrepancy is a lost contact.
  H=[i for i,w in enumerate(frozen)if B(x,w)]
  assert H
  h+=[f'read hit{x} = compare(a{x},bank)']
  expr=reduce(lambda t,j:f'change({t},other(ones,f{j}))',H,f'hit{x}')
  h.append(f'read pass{x} = '+expr)
  summary.append(dict(x=x,hot=[frozen[j]for j in H]))
 h+=[f'read mask{e} = '+vec(int(bool(e&a))for a in range(256))for e in E]
 qs=[f'force(pass{x},1,mask{e},{b})'for x in trials for e in E for b in (0,1)]
 results=run('AskGate',h+['prove '+s for s in qs],2)
 for k,row in enumerate(summary):
  x=row['x']
  bits=[[b for b in (0,1) if results[16*k+2*i+b]['satisfied']]for i in range(8)]
  if all(len(pair)==1 for pair in bits):
   survivor=[sum(e*pair[0]for e,pair in zip(E,bits))]
  else:
   assert all(not pair for pair in bits)
   survivor=[]
  assert survivor==[a for a in X if B(x,a)and all(not B(a,b)for b in row['hot'])]
  row['live']=survivor
 c,={a for row in summary for a in row['live']}
 assert all(row['live']==([c]if B(row['x'],c)else [])for row in summary)
 save('input',dict(rows=r,c=c))
 print('actor from native candidate fibres',c)
 checks('Fibre',h,[(r['satisfied'],q)for r,q in zip(results,qs)])
 # Check predicted shifts on their entire bank. A positive-only assertion on every row
 # is sufficient. The additional equality tests ensure no silent discrepancy is hidden.
 h=head(g)+['case bank = '+vec(f'a{i}'for i in range(256)),
            'case moved = '+vec(f'turn(a{c},a{i})'for i in range(256)),
            'read blank = '+vec([0]*256)]
 ts=[]
 for x in X:
  s=f'compare(a{x},bank)';t=f'compare(turn(a{c},a{x}),moved)'
  ts.extend([(True,f'force({s},1,{t},1)'),(True,f'force(blank,0,other({s},{t}),0)')])
 checks('Positive',h,ts)
 # The two surviving laws are separate cases. Identify action on an odd probe via comparison.
 h=head(g)+[f'case responses = [a1,turn(a{c},a1)]','read common = [0,0]',
             'read changed = compare(a1,responses)']
 checks('LastBit',h,[(False,'force(common,0,changed,1)'),(False,'force(common,0,changed,0)'),(False,'covers([common],changed)')])
 save('native',dict(frozen=frozen,summary=summary))
 print('fixed',len(frozen),'free',len(trials),'moving candidates',sum(len(r['live'])for r in summary))
if __name__=='__main__':main()
