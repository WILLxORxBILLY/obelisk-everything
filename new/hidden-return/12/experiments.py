"""Exact replay of selected phases and of global observables for the atlas."""
import sys
from sector import F,read as load,save,Path,move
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
rows=load('density')
for j,r in enumerate(rows[:6]):
    p=r['window']
    for i in (0,p//2,2*p-1):
        k=f'p{p}a{i}'
        w=r['plans'][i][1:]
        demo['tiles/'+k]=dict(j=j,i=i)
        project('tiles',k,f"1/{p} · spin {'+' if i<p else '−'} · threshold {i%p}",w,len(w[0]),
                'This path follows one threshold and one starting spin in the reciprocal construction.')
    k=f's{p}'
    demo['window/'+k]=dict(j=j)
    project('window',k,'Rate 1/'+str(p),r['plans'][p//2][1:],r['minimum'],
            'A cyclic test on one feasible word. The displayed windows are calculated from the full table.')
for j,r in enumerate(rows[6:],6):
    k=f'h{j}'
    demo['window/'+k]=dict(j=j)
    v=rows[r['window']-5]
    project('window',k,'Rate '+r['rate']+' · between corners',v['plans'][0][1:],v['minimum'],
            'Reference path at '+v['rate']+'. The selected nonreciprocal target has no realization.')
db=load('poly')['plans']
for j,x in enumerate(load('examples')['cases']):
    k='v'+str(x['id']);plan=db[x['id']]
    for i,entry in enumerate(plan):
        v=k+'a'+str(i)
        demo['cap/'+v]=dict(j=j,i=i,wgt=entry[0])
        project('cap',v,f"Plan {x['id']} · row {i+1} of {len(plan)}",entry[1:],len(entry[1]),
                'Conditional on one word in an exact vertex plan. All its partners share the same period.')
for j in (0,19,22):
    k='r'+str(j);w=db[j][0][1:]
    demo['common/'+k]=dict(j=j)
    project('common',k,f"Follow the {len(w[0])}-date word",w,24,'Three separate targets compare the possible universal periods.')
for j in [0,1]:
    k='b'+str(j)
    demo['outside/'+k]=dict(j=j)
    project('outside',k,['Outside · lag five','Inside · lag four or less'][j],db[22][0][1:],8,
            'Reference strip for both rejected targets. The signs belong to feasible plan 22.')
for j,r in enumerate(load('drift')):
    p=5+j//7
    if r['scale'] not in [-1,0,1,'2/3']:continue
    k='a'+str(j)
    w=r['plans'][0][1:] if r['status']=='yes' else rows[p-5]['plans'][0][1:]
    demo['bias/'+k]=dict(j=j,p=p)
    project('bias',k,f"1/{p} · scaled AB = {r['scale']}",w,len(w[0]),
            'Selected component at the requested skew.' if r['status']=='yes' else 'Zero-skew reference only. The requested AB is impossible.')
for j,r in enumerate(load('boundary')):
    k='e'+str(j)
    _,*w=r['plans'][len(r['plans'])//2]
    demo['extent/'+k]=dict(j=j)
    project('extent',k,f"1/{r['p']} · fraction {r['r']} of span",w,len(w[0]),
            'One row of the exact mixture at the chosen repeat rate. Orange markers identify defects before the common sign.')
save('demo',demo);save('paths',paths);save('menu',menus)
print('New atlas paths',len(paths),'ticks',sum(len(d['Y']) for d in paths.values()))
