"""Compare all matching build and CPU cells. Units of nanoseconds per response."""
import json,statistics
import matplotlib as mpl
mpl.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.colors import LinearSegmentedColormap
from pathlib import Path
mpl.rcParams.update({'font.family':'DejaVu Sans','svg.hashsalt':'pairs','svg.fonttype':'path'})
ink='#152C43';gray='#475E71';green='#007A69';pale='#F6F9FB'
fig=plt.figure(figsize=(16,9.8),facecolor=pale)
def txt(x,y,s,size=11,c=ink,b=False,**kw):
    fig.text(x,y,s,fontsize=size,color=c,weight='bold' if b else 'normal',**kw)
def data(p):return json.loads(Path(p+'.json').read_text())
txt(.04,.942,'OBELISK     /     TEN-BIT CONTROLLER                                  03     •     SINGLE-REQUEST EXECUTION',11,green,True)
txt(.04,.869,'Where the 185-product version wins',27,ink,True)
txt(.04,.816,'Time saved per request against 238 products, in ns. Both use EarlyMask. Each cell pairs the same build and processor core.',13,gray)
cmap=LinearSegmentedColormap.from_list('wins',['#b34008','#ffd8b7','#f5f7f9','#a2e1ce','#007260'])
for i,(p,k) in enumerate([('speed','returns'),('repeat','returns'),('speed','mixed'),('repeat','mixed')]):
    d=data(p+'/results')
    x=.062+.231*i
    a=fig.add_axes([x,.371,.204,.342])
    M={(t['build'],t['cpu']):t[k]['median']['early_ref']-t[k]['median']['early_new'] for t in d['trials']}
    assert len(M)==40
    gain=list(M.values())
    cpus=sorted(set(c for _,c in M))
    grid=[[M[j,c] for c in cpus] for j in range(8)]
    txt(x,.744,('Returns' if i<2 else 'Mixed')+'   /   '+('repeat' if i%2 else 'first run'),13,ink,True)
    a.imshow(grid,aspect='auto',cmap=cmap,vmin=-2,vmax=2)
    for j,row in enumerate(grid):
        for z,v in enumerate(row):
            a.text(z,j,f'{v:+.2f}',ha='center',va='center',fontsize=9.8,color='white' if abs(v)>=1.67 else ink)
    a.set_xticks(range(5),[f'C{c}' for c in cpus])
    a.set_yticks(range(8),[f'B{j}' if i==0 else '' for j in range(8)])
    a.tick_params(length=0,pad=6,colors=gray)
    for s in a.spines.values():s.set_visible(False)
    txt(x,.289,f"{sum(v>0 for v in gain)} / 40 wins",15,green,True)
    txt(x,.249,f'Paired median   {statistics.median(gain):+.3f} ns',11,ink)
    txt(x,.207,f"185     {d[k]['early_new']['median']:.3f} ns",11,gray)
    txt(x,.173,f"238     {d[k]['early_ref']['median']:.3f} ns",11,gray)
txt(.04,.109,'Green favors 185. Orange favors 238. Colors saturate at ±2 ns. Rows are build rotations. Columns are pinned cores.',11,ink,True)
txt(.04,.055,'16 interleaved rounds per cell, 15,840 dependent calls per round. AMD EPYC 9V45   /   GCC 14.2. Both runs share one host.',11,gray)
fig.savefig('paired.png',dpi=160)
fig.savefig('paired.svg',metadata={'Date':None})
