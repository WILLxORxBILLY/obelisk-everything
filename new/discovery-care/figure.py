"""Deterministic figures. These render the stored measurements and structural certificates."""
import json,math,struct,functools
from pathlib import Path
import matplotlib as mpl
mpl.use('Agg')
from matplotlib import pyplot as plt
from matplotlib.patches import Rectangle
mpl.rcParams.update({'font.family':'DejaVu Sans','svg.hashsalt':'care','svg.fonttype':'path'})
def get(p):return json.loads(Path(p+'.json').read_text())
ink='#152C43';gray='#475E71';grid='#D0DCE4';green='#007A69';blue='#305DB7';orange='#B34312';pale='#F6F9FB'
def txt(x,y,s,size=11,c=ink,b=False,**opts):
    fig.text(x,y,s,fontsize=size,color=c,weight='bold' if b else 'normal',**opts)
def bar(x,y,w,h,c=grid):
    fig.add_artist(Rectangle((x,y),w,h,lw=0,color=c,transform=fig.transFigure,zorder=-1))
def axis(pos):
    a=fig.add_axes(pos,facecolor=pale)
    a.tick_params(colors=gray,length=0,pad=6,labelsize=10)
    for v in a.spines.values():v.set_visible(False)
    a.grid(axis='both',color=grid,linewidth=.7);a.set_axisbelow(True)
    return a
def page(tag,title,caption):
    global fig
    fig=plt.figure(figsize=(16,9.8),facecolor=pale)
    txt(.045,.944,'OBELISK    /    TEN-BIT CONTROLLER                                      '+tag,11,green,True)
    txt(.045,.878,title,26,ink,True)
    txt(.045,.834,caption,13,gray)
    bar(.045,.8,.91,.0015)
def save(name):
    fig.savefig(name+'.png',dpi=160);fig.savefig(name+'.svg',metadata={'Date':None})
page('01     •     FULL RESPONSE','The cost of a circuit and the cost of feedback','All programs retain the logical response. The two experiments have different memory and request-availability requirements.')
txt(.045,.754,'A    /    Table-free circuits',15,ink,True)
txt(.535,.754,'B    /    Queued requests with jump tables',15,ink,True)
txt(.045,.71,'Binary XORs after each search pass',11,gray)
txt(.535,.71,'Time per stored response, ns   •   lower is faster',11,gray)
a=axis([.085,.399,.35,.275])
for x,path,c,label in [(0,['../discovery-speed/audit/net','beyond/3/net','finals/ext3/net'],green,'185'),(1,['../discovery-compact/shared/net','reference/7/net','finals/comp3/net'],blue,'238')]:
    v=[len(get(p)['nodes'])-get(p)['ands'] for p in path]
    a.plot(range(3),v,'o-',lw=2.5,ms=7,color=c)
    for j,y in enumerate(v):a.text(j,y+18,str(y),ha='center',color=c,weight='bold',fontsize=11)
    a.text(2.155,v[-1]-5,label+' products',color=c,weight='bold',fontsize=10)
a.set_xticks([0,1,2],['Original','Forward','+ Transpose'])
a.set_xlim(-.2,2.96);a.set_ylim(840,1250);a.set_yticks([900,1000,1100,1200])
b=axis([.57,.399,.365,.275]);r=get('blocks')
for k,c,label in [('returns',green,'Returns'),('mixed',orange,'Mixed')]:
    v=[r[k]['batch'+str(i)]['ns'] for i in range(2,6)]
    b.plot(range(2,6),v,'o-',lw=2.5,ms=7,color=c)
    b.text(5.12,v[-1]-.016,label,color=c,weight='bold',fontsize=10)
    for j,y in enumerate(v):b.text(j+2,y+(.055 if k=='mixed' else -.087),f'{y:.3f}',ha='center',color=c,weight='bold',fontsize=10)
b.set_xticks([2,3,4,5],['2   /   10 kB','3   /   58 kB','4   /   337 kB','5   /   1.94 MB']);b.set_xlim(1.75,5.9);b.set_ylim(.415,1.32)
txt(.598,.325,'Requests per block    /    extra table storage',10,gray)
txt(.045,.311,'Paid search at 185 products',13,ink,True)
txt(.045,.269,'1,194  →  998 binary XORs',17,green,True)
txt(.045,.221,'The 238-product comparator also improves. At an additive price',10,gray)
txt(.045,.193,'of one per XOR the two costs tie at 121/53 per product.',10,gray)
txt(.535,.269,'One request at a time',13,ink,True)
m=get('timing/results')
for y,k in [(.222,'returns'),(.182,'mixed')]:
    v=m[k];txt(.535,y,k.capitalize(),11,gray)
    txt(.644,y,'185   %.2f ns'%v['split_new']['median'],11,green,True)
    txt(.792,y,'238   %.2f ns'%v['split_ref']['median'],11,blue,True)
bar(.045,.137,.91,.0015)
txt(.045,.089,'A uses fixed packed matrices, no answer lookups and dependent requests. B uses precomputed transitions and writes all 64 response bits in order.',11,ink)
txt(.045,.048,'AMD EPYC 9V45   /   GCC 14.2   /   A timings are medians of 25 build–CPU cells. B timings are medians of 15 pinned runs. Single host.',10,gray)
save('frontier')
page('02     •     INFORMATION COST','One return determines the worst case at every length','Known start and end, unknown full response history. The highest ambiguity always occurs on a return to key 11 or its mirror, key 510.')
r=get('center');p=get('paths')
Y=struct.unpack('<8192Q',Path('../discovery-marker/machine/raw.bin').read_bytes())
adj={x:sorted({u>>48&1023 for u in Y[x*8:x*8+8]}-{x}) for x in range(1024)}
swap={int(i):j for i,j in r['permutation'].items()}
txt(.045,.746,'A    /    All 231 active states',14,ink,True)
txt(.045,.701,'The two branches are isomorphic. Self-loops omitted.',11,gray)
a=fig.add_axes([.02,.14,.472,.52]);a.axis('off')
@functools.cache
def mass(i,p):return max(1,sum(mass(j,i) for j in adj[i] if j!=p))
pos={5:(0,0)}
def layout(i,p,d,lo,hi):
    pos[i]=(d,(lo+hi)/2);pos[swap[i]]=(-d,(lo+hi)/2)
    x=lo
    for j in sorted((v for v in adj[i] if v!=p),key=lambda v:mass(v,i)):
        z=x+(hi-lo)*mass(j,i)/mass(i,p)
        layout(j,i,d+1,x,z);x=z
layout(11,5,1,-1,1);assert len(pos)==231
for i,(x,y) in pos.items():
    c=green if x>0 else blue
    if x:
        j,=[j for j in adj[i] if abs(pos[j][0])<abs(x)]
        a.plot([x,pos[j][0]],[y,pos[j][1]],color=c,lw=1.25 if abs(x)<=2 else .8,alpha=.65)
    a.scatter(x,y,s=54 if abs(x)<2 else 10,color=orange if x==0 else c,zorder=3)
for i,dy in [(5,-.116),(11,.073),(510,.073)]:
    x,y=pos[i];a.text(x,y+dy,str(i),ha='center',fontsize=11,weight='bold',color=orange if i==5 else green if i==11 else blue)
txt(.054,.104,'Reflection at key 5 maps every path from 11 to 510',11,ink,True)
txt(.054,.068,'to a distinct return to 11 of the same length.',11,gray)
txt(.534,.746,'B    /    A finite certificate for all lengths',14,ink,True)
txt(.534,.701,'Other rows exceeding row 11 in any column, excluding 510',11,gray)
a=axis([.575,.491,.346,.178])
a.step(range(len(r['remaining'])),r['remaining'],where='post',lw=2,color=blue)
a.set_xticks([0,16,32,48,64,74]);a.set_yticks([0,100,200]);a.set_xlim(0,76);a.scatter(74,0,c=orange,s=45,zorder=4)
txt(.58,.413,'At 74 steps, dominance persists under every continuation.',10,gray)
txt(.534,.341,'C    /    Exact recovery cost',14,ink,True)
for i,d in enumerate([2,16,128,1024]):
    x=.535+.107*i;txt(x,.282,f'{d:,} steps',10,gray);txt(x,.233,f"{r['bits'][str(d)]:,} bits",14,green,True)
bar(.535,.19,.417,.001)
txt(.535,.127,'1.882713 bits per step',18,ink,True)
txt(.535,.076,'Asymptotic worst-case rate. Minimum linear recurrence order 79.',10,gray)
save('capacity')
