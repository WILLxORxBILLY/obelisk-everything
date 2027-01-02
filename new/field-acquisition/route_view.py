"""Rebuild the standalone synthesis explorer and the accompanying plate."""
import json
from pathlib import Path
import matplotlib as mpl
mpl.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.colors import LinearSegmentedColormap
from synthesis import call_price

d=json.load(open('synthesis.json'))
Path('routes.html').write_text(Path('routes.in').read_text().replace('__FRONT__',json.dumps(d['frontier'])))
mpl.rcParams.update({'font.family':'DejaVu Sans','font.size':9.6,'axes.spines.top':False,
 'axes.spines.right':False,'axes.edgecolor':'#bac5c9','text.color':'#172d3c','axes.labelcolor':'#172d3c',
 'xtick.color':'#324e5c','ytick.color':'#324e5c','svg.hashsalt':'norms','svg.fonttype':'none'})
fig,(a,b)=plt.subplots(1,2,figsize=(13,5.7),gridspec_kw={'width_ratios':[1.05,1]})
fig.subplots_adjust(top=.715,left=.12,bottom=.225,right=.97,wspace=.33)
fig.text(.045,.90,'What changes the cost of a norm read?',fontsize=23,fontweight='bold')
fig.text(.045,.823,'Left   /   exact adaptive cost on the original six prime slots             Right   /   bit lengths for a static, single-error-correcting panel',fontsize=11.5)
m=[[call_price(max(1,r-k),6) for k in range(6)] for r in [6,4,3,2,1]]
color=LinearSegmentedColormap.from_list("deep",["#e3f2ed","#3c8a85","#12344e"])
import math
a.imshow([[math.log2(t/6) for t in row] for row in m],aspect='auto',cmap=color)
for j,row in enumerate(m):
    for i,t in enumerate(row):
        a.text(i,j,str(t),ha='center',va='center',weight='bold',fontsize=12,color='white' if t>=17 else '#142f41')
a.set_xticks(range(6))
a.set_yticks(range(5),['2 only','17–72','73–88','89–312','313 or more'])
a.set_xlabel('Private binary slots at read time',labelpad=10)
a.set_title('A     Calls to recover six bits',loc='left',fontsize=13,weight='bold',pad=14)
a.set_ylabel('Menu or S leaf ceiling',labelpad=6)
b.set_title('B     Cost of shared calibration',loc='left',fontsize=13,weight='bold',pad=14)
for k,title,c in [('field_bits','Quadratic coefficient F','#a94329'),('data_bits','Recoded product','#15776d'),('original_bits','Original product','#283e8e')]:
    b.plot([x['n'] for x in d['scaling']],[x[k] for x in d['scaling']],marker='o',ms=4,color=c,lw=2,label=title)
b.set_yscale('log');b.set_xticks([2,8,16,24,32,48,64]);b.grid(axis='y',color='#dce4e6')
b.set_xlabel('Number of inert labels',labelpad=10);b.set_ylabel('Unsigned integer bits');b.legend(loc='lower right',frameon=False)
fig.text(.045,.05,'A  Clean answers, affine routing, zero reliable pins, no product cap.       B  First n odd inert primes, one static CRT carrier and one small prime per distinct row.',fontsize=9)
fig.savefig('routing.svg',metadata={'Date':None})
fig.savefig('routing.png',dpi=160)
s=Path('routing.svg')
s.write_text('\n'.join(x.rstrip() for x in s.read_text().splitlines())+'\n')
