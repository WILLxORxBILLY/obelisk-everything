from example import R,left,right,E
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.colors import ListedColormap
import numpy as np
a=np.array(R)
navy='#173451';jade='#007767';coral='#c45531';gray='#e2e9ee'
plt.rcParams.update({'font.family':'DejaVu Sans','text.color':navy,'axes.labelcolor':navy,
                     'xtick.color':navy,'ytick.color':navy})
fig=plt.figure(figsize=(10,5.3))
fig.text(.06,.91,'One measurement must explain both outcomes',weight='bold',fontsize=18)
fig.text(.06,.846,'At the last split, each of 128 phase equations fixes both halves of the same surviving set.',fontsize=11)
ax=fig.add_axes([.06,.235,.335,.51])
ax.imshow((a[:,2]>0).reshape(32,32).astype(int)+(a[:,1]>0).reshape(32,32),cmap=ListedColormap([gray,jade,navy]),interpolation='nearest')
ax.set_title('1,024 normalized reports',weight='bold',fontsize=11)
ax.set_xlabel('Last five bits');ax.set_ylabel('Preceding five bits')
ax.set_xticks([0,8,16,24,31]);ax.set_yticks([0,8,16,24,31])
ax2=fig.add_axes([.49,.295,.46,.37])
for i,L in enumerate([left,right]):
    for j,k in enumerate(L):
        ax2.bar(j,1,bottom=1-i,width=1,color=[jade,coral][i] if k==4 else gray,linewidth=0)
ax2.set_xlim(-.5,127.5);ax2.set_ylim(0,2)
ax2.set_yticks([1.5,.5],['682','683'])
ax2.set_xticks([0,32,64,96,127])
ax2.set_xlabel('Candidate index in increasing mask order')
ax2.axhline(1,color='white',lw=4)
ax2.set_title('Equations still possible by report',weight='bold',fontsize=11,pad=16)
for sp in ax2.spines.values():sp.set_visible(False)
fig.text(.06,.095,'Light cells start empty. Green cells are eliminated.',fontsize=9)
fig.text(.06,.052,'384 dark cells retain relations after both tests.',fontsize=9)
fig.text(.49,.095,'16 remain for 682. 64 remain for 683.',fontsize=10)
fig.text(.49,.052,'No column is colored in both rows.',weight='bold',fontsize=10)
fig.savefig('split.png',dpi=165)
