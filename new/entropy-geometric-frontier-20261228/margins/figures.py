"""Static plates for the atlas. Rational source values are converted for plotting."""
from pathlib import Path
import os,json
from fractions import Fraction as Q
import numpy as np
import matplotlib as mpl
mpl.use("Agg")
from matplotlib import pyplot as plt
from matplotlib.patches import Rectangle,FancyBboxPatch
from matplotlib.backends.backend_pdf import PdfPages
from datetime import datetime,timezone
os.chdir(Path(__file__).resolve().parent/'atlas')

ink='#112d40';steel='#47637a';paper='#fffefa';teal='#007468';red='#b84228';blue='#3968b0';gold='#925d08'
colors=[teal,blue,red,gold,'#85539a','#534899',steel]
mpl.rcParams.update({'font.family':'DejaVu Sans','font.size':11,'axes.edgecolor':'#bccbd0',
 'axes.labelcolor':steel,'xtick.color':steel,'ytick.color':steel,'text.color':ink,
 'svg.hashsalt':'Obelisk-margins','svg.fonttype':'none','axes.spines.top':False,'axes.spines.right':False})
stamp=datetime(2027,1,1,tzinfo=timezone.utc)
pdf=PdfPages('Plates.pdf',metadata={'CreationDate':stamp,'ModDate':stamp})
def start(n,title,subtitle):
    f=plt.figure(figsize=(14,8.4),facecolor=paper)
    f.text(.048,.936,'OBELISK    /    DECEMBER 21 FORK                                          MARGINS 45            •     '+n,fontsize=12,color=teal,weight='bold')
    f.text(.047,.861,title,fontsize=24,weight='bold')
    f.text(.048,.81,subtitle,fontsize=12,color=steel)
    return f
def done(f,name,foot):
    f.text(.05,.042,foot,fontsize=10.5,color=steel)
    f.savefig(name+'.svg',metadata={'Date':stamp.isoformat()})
    svg=Path(name+".svg")
    svg.write_text("\n".join(line.rstrip() for line in svg.read_text().splitlines())+"\n")
    pdf.savefig(f)
    if 'PROOFS' in os.environ:f.savefig(Path(os.environ['PROOFS'])/(name+'.png'),dpi=86)
    plt.close(f)

def axis(f,i,title):
    a=f.add_axes([.084+.474*i,.18,.384,.536],facecolor=paper)
    a.set_title(title,weight='bold',loc='left',fontsize=14,pad=19)
    a.grid(axis='y',lw=.55,color='#d6e4e5');a.set_axisbelow(True)
    return a
def labels(a,x,y):a.set_xlabel(x,labelpad=11);a.set_ylabel(y,labelpad=10)

def read(p):return json.loads(Path('../'+p+'.json').read_text())
D=read('panel')['samples'];O=read('order/data');A=read('attachment');E=read('spectra');M=read('menus')
def bars(a,X,Y,xlab,ylab):
    a.bar(X,Y,width=0.76*(X[1]-X[0]),color=[teal if i==0 else blue for i in X])
    labels(a,xlab,ylab)
f=start('01','A different order can change all eight balances','One credit per rank. The archived order and the changed order each make one return through all 512 nine-bit words.')
for j,k in enumerate(['Q','R']):
    a=axis(f,j,['Cut six','Rim direction'][j]+'    /    signed counts')
    x=np.arange(4)
    for i,key in enumerate(['archive','fourSteps']):
        p=D[key][k];t=x+.37*(i-.5)
        v=[(l+h)//2 for l,h in zip(p['stock'],p['net'])]
        u=[l-b for l,b in zip(p['stock'],v)]
        a.bar(t,v,.33,color=teal);a.bar(t,np.negative(u),.33,color=red)
        for t0,m,n in zip(t,v,u):
            a.text(t0,m+6,str(m),ha='center',size=10);a.text(t0,-n-11,str(-n),ha='center',size=10)
    a.axhline(0,c=ink,lw=.8)
    a.set_xticks(x);a.set_ylim(-130,130);a.set_yticks(range(-120,121,40))
    labels(a,k+' label    /    original left, four changes right','Credits     (positive up, negative down)')
done(f,'01-returns','panel.json   /   archive, fourSteps     •     In each cell two positive occurrences become negative. The stock stays fixed. The net falls by four.')

f=start('02','Which fair orders cancel?','Each bar counts single cycles with the same opposite-rank pairs. Zero total (green) is equivalent to both balances for these orders.')
for i,key in enumerate(['census','stocks']):
    a=axis(f,i,['All 39,994,735,460,352 orders','5,016 also keeping both stock tables'][i])
    rows=O[key];X=[l[0]for l in rows];Y=[l[1]/(1 if i else 1e12)for l in rows]
    bars(a,X,Y,'Signed total per 512 credits','Orders' if i else 'Orders  (trillions)')
    a.set_xticks(range(min(X),max(X)+1,16 if i else 24))
done(f,'02-orders','order/data.json   /   census, stocks     •     Exactly 5,433,588,624,896 and 1,164 pass respectively. A count of orders gives no likelihood of selection.')

f=start('03','One retained comparison per rank recovers a return','Ten-bit inputs advance with literal overlap and the archived first call after E. The graph has ten cycles. All nine short cycles fail cut six.')
a=axis(f,0,'First entrance to any cycle')
x=list(range(17));y=[A['distance'].count(i)for i in x]
bars(a,x,y,'Shifts before entry','Starting states');a.set_xticks(x[::2])
for k,l in enumerate(y):a.text(k,l+9,str(l),size=9,ha='center')
assert sum(y)==1024
a=axis(f,1,'Release a single rank and follow the return')
z=A['tests'];ticks=[]
for i,k in enumerate(['both','cut','trap','safe']):
    ticks.append(sum(t['type']==k for t in z))
a.barh(np.arange(4),ticks,color=[red,gold,steel,teal])
for i,(l,s) in enumerate(zip(ticks,['Both fail','Cut only fails','Exits to short orbit','Both pass'])):
    a.text(0 if i==0 else l+8,i-(.08 if i else .065),('   ' if not i else '')+s+'    '+str(l),c=ink if i else 'white',weight='bold')
a.set_yticks([]);a.invert_yaxis();labels(a,'Released ranks  (one test per rank)','')
done(f,'03-alignment','attachment.json   /   distance, tests     •     Of 552 recurrent inputs, 512 lie on the long orbit. A single negative first rim sign excludes all 40 others.')

f=start('04','The last rim statistic can move independently','Fixed joint stocks, complete operation inventory and all tables up to three taps. Each point is a reconstructed 512-credit stream.')
T=list(range(-128,129,16));series=[D['T'+str(t) if t else 'archive'] for t in T]
a=axis(f,0,'Signed charge by label')
for name,col,m,J in [('R0',teal,'o',0),('R1, R2, R3',red,'s',1),('Q0 to Q3',blue,'+',-1)]:
    a.scatter(T,[d['R']['net'][J] if J>=0 else 0 for d in series],s=32,c=col,marker=m,label=name)
a.set_xticks(T[::2]);a.legend(frameon=False,loc='upper left');a.set_ylim(-103,103)
labels(a,'Adjacent first-cut product total T','Positive minus negative credits')
a=axis(f,1,'Active loss relative to the one-bit maximum')
a.scatter(T,[float(1-Q(d['R']['U']))for d in series],c=teal,marker='s',label='1 − U    dimensionless')
lo,hi=np.array([[float(1-Q(x))for x in d['R']['C'][::-1]]for d in series]).T
a.vlines(T,lo,hi,color=red);a.scatter(T,(lo+hi)/2,c=red,marker='o',label='1 − C    bits')
a.set_xticks(T[::2]);a.set_ylim(0,.201);a.legend(loc='upper center',frameon=False)
labels(a,'Adjacent first-cut product total T','Loss in indicated units')
done(f,'04-moment','panel.json   /   T−128 through T128 and archive     •     Entropy enclosures have width ≤ 1/65,536 bit, below symbol size. Coincident labels share a mark.')

f=start('05','The counted fold and the continuous maximum','Dimensionless meridian with equal axis units. The two entropy experiments have different conditions for equality.')
a=axis(f,0,'Named fold at zero active total')
d=6/7;r=(16/21)**.5
a.set_aspect('equal');a.plot([0,1],[1,0],color=steel)
a.plot([d,r,r],[1-d,1-d,1-r],color=red,lw=1.8)
a.scatter([d,r],[1-d,1-r],s=15,c=[blue,red],zorder=4)
a.annotate('d = 6/7\nr² = 16/21',(d,1-d),xytext=(.24,.38),arrowprops=dict(arrowstyle='-',color=blue))
a.set(xlim=(0,1),ylim=(0,1));labels(a,'Radius','Height')
a=axis(f,1,'Spectral plus conditional upper bound at d = 0')
def g(v):
    u=(1+v)/2
    return -sum(x*np.log2(x)for x in [u,1-u] if x>0)
X=np.linspace(0,1,801)
a.plot(X,[g(x**.5)+g((1-x)**.5)for x in X],color=teal)
a.scatter([.5],[2*g(2**-.5)],c=teal,s=50)
a.scatter([1],[1],c=red,s=42,clip_on=False)
a.text(.5,1.36,'r² = 1/2  •  constant |m| = 1/√2',ha='center')
a.text(.95,.75,'Active balance alone',ha='right',c=red)
a.set(xlim=(0,1),ylim=(0,2));labels(a,'Squared radius','Entropy sum bound  (bits)')
done(f,'05-fold','Moments.md   /   original coordinate ledger     •     Left, the two legs have length √(16/21) − 6/7. Right, equality also requires constant absolute bias.')

f=start('06','Ten-bit coverage forbids exact cancellation','One full traversal of the ten-bit register. Each small mark represents one of the 200 attainable totals. The origin is missing.')
a=axis(f,0,'Attainable totals and cell charges')
x=[p['S']for p in E['samples']];a.axvline(0,lw=.9,c=steel);a.scatter(x,np.array(x)/4,s=4,c=teal)
labels(a,'Four-slide total per 1,024 credits','Net credits per cell')
a=axis(f,1,'Distances to zero at each end of the gap')
v=[k for k in x if abs(k)<=20]
a.scatter(v,[k/4 for k in v],s=38,c=blue);a.set_xticks(v+[0]);a.set_yticks(range(-5,6));a.axvline(0,c=steel,lw=1)
labels(a,'Six nearest attainable totals  (credits)','Net credits per cell')
done(f,'06-spectrum','spectra.json   /   samples     •     Exact full range −836 to +756 by eight. At ±4 every label has unit imbalance. Eleven-bit coverage restores exact zero.')

f=start('07','Contexts retained under free recombination','One lane with five-bit overlap. All edges in a menu recur and every closed route must cancel both margins.')
a=axis(f,0,'Every attained size pair, 569 distinct menus')
p=sorted(set((m['V'],len(m['E']))for m in M['menus']))
a.scatter(*zip(*p),s=40,c=teal);a.set(xlim=(0,32),ylim=(0,64));a.set_aspect('equal');a.set_xticks(range(0,33,8))
labels(a,'Vertices','Contexts')
a=axis(f,1,'Keeping all 64 contexts with split states')
k=M['tour']['counts'];X=list(range(6));Y=[k[str(i)]for i in X]
a.bar(X,np.array(Y)/1e6,color=blue)
for i,j in enumerate(Y):a.text(i,j/1e6+1,f'{j:,}',ha='center',size=10)
a.set_ylim(0,65)
labels(a,'Repeated vertices with matching charge heights','Tours  (millions)')
done(f,'07-coverage','menus.json   /   menus, tour.counts     •     Fourteen tours permit 64 − 5 = 59 states. Heights can merge only with equal retained vertex and equal charge.')
pdf.close()
