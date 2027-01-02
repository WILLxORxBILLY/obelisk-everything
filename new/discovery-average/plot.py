"""Publication plate from exact balances and integer horizon regret."""
from pathlib import Path
import json,os
from fractions import Fraction as Q
import matplotlib as mpl
mpl.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.colors import LinearSegmentedColormap,LogNorm
from matplotlib.patches import Rectangle
import numpy as np
D=Path(os.environ['OUT'])
A=Path('evidence')
z=json.loads((A/'invariant.json').read_text())
roots=list(map(int,z['roots']))+[0]
pi=np.array([float(Q(a)) for a in z['pi']]+[0])
premium=np.array(z['optimal'])-np.array(z['immediate'])
loss=np.zeros((36,55))
for line in (A/'switches').read_text().splitlines():
    n,f,p,u=map(int,line.split())
    loss[roots.index(f),n-1]=float(Q(u,270**n))
prev=float(Q(json.loads(Path('../discovery-internal/evidence/mean.json').read_text())['mean_turns']))
opt=float(Q(json.loads((A/'balances.json').read_text())['gain']))
myopic=float(Q((A/'myopic').read_text().split()[0]))
ink='#122d40';blue='#2668ad';teal='#037363';rust='#b74c29';gray='#48657a';line='#d9e4ea'
mpl.rcParams.update({'font.family':'DejaVu Sans','font.size':10,'svg.fonttype':'none','svg.hashsalt':'perpetual-35'})
fig=plt.figure(figsize=(15,10),facecolor='white')
def label(x,y,s,size=11,c=ink,w='normal'):fig.text(x,y,s,fontsize=size,color=c,weight=w)
def frame(pos):
    a=fig.add_axes(pos);a.spines[:].set_visible(False);a.tick_params(colors=gray,length=0,pad=6);a.set_axisbelow(True)
    return a
label(.05,.937,'The exact cost of keeping eight actors in service',24,ink,'bold')
label(.05,.899,'4,320 equiprobable signed states   /   19 reads and 5 turns per warm trial   /   Every handoff charged',13,gray)
label(.05,.823,'A    Mean turns per object',15,ink,'bold')
label(.05,.78,f'{100*(prev-opt)/prev:.2f}% less movement with the same worst-case guarantee',11,teal,'bold')
ax=frame([.055,.70,.326,.052])
ax.barh([1,0],[prev,opt],color=[gray,teal],height=.72)
for y,x,t in [(1,prev,'Previous'),(0,opt,'Optimal')]:
    ax.text(.1,y,t,color='white',weight='bold',va='center',fontsize=9.2);ax.text(x+.08,y,f'{x:.5f}',va='center',color=ink,fontsize=10)
ax.set_xlim(0,5.9);ax.set_xticks([]);ax.set_yticks([])
label(.05,.657,f'Best immediate-minimum policy     {myopic:.6f}',11,rust,'bold')
label(.05,.625,f'Excess per million objects     {1e6*(myopic-opt):,.1f} turns',10.4,gray)
label(.05,.55,'B    The price of planning ahead',15,ink,'bold')
label(.05,.507,'Each dot is one warm frame type. Area tracks its long-run share.',10,gray)
ax=frame([.092,.207,.279,.257])
ax.grid(color=line);ax.set_ylabel('Extra turns per 270 supports',color=gray);ax.set_xlabel('Minimum immediate turns per 270 supports',color=gray,labelpad=7)
ax.set_ylim(-4.5,39);ax.set_xlim(770,955)
ax.scatter(z['immediate'],premium,s=25+pi[:-1]*2000,c=[rust if x else teal for x in premium],alpha=.79,edgecolors='white',linewidth=.75)
for k,dx,dy in [(193,6,2),(250,4,3),(1249,-25,-3)]:
    j=roots.index(k);a=z['immediate'][j];ax.text(a+dx,premium[j]+dy,str(k),color=ink,weight='bold',fontsize=9)
ax.plot([842,842],[0,21],color=ink,lw=.9,ls='--',zorder=0)
label(.05,.12,'193 and 250 have the same immediate cost of 842.',10,ink,'bold')
label(.05,.089,'Only 193 must pay an extra 21 turns across the 270 supports.',10,gray)
label(.425,.823,'C    When the stationary choice needs replacing',15,ink,'bold')
label(.425,.78,'Cost of using it now with optimal continuation, measured in excess expected turns',10.8,gray)
ax=frame([.471,.239,.478,.483])
cm=LinearSegmentedColormap.from_list('excess',['#97d4cc','#167e88','#1a416a','#5c3161','#c44a24'])
cm.set_bad('#eff3f5')
im=ax.imshow(np.ma.masked_equal(loss,0),norm=LogNorm(vmin=1e-6,vmax=1),extent=[.5,55.5,35.5,-.5],aspect='auto',cmap=cm,interpolation='nearest')
ax.set_yticks(range(36),[str(j) if j else 'cold' for j in roots],fontsize=7.5)
ax.set_xticks([1,5,10,15,20,25,30,35,40,43,50,55]);ax.set_xlabel('Objects remaining, including the current one',color=gray,labelpad=8)
ax.axvline(42.5,color=teal,lw=1.6)
ax.add_patch(Rectangle((41.5,-.5),1,1,fill=False,ec=ink,lw=1.2))
ax.text(48.9,18,'Stationary\nfrom 43\nonward',ha='center',va='center',color=teal,weight='bold')
ax.text(42,.0-1.4,'Last strict loss at 42',ha='right',color=ink,fontsize=9.5)
cb=fig.colorbar(im,cax=fig.add_axes([.472,.115,.272,.012]),orientation='horizontal')
cb.set_ticks([1e-6,1e-4,.01,1],labels=['0.000001','0.0001','0.01','1']);cb.ax.tick_params(length=0,colors=gray,labelsize=9);cb.outline.set_visible(False)
fig.add_artist(Rectangle((.79,.115),.022,.012,transform=fig.transFigure,facecolor='#eff3f5',edgecolor=line))
label(.82,.114,'No excess',10,gray)
label(.471,.044,'Exact arithmetic decides all switches. The color scale is logarithmic.',9.5,gray)
for ext in ['png','svg']:fig.savefig(D/('plate.'+ext),dpi=165,metadata={'Date':None} if ext=='svg' else {})
