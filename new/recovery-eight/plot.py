import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
from pathlib import Path
from matplotlib.colors import ListedColormap
import numpy as np
data={}
for line in Path('counts.txt').read_text().splitlines():
    if not line.startswith(("depth","calls")): continue
    k,i,n,*_=line.split()
    if k=='depth':
        d=int(i)
        data[d]=[]
    if k=='calls':
        data[d].append(int(n))
fig,(ax,bx)=plt.subplots(1,2,figsize=(10,4),gridspec_kw={'width_ratios':[1,1.65]},layout='constrained')
arr=np.array([[max(x,(x+y+1)//2) for x in range(5)]for y in range(5)])
ax.imshow(arr,origin='lower',cmap=ListedColormap(['#eef5f4','#b9e4de','#64c6b6','#137874','#0d3a46']))
for i,j in np.ndindex(arr.shape):
    ax.text(j,i,['0','¼','½','¾','1'][arr[i,j]],color='white' if arr[i,j]>=3 else '#132834',ha='center',va='center',fontsize=14)
for axis in [ax.xaxis,ax.yaxis]:
    axis.set_ticks(range(5),['0','¼','½','¾','1'])
ax.set(xlabel='Capacity after phase 0',ylabel='Capacity after phase 1',title='Upper bound for one report')
for d,c in zip([7,8],['#cb6135','#087773']):
    y=data[d]
    bx.plot(range(len(y)),y,'o-',label=f'{d} remaining calls',color=c,lw=2)
    for i,v in enumerate(y):
        if i==0 or (d==7 and i==1): continue
        bx.annotate(f'{v:,}',(i,v),xytext=(0,9 if d==8 else -15),textcoords='offset points',ha='center',color=c,fontsize=8)
bx.set(yscale='log',ylim=(1,7e5),xlabel='Calls already spent after the cut',ylabel='Nonterminal expansions (log scale)',title='Both searches reject the root')
bx.grid(axis='y',alpha=.2)
bx.legend(loc='upper left',frameon=False)
for a in [ax,bx]:
    for z in a.spines.values():z.set_visible(False)
fig.savefig('recovery.png',dpi=180)
