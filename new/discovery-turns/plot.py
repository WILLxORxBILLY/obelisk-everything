import os,json
from collections import Counter
from pathlib import Path
import matplotlib as mpl
mpl.use('Agg')
from matplotlib import pyplot as plt
from matplotlib.ticker import FixedLocator
from matplotlib.lines import Line2D
mpl.rcParams.update({'font.family':'DejaVu Sans','svg.hashsalt':'reset55','font.size':10})
D=Path(os.environ['OUT'])
src=Path(os.getenv('DATA','data'))
hist=json.loads((src/'hist.json').read_bytes())
pairs=Counter(tuple(v[:2]) for v in json.loads((src/'profiles.json').read_bytes()).values())
f=plt.figure(figsize=(13,7.3))
ink='#102C44';gray='#49637B';green='#00796B';blue='#275CAF';red='#B84421';grid='#D8E4E9'
def text(x,y,t,size=11,c=ink,w='normal'):f.text(x,y,t,fontsize=size,color=c,weight=w)
text(.05,.916,'The fixed panel needs 55 turns',23,ink,'bold')
text(.05,.86,'4,320 signed states    /    38 exact readings    /    Each read starts at a local reader',12,gray)
text(.05,.75,'All 5,806,080 panels',14,ink,'bold')
text(.596,.75,'Two costs, one common center',14,ink,'bold')
text(.05,.695,'Panel count on a logarithmic scale',10,gray)
text(.596,.695,'Each dot represents one or more of the 135 centers.',10,gray)
a=f.add_axes([.093,.265,.448,.36]); b=f.add_axes([.64,.265,.31,.36])
for ax in [a,b]:
    ax.spines[:].set_visible(False)
    ax.tick_params(length=0,colors=gray,pad=6)
    ax.grid(axis='y',color=grid,linewidth=.7);ax.set_axisbelow(True)
for k,c in [('4',blue),('3',green)]:
    x=sorted(map(int,hist[k]))
    a.plot(x,[hist[k][str(i)] for i in x],marker='o',ms=3,lw=1.8,color=c,label='All locations' if k=='4' else 'At most 3 turns per read')
a.set_yscale('log');a.tick_params(which='minor',length=0);a.set_ylim(1,1400000);a.set_yticks([1,10,100,1000,10000,100000,1000000],['1','10','100','1k','10k','100k','1M'])
a.set_xlim(53,110);a.set_xticks([55,65,74,85,95,105])
a.axvline(74,color=gray,lw=1,ls='--');a.text(74.8,5,'Previous panel',fontsize=9,c=gray)
a.scatter([55],[6],s=52,c=red,zorder=8)
a.annotate('6 minima',xy=(55,6),xytext=(54,65000),arrowprops={'arrowstyle':'->','color':red},color=red,fontsize=10)
a.set_xlabel('Total turns per panel',labelpad=9,c=ink)
a.legend(loc='upper left',fontsize=9,frameon=False,bbox_to_anchor=(-.025,1.16),ncol=2,handlelength=1.6)
b.plot([45,50.5],[10,4.5],color=red,ls='--',lw=1.15)
for (x,y),v in pairs.items():
    b.scatter([x],[y],s=26*v,color=green if x+y>55 else red,zorder=4)
b.set_xlim(45.3,58.8);b.set_ylim(4.3,12.7);b.set_xticks(range(46,59,2));b.set_yticks(range(5,13))
b.set_xlabel('Turns for 15 lift pairs',labelpad=9,c=ink);b.set_ylabel('Turns for 8 exterior readings',labelpad=7,c=ink)
b.scatter([46],[5],marker='x',s=70,color=gray)
b.text(46.5,4.8,'51 is infeasible',fontsize=9,color=gray)
b.annotate('47 + 8',xy=(47,8),xytext=(48.2,7.45),arrowprops={'arrowstyle':'->','color':red},color=red,fontsize=10)
text(.05,.096,'19 fewer turns than the previous 74-turn panel',12,green,'bold')
text(.596,.096,'Only centers 6 and 33 attain 55',12,red,'bold')
text(.05,.042,'Both access limits give the same six minimizers. Dot area on the right scales with the number of centers.',10,gray)
for ext in ['svg','png']:f.savefig(D/f'plate.{ext}',dpi=135,metadata={'Date':None} if ext=='svg' else None)
