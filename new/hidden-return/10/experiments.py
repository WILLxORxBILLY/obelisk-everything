"""Exact replay of selected phases and of global observables for the atlas."""
import sys
from verify import *
from radial import special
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
for p in range(8,17):
    q,g,w=read('orders')[str(p)]
    weight,*row=max(w,key=lambda r:len(set(zip(*r[1:]))))
    variant='p'+str(p)
    demo['sixteen/'+variant]=dict(weight=weight,z=q,count=len(w))
    project('sixteen',variant,'Try order '+str(p),row,p,'One component of the maximizing plan for this length.')
for i in (1,2,4,8):
    d=read('turn')[i-1]
    k='h'+str(i)
    demo['radius/'+k]=d
    project('radius',k,'Radius '+str(i),d['word'],i+2,'One relaxed word. Its tail fails beyond the requested window.')
for j,k in enumerate(('Q','R')):
    w=read('order')['plans'][j][0][1:]
    project('clocks',k,'Track '+k+' · '+str(len(w[0]))+' dates',w,12,'One selected component of the strictly noisy law.')
for i in ('3468','3579','6789','3568','34568','34567','36789','456789','3456789'):
    for z in (False,True):
        k=('zero' if z else 'free')+i
        r=read('summary')['menus'][str(int(z))+'-'+str(len(i))][i]
        row=read('order')['plans'][0][0][1:]
        demo['budget/'+k]=dict(mask=i,zero=z,code=r[0] if r else None)
        project('budget',k,i+(' · k = 0' if z else ' · arbitrary k'),row,4,
                'Probe inventory over a fixed example, component Q with k = 0. The classification concerns all target vectors in the chosen section.')
seen=set()
for s in [special]+sorted(read('rays')):
    d=read('limits')['rays'][s]
    if d['hi'] in seen:continue
    seen.add(d['hi'])
    z,b,r,w,g,m=read('rays')[s]
    weight,*row=max(w,key=lambda a:len(set(zip(*a[1:]))))
    k='s'+str(len(seen));d.update(direction=s,weight=weight,cube=z)
    demo['radii/'+k]=d
    project('radii',k,s+' · '+(r if r==d['hi'] else 'open'),row,len(row[0]),'This component realizes part of the lower bound mixture.')
for drop in ['all','3','4','6','8','9']:
    k='all' if drop=='all' else 'd'+drop
    if drop=='all':
        label='All five comparisons';order=18
        candidates=read('five')['w']
    else:
        label='Omit '+labels[int(drop)].replace('1','′')
        ctl=read('deletions')[drop]
        order=ctl['order']
        candidates=[[F(p)*F(q),*w] for p,rows in ctl['plans'] for q,*w in rows]
    q,*w=max(candidates,key=lambda r:len(set(zip(*r[1:]))))
    demo['fifth/'+k]=dict(weight=q,order=order,drop=drop)
    project('fifth',k,label,w,order,'The selected component belongs to the exact plan for this menu.')
save('demo',demo);save('paths',paths);save('menu',menus)
print('New atlas paths',len(paths),'ticks',sum(len(d['Y']) for d in paths.values()))
