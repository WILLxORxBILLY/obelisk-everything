import json,numpy as np,matplotlib.pyplot as plt
from matplotlib.colors import ListedColormap
from pathlib import Path
def read(f):return json.loads(Path(f+'.json').read_text())
stay=read('evidence/stay-pairs');sink=read('evidence/sink-pairs')
legal=read('legal/all');stats=read('linear/basis')['modes']
ink='#152f44';teal='#007d79';rust='#bf5326';blue='#34546e';slate='#475e71';bg='#f5f8f9'
plt.rcParams.update({'font.family':'DejaVu Sans','font.size':10,'text.color':ink,'axes.labelcolor':ink,
'axes.spines.top':False,'axes.spines.right':False,'axes.spines.left':False,'axes.spines.bottom':False,
'xtick.color':slate,'ytick.color':slate,'svg.fonttype':'none','svg.hashsalt':'futures'})
fig=plt.figure(figsize=(15,10.3),facecolor=bg)
fig.text(.055,.948,'OBELISK    /    FUTURE DEMAND                                 BLUEPRINT 25     •     44 ACCEPTED WORDS',color=teal,weight='bold')
fig.text(.055,.892,'How much memory does an unknown view force?',size=23,weight='bold')
fig.text(.055,.852,'Each cell compares two live prefixes. How denied actions are handled changes which distinctions must survive.',size=12)
def panel(rect,title):
    a=fig.add_axes(rect)
    a.set_title(title,loc='left',pad=12,size=12,weight='bold')
    a.tick_params(length=0,pad=5)
    return a
a=panel([.070,.402,.286,.39],'01    Stay on refusal   /   separation horizon')
b=panel([.396,.402,.286,.39],'02    Legal moves only   /   forced pairs')
heat=np.full((231,231),np.nan);mask=np.zeros_like(heat)
for i,j,c,h in stay:heat[i,j]=heat[j,i]=h
for i,j,c in legal:mask[i,j]=mask[j,i]=(c==1)
im=a.imshow(heat,cmap='viridis',vmin=8,vmax=22,interpolation='nearest')
b.imshow(mask,cmap=ListedColormap(['#e3eaee',rust]),interpolation='nearest')
for ax in (a,b):
    ticks=[0,50,100,150,200,230]
    ax.set_xticks(ticks);ax.set_yticks(ticks);ax.set_xlabel('Prefix index')
    ax.tick_params(labelsize=9)
a.set_ylabel('Prefix index')
cb=fig.colorbar(im,cax=fig.add_axes([.08,.323,.266,.014]),orientation='horizontal',ticks=range(8,23,2))
cb.outline.set_visible(False);cb.ax.tick_params(length=0)
fig.text(.407,.318,'■  1,604 forced     ',color=rust,weight='bold')
fig.text(.529,.318,'■  24,961 optional',color=slate,weight='bold')
c=panel([.741,.473,.22,.32],'03    First sufficient word length')
for rows,col,off,name in [(stay,teal,-.2,'Stay'),(sink,blue,.2,'Sink')]:
    x=np.arange(8,24)
    z=np.bincount([r[-1] for r in rows],minlength=24)
    c.bar(x+off,z[x],.4,color=col,label=name)
c.set_xticks([8,11,14,17,20,23]);c.set_ylabel('Pairs');c.set_xlabel('Steps');c.legend(frameon=False)
c.grid(axis='y',color='#e5ebee');c.set_axisbelow(True)
fig.text(.733,.377,'Four pairs reach each maximum.',weight='bold',size=10)
fig.text(.733,.346,'Stay needs 22 steps. Sink needs 23.',size=10)
fig.text(.733,.315,'The sink adds 231 pairs.',size=10)
fig.add_artist(plt.Line2D([.055,.955],[.266,.266],color='#cfdbdf',transform=fig.transFigure))
for x,n,title,desc in [(.055,'1 bit','Minimum nonconstant record','Legal moves only. Depth parity flips on every step.'),
                       (.391,'8 bits','Reusable state for any nonconstant view','Stay or sink. Arbitrary decoding allowed.'),
                       (.716,'220 changes','Free readout of all future replies','Stay. Original 10 inputs and a unit.')]:
    fig.text(x,.191,n,size=21,weight='bold',color=teal)
    fig.text(x,.151,title,weight='bold',size=10)
    fig.text(x,.117,desc,size=9)
fig.text(.055,.049,'Pairs are unordered. Matrices show both orientations in atlas order. The separation horizon concerns all nonconstant views, with a witness word that may depend on the view.',size=9,color=slate)
fig.savefig('demand.png',dpi=175);fig.savefig('demand.svg',metadata={'Date':None})
