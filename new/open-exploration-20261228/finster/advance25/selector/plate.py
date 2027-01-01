"""Regenerate the mathematical plate from verified integer data."""
import csv,json
from pathlib import Path
import matplotlib
matplotlib.use('Agg')
from matplotlib import pyplot as plt
from math import log2

D=list(csv.DictReader(open('support.csv')))
W=json.load(open('seeds.json'))
green='#00766D';blue='#224E88';amber='#AC481C';ink='#102F48'
plt.rcParams.update({'font.family':'DejaVu Sans','axes.spines.top':False,'axes.spines.right':False,
 'font.size':10,'text.color':ink,'axes.edgecolor':'#C3CFD7','axes.labelcolor':ink,'xtick.color':ink,'ytick.color':ink})
fig=plt.figure(figsize=(12,5.7),facecolor='#FAFBFC')
fig.text(.055,.92,'Selecting an exact F18 count',fontsize=22,fontweight='bold')
fig.text(.055,.857,'Possible request counts and equally likely seed states measure different resources.',fontsize=12)
ax=fig.add_axes([.069,.255,.475,.435])
ax.set_title('A   How far can support fall below m?',loc='left',fontsize=13,weight='bold',pad=19)
x=[int(d['m']) for d in D]
y=[m-int(d['lower_all_lengths']) for m,d in zip(x,D)]
# record the frequency of each loss up through powers of two
q=range(5,13)
for t,c in zip((2,4,6,8,10),(blue,green,amber,'#9E5798','#826120')):
    r=[sum(v>=t for v in y[:2**i])/2**i*100 for i in q]
    x1,y1=zip(*[(i,j) for i,j in zip(q,r) if j>0])
    ax.plot(x1,y1,'o-',ms=4,lw=1.7,color=c)
    ax.annotate(f'≥ {t}',(x1[-1],y1[-1]),xytext=(8,0),textcoords='offset points',va='center',color=c,weight='bold')
ax.set_yscale('log')
ax.set_xlim(4.75,13)
ax.set_ylim(.015,170)
ax.set_xticks(list(q),[str(2**i) for i in q])
ax.set_yticks([.03,.1,1,10,100],['0.03%','0.1%','1%','10%','100%'])
ax.set_xlabel('Largest dimension m included',labelpad=9)
ax.grid(axis='y',alpha=.25)
ax=fig.add_axes([.636,.255,.321,.435])
ax.set_title('B   A single uniform seed',loc='left',fontsize=13,weight='bold',pad=19)
m=list(map(int,W))
n=[sum(W[str(i)]) for i in m]
N=[log2(j) for j in n]
O=[log2(j//(j&-j)) for j in n]
ax.plot(m,N,'o-',c=green,label='Constructed log₂ N',ms=4)
ax.plot(m,[i*(i+1) for i in m],'-',c=blue,label='Strict lower bound',lw=2)
ax.plot(m,O,'s--',ms=3.3,c=amber,label='Exact log₂ odd part')
ax.set_xticks(m[::2])
ax.grid(axis='y',alpha=.25)
ax.set_xlabel('Dimension m',labelpad=9)
ax.set_ylabel('Bits')
ax.legend(loc='upper left',frameon=False,fontsize=9.5)
fig.text(.056,.088,'A   Share of dimensions whose certified upper bound on the deficit reaches each threshold. Zero shares omitted.',fontsize=10)
fig.text(.056,.046,'B   Exact laws with cap 2m. The green curve shows achievable seed sizes. The total minimum remains open.',fontsize=10)
fig.savefig('Plate.png',dpi=180,metadata={'Software':'Report 158'})
