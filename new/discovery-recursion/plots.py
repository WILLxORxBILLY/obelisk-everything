"""Proof and execution plates, entirely from checked data and sample logs."""
import matplotlib as mpl
mpl.use('Agg')
import matplotlib.pyplot as plt
import numpy as np,json
from pathlib import Path
from chain import emit
from price import previous
mpl.rcParams.update({'font.family':'DejaVu Sans','svg.hashsalt':'recursion','font.size':10})
ink='#102C44';blue='#2A5FAD';teal='#007967';rust='#B9461A';gray='#50677B';line='#d8e3ec'
def txt(x,y,s,n=11,c=ink,w='normal'):f.text(x,y,s,fontsize=n,color=c,weight=w)
def title(t,s):txt(.05,.92,t,21,ink,'bold');txt(.05,.865,s,11,gray)
def style(a):
    a.spines[:].set_visible(False);a.tick_params(colors=gray,length=0,pad=6)
    a.grid(axis='y',color=line);a.set_axisbelow(True)
def save(n):
    f.savefig(n+'.svg',metadata={'Date':None});f.savefig(n+'.png',dpi=155);plt.close(f)
def read(n):return json.loads(Path(n+'.json').read_text())
f=plt.figure(figsize=(12,6.5))
title('How many changes does compression require?','Two arms with common zero   /   Each step on the left adds three matched positions and one output flag.')
a=f.add_axes([.09,.21,.42,.53]);style(a)
xx=list(range(2,25))
for fun,color,name in [(previous,rust,'Independent five-position blocks'),(emit,teal,'Recursive optimum')]:
 y=[sum(tag=='change' for tag,l,r in fun(3*k-1,3*k-1,k)[0]) for k in xx]
 a.plot(xx,y,'o-',color=color,label=name,lw=2,ms=4)
a.set_ylabel('Binary products',color=ink);a.set_xlabel('Extra width c, with b = 3c − 1',color=ink)
a.set_xticks([2,5,10,15,20,24]);a.set_yticks(range(0,41,10));a.legend(frameon=False,loc='upper left')
txt(.07,.785,'Unrestricted lower bound attained',12,ink,'bold')
a=f.add_axes([.61,.21,.33,.53])
xx,yy=np.meshgrid(np.arange(1,31),np.arange(1,31))
r=np.ma.masked_where(yy<xx,np.maximum(0,yy-2*xx+1-((yy-xx)//2+1)))
a.imshow((yy>=xx)&(yy<=3*xx),extent=[.5,30.5,.5,30.5],origin='lower',cmap=mpl.colors.ListedColormap(['#ffffff','#007967']),aspect='auto')
a.imshow(np.ma.masked_where(yy<=3*xx,yy),extent=[.5,30.5,.5,30.5],origin='lower',cmap=mpl.colors.ListedColormap(['#f7d6c6']),aspect='auto')
a.spines[:].set_visible(False);a.tick_params(colors=gray,length=0)
a.text(5,24,'Outside\nthis range',ha='center',color=rust,fontsize=10)
a.text(15,22,'Exact',color='white',weight='bold',fontsize=13)
a.set_xlabel('Extra width c',color=ink);a.set_ylabel('Smaller arm b',color=ink)
txt(.61,.785,'Range of the recursive theorem',12,ink,'bold')
txt(.05,.073,'The shaded range certifies all a ≥ b. The orange region includes cases settled by other arguments.',10,gray)
save('width')
f=plt.figure(figsize=(12,6.5))
title('What the fifteenth product buys','Every live key has a distinct address. Four raw parities pass through unchanged. Inactive keys use the first row.')
a=f.add_axes([.075,.20,.32,.55]);Z=read('joint/guard')['labels']
m=np.zeros(256);m[Z]=1;m[:16]=2
a.imshow(m.reshape(16,16),cmap=mpl.colors.ListedColormap(['#e7edf2',teal,blue]),interpolation='nearest')
a.spines[:].set_visible(False);a.set_xticks(range(16),list('0123456789ABCDEF'));a.set_yticks(range(16),list('0123456789ABCDEF'))
a.tick_params(length=0,colors=gray);a.set_xticks(np.arange(-.5,16),minor=True);a.set_yticks(np.arange(-.5,16),minor=True);a.grid(which='minor',color='white',lw=.75);a.tick_params(which='minor',length=0)
a.set_xlabel('Retained prefix',color=ink);a.set_ylabel('Masked suffix',color=ink)
txt(.07,.785,'All 256 addresses',12,ink,'bold')
txt(.045,.093,'231 live',11,teal,'bold');txt(.13,.093,'16 inactive',11,blue,'bold');txt(.24,.093,'9 unused',11,gray,'bold')
a=f.add_axes([.52,.23,.435,.5]);style(a)
r=read('bench/samples');raw=r['raw']
for i in (0,2):
 d=np.array([z['med'][i]-z['med'][i+1] for z in raw])
 a.scatter(np.arange(len(raw))%5*.1-.2+i/2,d,s=30,color=[teal,rust][i//2],alpha=.6)
 a.plot([i/2-.24,i/2+.24],[np.median(d)]*2,lw=2,color=ink)
a.set_xlim(-.5,1.5);a.set_xticks([0,1],['Controller\n16 → 15 products','Two arms\n15 → 10 products'])
a.set_ylim(min(-4.1,a.get_ylim()[0]),max(.4,a.get_ylim()[1]));a.axhline(0,c=gray,lw=1.2)
a.set_ylabel('ns saved per 64-lane call',color=ink);txt(.49,.785,'Fewer changes took longer here',12,ink,'bold')
txt(.49,.093,'Dots show paired differences. Bars mark their medians.',10,gray)
txt(.045,.034,'EPYC 9V45    /    GCC 14.2    /    4 builds × 5 pinned CPUs × 12 trials    /    Encoding only, with input planes prepared',10,gray)
save('address')
