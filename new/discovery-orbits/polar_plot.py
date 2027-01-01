import json, numpy as np,matplotlib.pyplot as plt
from matplotlib.colors import ListedColormap
from pathlib import Path
from quadratic import polar,plane
from matplotlib.patches import Patch
p=Path('quadratic')
data=json.loads((p/'quadratic.json').read_text());ts=json.loads((p/'timing.json').read_text())
plt.rcParams.update({'font.family':'DejaVu Sans','font.size':11,'text.color':'#192f42','axes.labelcolor':'#192f42','axes.spines.top':False,'axes.spines.right':False,'axes.spines.left':False,'axes.spines.bottom':False,'xtick.color':'#415465','ytick.color':'#415465','svg.fonttype':'none','svg.hashsalt':'orbit'})
c=['#e3e9ec','#dd8344','#007e81']
f=plt.figure(figsize=(14,7.4),facecolor='#f7f9fa')
f.text(.05,.928,'01   /   FIRST EXPENDITURE      •      FULL BINARY CUBE',fontsize=11,weight='bold',color=c[2])
f.text(.05,.846,'Only nondegenerate planes preserve the optimal price',size=23,weight='bold')
a=f.add_axes([.06,.235,.29,.505])
A=np.array([[0 if x==y else 1+polar(2,x,y) for x in range(1,16)] for y in range(1,16)])
a.imshow(A,cmap=ListedColormap(c),interpolation='nearest')
a.set_xticks([0,4,9,14],[1,5,10,15]);a.set_yticks([0,4,9,14],[1,5,10,15])
a.set(xlabel='First linear factor  a',ylabel='Second linear factor  b')
a.set_title('m = 2    /    All ordered pairs',loc='left',weight='bold',pad=10)
a.legend(handles=[Patch(color=c[i],label=s) for i,s in enumerate(['Dependent','Price 3','Price 2'])],ncol=3,loc='upper center',bbox_to_anchor=(.5,-.15),frameon=False,fontsize=10)
b=f.add_axes([.44,.515,.5,.215])
for i,d in enumerate(data):
 n=d['planes'];x=d['optimal']/n
 b.barh(2-i,x,height=.66,color=c[2]);b.barh(2-i,1-x,left=x,height=.66,color=c[1])
 for pos,k in [(x/2,'optimal'),((x+1)/2,'isotropic')]:
    b.text(pos,2-i,f"{d[k]:,}",ha='center',va='center',color='white' if k=='optimal' else '#2a2119',weight='bold')
 b.text(1.02,2-i,str(d['bits'])+' bits',va='center',weight='bold')
b.set_yticks([2,1,0],['m = 2','m = 3','m = 4']);b.set_xticks([]);b.tick_params(length=0,pad=10);b.set_xlim(0,1.15)
b.set_title('Distinct planes by total price and bits to select an optimal plane',loc='left',pad=16,weight='bold',size=12)
b.text(0,-1.05,'■  m products',color=c[2]);b.text(.35,-1.05,'■  m + 1 products',color='#a64b18')
b=f.add_axes([.44,.19,.49,.163])
for i,s in enumerate(['2','3','4']):
 for j in range(2):
    vals=np.array(ts[s]['ns'][j])/1e6
    b.scatter(vals,np.full(len(vals),2-i)+np.linspace(-.12,.12,len(vals)),s=22,color=['#39475a',c[2]][j],alpha=.65)
b.set_xscale('log');b.grid(axis='x',alpha=.2);b.set_yticks([2,1,0],['m = 2','m = 3','m = 4']);b.tick_params(axis='y',length=0,pad=10);b.set_xlabel('Time per complete plane bank (ms, log scale)')
b.set_title('11 paired runs     •     rank check (gray) vs. pairing test (teal)',loc='left',size=12,weight='bold')
f.text(.05,.035,'Each plane has six ordered bases. Label widths count transported fixed-width indices. Timings exclude list generation and native audits.',size=10)
for ext in ['svg','png']:f.savefig(p/('planes.'+ext),dpi=160,metadata={'Date':None} if ext=='svg' else {})
