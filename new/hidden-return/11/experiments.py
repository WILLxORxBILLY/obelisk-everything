"""Exact replay of selected phases and of global observables for the atlas."""
import sys
from boxes import F,load,save,Path,move
sys.path.insert(0,str(Path('../04').resolve()))
from paths import path,matrices

paths={};demo={};menus={}
def project(mode,variant,title,w,T,caption):
    key=mode+'/'+variant
    menus.setdefault(mode,{})[variant]=title
    if key not in demo:demo[key]={}
    demo[key]['word']=w
    n=len(w[0])
    paths[key]=path(['sign +','sign −'],[F(1,2)]*2,[matrices(2,lambda i:i)]*T,
        [[int(w[0][j%n]==s) for s in '+-'] for j in range(T+1)],['W']*T,
        caption+' Conditional on the displayed word and start phase zero, this projection keeps just the equiprobable global signs. W advances the omitted phase. The diagnostic bit tests positive A.')
d=load('clock')
def take(m,i,which='pure'):return d['rows'][str(m)][which]['plans'][0][1][i][1:]
for m in [3,4,6,8]:
    for i in range(m):
        k=f'm{m}r{i}';h=2*i+1
        demo['relay/'+k]=dict(m=m,h=h)
        project('relay',k,f'{m} rows · interval {h}',take(m,i),2*m-1,'Selected interval of the minimal odd clock.')
    for mode in ('pure','low'):
        k=mode+str(m)
        demo['columns/'+k]=dict(m=m,kind=mode)
        project('columns',k,f'{m} rows · '+('upper AB' if mode=='pure' else 'lower AB'),
                take(m,0,mode),2*m-1,'Diagnostic follows the first row of the column test.')
    k=f'f{m}'
    demo['floor/'+k]=dict(m=m)
    project('floor',k,f'{m} rows · period {4*m-2}',take(m,1),4*m-2,'One row of the ten percent odd component.')
for j,r in enumerate(d['cases']):
    k='c'+str(j);ok=r['status']=='yes'
    w=r['plans'][0][1][0][1:] if ok else take(3,0)
    demo['sector/'+k]=dict(j=j)
    project('sector',k,f"r = {r['input'][2][1:]} · k = {r['input'][0]}",w,len(w[0]),
            'First component of the returned law.' if ok else 'Reference only. The rejected target has no phase law. The signs follow the feasible r = 1/5, k = −1/15 example.')
cov=load('coverage')
for mask,a in cov['masks'].items():
    k='v'+mask
    w=load('boxes')[a['template']]['plans'][0]
    q,*u=max(w,key=lambda v:F(v[0]))
    demo['boxes/'+k]=dict(mask=mask,q=q)
    project('boxes',k,mask+' · '+a['radius'],move(u,a['symmetry']),12,'Representative component from one certified box vertex.')
for j,(q,*word) in enumerate(load('face')['rows']):
    k='s'+str(j)
    demo['edge11/'+k]=dict(j=j,q=q)
    project('edge11',k,['Alternating C · four dates','Constant A · three dates'][j],word,12,
            'One of two components in a saturated law. Its individual lag means combine with those of the complementary component.')
save('demo',demo);save('paths',paths);save('menu',menus)
print('New atlas paths',len(paths),'ticks',sum(len(d['Y']) for d in paths.values()))
