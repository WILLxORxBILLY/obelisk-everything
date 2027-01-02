from pathlib import Path
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
import numpy as np
from matplotlib.colors import ListedColormap
from relations import kernel

rows=np.loadtxt('relations.txt',dtype=int)
assert rows.shape==(512,1027)
ids=rows[:,3:]
assert np.array_equal(rows[:,0],np.arange(512))
assert ids[132,672]==ids[132,13]!=0 and ids[132,640]==0
K=kernel(132)
def wal(t):
    return [sum(v*(-1)**((h&t).bit_count()) for h,v in y.items()) for y in K]
assert wal(672)==wal(13) and any(wal(672)) and not any(wal(640))
print('nonempty kernels before / after',*(sum(rows[:,j]>0) for j in [1,2]))
print('changed reports',sum(rows[:,1]!=rows[:,2]))
print('r=132 raw evaluations at 672 and 13',*map(int,wal(672)))
blue='#173451'
green='#007767'
orange='#c85532'
plt.rcParams.update({'font.family':'DejaVu Sans','text.color':blue,
                     'axes.labelcolor':blue,'xtick.color':blue,'ytick.color':blue})
fig=plt.figure(figsize=(10,5.4),facecolor='white')
fig.text(.05,.92,'How an earlier report closes a ten-call escape',size=18,weight='bold')
fig.text(.05,.857,'Report 0010000100    /    surviving phases 640 and 672    /    20 rational relations before pruning',size=11)
ax=fig.add_axes([.055,.34,.49,.40])
grid=np.where(ids[132]==0,0,np.where(ids[132]==ids[132,672],2,1)).reshape(8,128)
ax.imshow(grid,aspect='auto',interpolation='nearest',cmap=ListedColormap(['#d6eee7','#a0b0bf',orange]))
ax.set_yticks(range(8),[f'{i:03b}' for i in range(8)])
ax.set_xticks([0,13,32,64,96,127])
ax.set_xlabel('Seven-bit suffix as an integer')
ax.set_title('Walsh classes by three-bit prefix',loc='left',weight='bold',fontsize=11)
for p in [13,640,672]:
    ax.scatter(p%128,p//128,s=93,facecolor='none',edgecolor=blue,lw=1.6,clip_on=False)
for s in ax.spines.values():s.set_visible(False)
ax2=fig.add_axes([.625,.34,.33,.40])
ax2.bar([0,1],[.5,1],color=['#a0b0bf',green],width=.54)
ax2.axhline(.5,color=orange,ls='--')
ax2.set_ylim(0,1.15)
ax2.set_xticks([0,1],['Forget split','Keep split'])
ax2.set_yticks([0,.5,1],['0','½','1'])
ax2.set_title('Certified fraction of phases',loc='left',weight='bold',fontsize=11)
for s in ax2.spines.values():s.set_visible(False)
fig.text(.05,.19,'Pale green means zero on all rows. Orange marks the class of 672 up to sign. Grey shows all other classes.',size=10)
fig.text(.05,.12,'Phase 640 is already certified. Losing prefix 000 kills phase 13, which certifies 672 by equal row values.',size=10)
fig.text(.05,.055,'The dashed line is the maximum paired overlap with the target cat.',size=10,color=orange)
fig.savefig('transfer.png',dpi=170)
