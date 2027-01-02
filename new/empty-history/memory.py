"""The ready-state visit bound, two irreversible controls and a passive endpoint."""
from history import *

def visits(R):
 best=[int(i in R) for i in range(len(T))]
 out=[]
 for h in range(65):
  out.append(max(best[i] for i in R))
  best=[int(i in R)+max(best[j] for _,_,j,_ in row['edges']) for i,row in enumerate(T)]
 return out

def main():
 tree=tally['tree']
 bound={'cube':visits({0}),'tree':visits({tree}),'all':visits(set(range(len(T))))}
 for key,period in [('cube',2),('tree',1),('all',1)]:
  for h,m in enumerate(bound[key]):
   assert m==h//period+1
   if m>1:
    # One less state wraps on a repeated directed hit.
    r=tree if key=='tree' else 0
    a,t=next((a,t)for a,t,_,_ in T[r]['edges'] if not r or T[r]['rows'][a].bit_count()==1)
    path=replay(r,[(a,t)]*((m-1)*period))[0]
    arrivals=sum(g==path[0] or key=='all' for g in path[1:])
    assert arrivals==m-1 and arrivals%m and not arrivals%(m-1)
 save('capacity',bound)
 w=json.loads((data/'paths.json').read_text())['paths']['Tree']['word']
 h,frames=replay(tree,w)
 terms=[expr(x)for x in frames[-1]]
 lines=['model Passive { port [p0,p1,p2,p3,p4,p5,p6,p7]','compare = '+vec(h[0])+' }',
   'read zero = '+vec([0]*8),'case bank = '+vec(terms)]
 tests=[]
 for j in X:
  lines+=['read r'+str(j)+' = '+vec(h[-1][j]>>k&1 for k in X)]
  tests.append((True,f'force(zero,0,other(r{j},compare({terms[j]},bank)),0)'))
 assert 'turn(' not in ''.join(lines+list(map(str,tests)))
 checks('Passive',lines,tests)
 checks('Sticky',['model Sticky { case 4 }','read prior = [0,0,1,1]','read hit = [0,1,0,1]',
  'read seen = [0,1,1,1]','read gate = other(other(prior,hit),change(prior,hit))','read zero = [0,0,0,0]'],
  [(True,'derive([prior,hit],seen)'),(True,'force(zero,0,other(gate,seen),0)'),
   (False,'covers([seen,hit],prior)'),(False,'covers([hit],seen)'),(False,'covers([prior],seen)')])
 print('ready visits at 64 hits', {k:v[-1] for k,v in bound.items()})
 print('no-turn profiles',frames[-1])
if __name__=='__main__':main()
