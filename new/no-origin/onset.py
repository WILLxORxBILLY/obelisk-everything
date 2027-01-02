"""A finite model collision for forgetting act status, direction and boundary."""
from past import *
def call():
 # Each tuple is a pointed scenario at the cube. The point is the cut just
 # before the candidate act. Histories constructed by starting or extending.
 # complete traces are in the proof, these are their local projections.
 T=load()[8];D=graph(T);C=cube(T);B,=D[C];G=T[C][0]
 fan=json.loads((data/'fan.json').read_text())
 worlds=[]
 def add(tag,steps,left,out):
  worlds.append(dict(tag=tag,through=steps,present=G,
   acted=int(bool(steps)),depart=int(out),prior=int(left),first=int(out and not left),
   forbidden=int(left and out)))
 add('frozen',[],False,False)
 add('last',[B,C],True,False)
 add('starts',[C,B],False,True)
 add('crosses',[B,C,B],True,True)
 add('infinite',[B,C,B],True,True)
 save('worlds',worlds)
 h=['model Occurrence { case 5 }']
 for k in range(8):h.append(f'read row{k} = '+vec(w['present'][k]for w in worlds))
 for k in ['acted','depart','prior','first','forbidden']:h+=['read '+k+' = '+vec(w[k] for w in worlds)]
 static=vec('row'+str(i)for i in range(8))
 q=[(False,f'covers({static},acted)'),(False,f'covers({static},first)'),(False,'covers([depart],first)'),
    (False,'force(depart,1,first,1)'),(False,'force(depart,1,first,0)'),
    (True,'derive([depart,forbidden],first)'),(False,'covers([forbidden],first)'),
    (True,'derive([depart,prior],first)')]
 checks('Occurrence',h,q)
 # Test two-step histories with independent renaming, including every seam.
 # At C choose an incoming edge by undoing a hot turn and any outgoing one.
 table=[(i,j)for i in range(24)for j in range(24)]
 h=['model Forget { case 576 }',
    'read seam = '+vec(int(i==j) for i,j in table),
    'read visible = '+vec(int(fan[i]['rows']==fan[j]['rows']) for i,j in table),
    'read anonymous = '+vec(1 for _ in table)]
 checks('Forget',h,[(True,'derive([visible],seam)'),(False,'covers([anonymous],seam)'),
   (False,'force(anonymous,1,seam,0)'),(False,'force(anonymous,1,seam,1)')])
 # Distinct contacts between the same anonymous endpoints.
 a,j=fan[0]['edge'];z,k=fan[1]['edge'];assert a==z and j!=k
 terms=[f'p{i}' for i in range(8)]
 h=['model Through { port '+vec(terms)+' compare = '+vec(G)+' }',
    'read zero = '+vec([0]*8),'read nil = [0]']
 tests=[]
 for t,(slot,rows) in enumerate([(j,fan[0]['rows']),(None,G),(k,fan[1]['rows'])]):
  if t==0:terms[j]=f'turn(p{a},p{j})'
  if t==1:terms[j]=f'turn(p{a},{terms[j]})'
  if t==2:terms[k]=f'turn(p{a},p{k})'
  h.append(f'case bank{t} = '+vec(terms))
  for i,x in enumerate(terms):
   h.append(f'read y{t}_{i} = '+vec(rows[i]>>l&1 for l in range(8)))
   tests.append((True,f'force(zero,0,other(compare({x},bank{t}),y{t}_{i}),0)'))
  if t<2:
   h.append(f'case next{t} = [{terms[k if t else j]}]')
   tests.append((True,f'force(nil,0,compare(p{a},next{t}),1)'))
 checks('Through',h,tests)
 print('seams: 24 exact inverse, 552 different, 576 anonymous returns')
if __name__=='__main__':call()
