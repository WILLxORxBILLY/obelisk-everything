"""Generate seven research plates from exact replay data. No geometry inferred."""
import json
import os
os.environ['SOURCE_DATE_EPOCH']='1798588800'
from pathlib import Path
from fractions import Fraction
import matplotlib as mpl
mpl.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import FancyArrowPatch,Circle
from matplotlib.backends.backend_pdf import PdfPages
import numpy as np
from collections import Counter
D=json.load(open('data/carrier.json'))
base=Path('atlas')
ink='#132d46';sub='#456078';green='#006a67';red='#b54420';violet='#57418a';white='#fcfaf4';gray='#d0dfe4';blue='#245c8c'
mpl.rcParams.update({'figure.facecolor':white,'axes.facecolor':white,'text.color':ink,'font.size':13,
 'axes.edgecolor':gray,'axes.labelcolor':ink,'axes.spines.top':False,'axes.spines.right':False,
 'xtick.color':sub,'ytick.color':sub,'axes.titleweight':'bold','axes.titlelocation':'left',
 'svg.hashsalt':'HR30','pdf.fonttype':42,'axes.titlecolor':ink})
def start(i,title,subtitle):
    f=plt.figure(figsize=(14,8))
    f.text(.045,.943,'OBELISK     /     HIDDEN RETURN      +      30',weight='bold',size=11,color=green)
    f.text(.955,.943,f'PLATE     {i:02d}   /   07',ha='right',size=11,color=sub)
    f.text(.044,.842,title,fontsize=29,family='DejaVu Serif')
    f.text(.045,.785,subtitle,color=sub,fontsize=14)
    return f
def end(i,foot):
    f.text(.045,.045,foot,color=ink,fontsize=12)
    f.add_artist(plt.Line2D([.045,.955],[.095,.095],color=gray,transform=f.transFigure))
    book.savefig(f)
    f.savefig(base/f'{i:02d}.svg',metadata={'Date':None})
    f.savefig(base/f'{i:02d}.png',dpi=144)
    plt.close(f)
def plane(at):return f.add_axes(at)
def label(ax,t):ax.set_title(t,pad=18,size=16)
from matplotlib.patches import Rectangle,FancyBboxPatch
import csv
def axes():return plane([.103,.212,.359,.46]),plane([.588,.212,.354,.46])
def style(a,x,y):
    a.set_xlabel(x,labelpad=7);a.set_ylabel(y,labelpad=7)
    a.grid(color=gray,lw=.75);a.set_axisbelow(True)
U=json.load(open('data/lift.json'))
S=json.load(open('data/short.json'))
def gradient(ax,x,y,b):
    ax.fill_between(x,0,y,where=y>=0,color=green,alpha=.1)
    ax.plot(x,y,lw=2.5,color=b);ax.axhline(0,color=ink,lw=1)
    ax.axvline(20,color=violet,lw=1.4,ls='--')
def project(x,k=1):
    g=np.arange(8)+.5
    M=np.array([np.cos(g*i*np.pi/8)/2 for i in [k,k+2,k+4]])
    return np.array(x)@M.T
def frame(a,idx):
    z=project(U['norm4'][str(idx)])
    bg=project(np.array(list(U['norm4'].values())).reshape(-1,8))
    def flat(P):
        return P[:,0]*.8+P[:,2]*.6,P[:,1]
    for s in [-1,1]:a.scatter(*flat(bg*s),s=6,color='#9bb5bb',alpha=.25,lw=0)
    x,y=flat(z)
    for j,r in enumerate(U['norm4'][str(idx)]):
        c=red if np.dot(r,U['root']['1']) else green
        a.plot([-x[j],x[j]],[-y[j],y[j]],'-o',lw=2,ms=5,c=c)
    a.axis('off');a.set_aspect('equal')
with PdfPages(base/'Atlas-30.pdf') as book:
    f=start(1,'The cost of a second answer','The detector, singular positions and eight available turns are identical. The obligations differ.')
    a=plane([.275,.22,.636,.46])
    for y,(name,q,m) in enumerate([('Stationary · one',35,35),('Stationary · two',50,50),('Six turns · two',13,50),('Continued · two',50,50),('Classical · two',135,135)]):
        a.barh(y,q,color=green if y!=4 else ink,height=.54)
        if m!=q:a.barh(y,m-q,left=q,color='#efc47c',height=.54)
        a.text(m+2,y,str(q) if q==m else '13 to 50   /   open',va='center',fontsize=14,weight='bold',color=ink)
    a.set_yticks(range(5),['Stationary · one','Stationary · two','Six turns · two','Continued · two','Classical · two'])
    a.set_xlim(0,150);a.invert_yaxis();a.set_xlabel('Persistent dimension  /  classical points',labelpad=12)
    a.grid(axis='x',c=gray);a.set_axisbelow(True)
    end(1,'Gold marks the unresolved interval. Two quantum releases have distinct supplied stages. The classical baseline is exact.')
    f=start(2,'One detector, two coordinate frames','Both panels use the same orthogonal projection of the norm-four lines in the root chart.')
    a,b=axes()
    frame(a,6);frame(b,106)
    for ax,i in [(a,6),(b,106)]:
        n=sum(bool(np.dot(r,U['root']['1']))for r in U['norm4'][str(i)])
        label(ax,f'Position {i}   /   {n} nonzero overlaps')
    end(2,'Orange segments have nonzero overlap with the detector. Angles in the projection can differ from the exact eight-dimensional angles.')
    f=start(3,'The inverse is a compilation rule','Compare a row of the vector Gram matrix to the corresponding row of the inverse probability kernel.')
    from matplotlib.colors import ListedColormap
    a,b=axes()
    x=D['even'];arr=np.array([2 if i==6 else int(not D['comparison'][1][i]^D['comparison'][2][i])for i in x]).reshape(9,15)
    for ax,name,levels in [(a,'Vector overlap × 40',[-5,4,40]),(b,'Probability inverse × 189',[-4,-1,515])]:
        ax.imshow(arr,interpolation='nearest',cmap=ListedColormap([red,green,violet]))
        for i,j in np.ndindex(arr.shape):
            ax.text(j,i,levels[arr[i,j]],ha='center',va='center',size=9,color='white')
        ax.set_xticks([]);ax.set_yticks([]);label(ax,name)
    end(3,'Position 6 against all 135 positions in numerical order. The signed inverse is combined with mixed states before execution.')
    f=start(4,'Two ways to break the reader','The line weight controls the information retained after the first result. The certified design uses 20%.')
    x=np.linspace(.07,.40,401)
    y=np.min(np.array([(1-x)/50-4*x*2.7*max(D['first'][i])/l for i,(l,h) in enumerate(D['raw'])]),axis=0)
    z=np.min(np.array([(a+(v-a)*8/(3*x))/225 for i,a in enumerate([111,113])for v in D['first'][i+1]]),axis=0)
    a,b=axes()
    for ax,w,name,c in [(a,y*1000,'Positivity bound × 1,000',green),(b,z,'Smallest variable probability',red)]:
        gradient(ax,100*x,w,c);style(ax,'Weight on the pure line (%)','')
        label(ax,name);ax.text(20.7,.89,'20%',transform=ax.get_xaxis_transform(),color=violet)
    end(4,'A negative terminal probability invalidates the design. A negative lower bound only means this proof of positivity has run out.')
    f=start(5,'The last twelve-level candidate fails','Each inequality comes from at most two prepended commands. All tested words fit within six turns.')
    a,b=axes()
    a.bar(range(8),np.log10(np.array(S['survive'])+1),color=[ink]+[green]*6+[red],width=.62)
    for j,v in enumerate(S['survive']):a.text(j,np.log10(v+1)+.10,str(v),size=11,ha='center')
    a.set_ylim(0,4.25);a.set_xticks(range(8));label(a,'Surviving sign tables');style(a,'Filters applied','log₁₀(count + 1)')
    r=S['tests'][-1];Y=np.array([[(k>>j)&1 for k,n in enumerate(r['example']) for _ in range(n)]for j in range(4)])
    b.imshow(Y,cmap=ListedColormap(['#e0ebe9',red]),aspect='auto')
    for i,j in np.ndindex(Y.shape):b.text(j,i,'−'if Y[i,j] else '+',color='white' if Y[i,j]else ink,va='center',ha='center')
    b.set_xticks([]);b.set_yticks(range(4),S['side']);label(b,'A final rejection   /   20 < 24');b.set_xlabel('Twelve simultaneous eigenvectors',labelpad=10)
    end(5,'The last test removes seven survivors. This does not classify larger registers, whose gates need not be forced reflections.')
    f=start(6,'The horizon needed by the proof','If the test space grows by only one dimension at each step, even a 49-level candidate must stabilize by this deadline.')
    a=plane([.106,.213,.78,.45])
    n=np.arange(6,2450);bot=np.minimum(50,np.maximum(13,1+np.floor(np.sqrt(n+128))))
    a.fill_between(n,bot,50,color='#efc47c',alpha=.65);a.step(n,bot,c=green,lw=2)
    a.axhline(50,c=ink,lw=1.4);a.axvline(2273,c=red,ls='--')
    a.text(2250,16,'2,273 turns',ha='right',c=red);a.text(420,44,'Unresolved by these bounds',c=ink)
    style(a,'Permitted shared turns','Quantum dimension');a.set_ylim(11,54);a.set_xlim(0,2450)
    end(6,'This is a sufficient deadline for the dimension obstruction. No minimality of that deadline is inferred.')
    f=start(7,'One more qubit for the same detector','Two conditional answers. The choice of release stage is the only change in the continued service.')
    a=plane([.27,.213,.633,.448])
    rows=[('Six turns · addressed',13,50),('Six turns · shared',13,100),
          ('Continued · addressed',50,50),('Continued · shared',70,100)]
    for y,(name,low,high)in enumerate(rows):
        a.barh(y,low,color=green,height=.46)
        a.barh(y,high-low,left=low,color='#efc47c',height=.46)
        a.text(high+2,y,str(low) if high==low else f'{low}–{high}',va='center',weight='bold',size=14)
    a.axvline(64,color=violet,linestyle='--',lw=2)
    a.text(64,1.54,' 6 qubits ',va='center',ha='center',color=violet,backgroundcolor=white)
    a.set_yticks(range(4),[r[0] for r in rows]);a.set_xlim(0,121);a.invert_yaxis()
    a.grid(axis='x',color=gray);a.set_axisbelow(True);a.set_xlabel('Persistent Hilbert dimension',labelpad=12)
    end(7,'Gold spans open dimensions. Correctness through 9,790 turns already forces at least 70 levels on a shared instrument.')
for file in base.glob('*.svg'):
    file.write_text('\n'.join(s.rstrip() for s in file.read_text().splitlines())+'\n')
print('Seven mathematical plates rendered')
