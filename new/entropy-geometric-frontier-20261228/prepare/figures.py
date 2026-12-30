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
 'svg.hashsalt':'Obelisk-prepare','svg.fonttype':'none','axes.spines.top':False,'axes.spines.right':False})
stamp=datetime(2026,12,30,tzinfo=timezone.utc)
pdf=PdfPages('Plates.pdf',metadata={'CreationDate':stamp,'ModDate':stamp})
def start(n,title,subtitle):
    f=plt.figure(figsize=(14,8.4),facecolor=paper)
    f.text(.048,.936,'OBELISK    /    DECEMBER 21 FORK                                          PREPARATION            •     '+n,fontsize=12,color=teal,weight='bold')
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

def ax(f,i,title):
    a=f.add_axes([.075+i*.48,.18,.39,.53],facecolor=paper)
    a.set_title(title,loc='left',pad=16,fontsize=14,color=ink,weight='bold')
    a.grid(True,axis='y',alpha=.18);a.set_axisbelow(True)
    return a
def load(k):return json.loads(Path('../'+k+'.json').read_text())
I=load('install');D=load('design');G=load('support/upper');T=load('support/quartic')
from collections import Counter
from matplotlib.colors import ListedColormap
def bars(a,labels,values,c=teal):
    a.bar_label(a.bar(labels,values,color=c,width=.67),padding=4,weight='bold')
    a.margins(y=.17)
def grid(a,rows,n=9,shade=teal):
    a.grid(False)
    a.imshow([[(q>>i)&1 for q in rows] for i in range(n)],aspect='auto',interpolation='none',cmap=ListedColormap(['#e5efed',shade]),vmin=0,vmax=1)
    a.set_yticks(range(n));a.set_xlabel('Phase')
X=I['phase'];Y=D['phase']
f=start('01','One sign on each of 4,382 raw words','Counted weights are supplied. Each address contains one 512-step orbit. No new law sends a flat word to an active one.')
a=ax(f,0,'Cone and cylinder  /  (d, r)');u=np.linspace(0,1,400)
a.plot(u,u,color=blue);a.plot(u,u*0+1,color=teal);a.fill_between(u,u,1,color=teal,alpha=.07)
# r^2 = 2K^2 (1 - sqrt(1 - d^2/K^2))
v=u*np.sqrt(2/(1+np.sqrt(1-3*u*u/16)))
a.plot(u[v<=1],v[v<=1],color=red,lw=2)
a.scatter([6/7],[np.sqrt(16/21)],color=red,zorder=4)
a.annotate('6/7, 4/√21',xy=(6/7,np.sqrt(16/21)),xytext=(.73,.48),arrowprops=dict(arrowstyle='->'),color=red)
a.set(xlabel='Depth d',ylabel='Radius r',xlim=(0,1),ylim=(0,1.07))
a.text(.06,.89,'Cylinder   r = 1',color=teal);a.text(.52,.33,'Cone   r = d',color=blue)
a.text(.06,.73,'Crossing   4K²(r² − d²) = r⁴',color=red)
a=ax(f,1,'Chronological input  /  first 64 phases');grid(a,X[:64]);a.set_ylabel('Public bit, sign at 0')
done(f,'01-crossing','K = 4/√3    •    U = 4/147    •    286 flat records × 512 + 4,096 active × 1 = 150,528. The crossing is unchanged by loading.')
f=start('02','The three missing columns','Subtract opposite answers by XOR. The prescribed bank starts with nine independent differences and needs 256 independent invariants.')
a=ax(f,0,'Opposite changes  /  first 64 pairs');grid(a,[x^y for x,y in zip(X[:64],X[256:])],shade=blue);a.set_ylabel('Window position')
a=ax(f,1,'First nine products in the 258-gate list')
x=np.arange(10);a.plot(x,np.minimum(9+x,12),'o-',color=red,label='Opposite difference rank')
a.plot(x,1+np.maximum(x-3,0),'o-',color=teal,label='Invariant dimension')
a.axvspan(-.1,3.5,color=red,alpha=.06);a.set(xticks=x,xlabel='Products used',ylim=(0,16));a.legend(loc='upper center',frameon=False)
done(f,'02-differences','Gate 4 recovers even phase after a linear correction. Each later gate buys one invariant. At 258 the full bank has dimension 268.')
f=start('03','Why a 257-product circuit gets stuck','After two auxiliary products a third gate would have to yield a cubic or quartic invariant. Both routes leave inseparable pairs.')
a=ax(f,0,'Cubic and quartic support tests')
rows=['Cubic forms','Cubic banks','Quartic forms','At most 6 reads','Symmetry classes','Eligible classes','Quartic banks']
v=[15,32,57904,384,60,10,8969]
a.barh(range(7),v,color=[blue]*2+[teal]*5);a.set_xscale('log');a.set_xlim(.8,1.6e6);a.invert_yaxis()
a.set(yticks=[],xlabel='Count   /   logarithmic scale')
for j,(t,w) in enumerate(zip(rows,v)):
    a.text(1.1,j,t,color='white',va='center',fontsize=9,weight='bold',bbox=dict(facecolor=blue if j<2 else teal,edgecolor='none',pad=1))
    a.text(9e5,j,f'{w:,}',ha='right',va='center',weight='bold')
a=ax(f,1,'Quartic banks  /  terminal set sizes')
labels=[192,224,228,232,240]
v=[sum(T['counts'].get(t+' '+str(x),0)for t in ['products','quadratics'])for x in labels]
a.set_yscale('log');bars(a,list(map(str,labels)),v,red);a.set(ylim=(1,51000),xlabel='Pairs left together',ylabel='Candidate banks   /   log')
done(f,'03-obstruction','All 32 cubic banks forbid a fourth independent product. In each quartic bank at least 192 pairs remain inside a space of dimension at most 12.')
f=start('04','Paying for the actuator','Start blank. Two fixed hits install the private constant t. The other 255 slots need their own enables. Fired totals include both hits.')
a=ax(f,0,'Turns that fire on a given input')
for x,c,l in [(D,blue,'Reassigned'),(I,teal,'Prescribed')]:
    a.bar([2+int(j)for j in x['weight']],list(x['weight'].values()),width=1,color=c,label=l)
a.set(xlabel='Effective turns',ylabel='Raw words per address');a.legend(frameon=False)
a=ax(f,1,'Inputs that fire a given slot')
for x,c,l in [(D,blue,'Reassigned'),(I,teal,'Prescribed')]:
    a.scatter(range(255),x['fire'],s=10,c=c,alpha=.8,label=l)
a.set(xlabel='Slot index   /   254 is the private correction',ylabel='Words per address',ylim=(0,512))
done(f,'04-actuator','Slot minimum from blank = 257. Firing ranges from 80 to 153 on the prescribed chart and from 2 to 252 after reassignment.')
f=start('05','An eight-question controller','A panel result selects a fixed word. The two endpoints in each cell require mutually silent private targets.')
a=ax(f,0,'Masks  /  chronological bits across')
a.grid(False);panel=I['branch']['panel']
a.imshow([[(x>>i)&1 for i in range(9)] for x in panel],cmap=ListedColormap(['#e5efed',teal]),aspect='auto')
a.set(xticks=range(9),yticks=range(8),yticklabels=panel,ylabel='Mask as a decimal integer',xlabel='Input bit')
a=ax(f,1,'Feasible budgets  /  worst case')
a.axvspan(-.2,7.5,color=red,alpha=.08);a.text(3.65,3,'Impossible',ha='center',weight='bold',color=red)
a.scatter([8,9],[4,2],s=110,c=[teal,blue]);a.text(8,4.35,'4 turns',ha='center',weight='bold',color=teal);a.text(9,1.38,'2 turns',ha='center',weight='bold',color=blue)
a.set(xlim=(-.2,10),ylim=(0,5),xticks=range(10),xlabel='Maximum affine questions',ylabel='Minimum worst-case turns')
done(f,'05-controller','All 256 cells have the form {q, q XOR 102}. Only differences 102, 170 and 204 work globally. Nine comparisons distinguish every input.')
f=start('06','The same fair trace can cost less','Reassign only words of equal sign and address. Compare the two separate 527-turn executors at the same chronological phases.')
for j,(X0,c,l) in enumerate([(X,teal,'Prescribed'),(Y,blue,'Reassigned')]):
    a=ax(f,j,l+'  /  first 48 phases');grid(a,X0[:48],shade=c);a.set_ylabel('Raw input bit')
done(f,'06-assignment','Row 0 agrees throughout. On each address 511 of 512 assignments change. The numbers of distinct private labels are 384 and 488.')
f=start('07','Parallel depth of the two constructions','Product depth measures parallel layers with free linear combinations. Ten layers describe one witness. Three is optimal on the right.')
for j,(g,c,l) in enumerate([(G,teal,'258 products  /  prescribed'),(D,blue,'255 products  /  reassigned')]):
    a=ax(f,j,l);hist=Counter(z[-1] for z in g['gates']);bars(a,list(map(str,sorted(hist))),[hist[d]for d in sorted(hist)],c);a.set(xlabel='Multiplication depth',ylabel='Gates')
done(f,'07-depth','Degree eight requires at least three layers. The expression compiler reuses three listener directions on the left and none on the right.')
f=start('08','The extra cost is bounded at every order','M = 2ᵏ⁻¹. The minimum over assignments is M − 1 for k ≥ 3. From eight onward the prescribed excess can only decrease.')
a=ax(f,0,'Exact product costs through nine')
k=np.arange(3,10);m=2**(k-1);v=m-1+np.array([0,0,0,2,2,3,3])
bars(a,list(map(str,k)),v);a.set(xlabel='Number of signs k',ylabel='Prescribed products')
a=ax(f,1,'Excess over the free assignment minimum')
a.step(k,v-m+1,where='post',color=teal);a.scatter(k,v-m+1,c=teal)
for t in [2,3]:a.scatter(range(10,18),[t]*8,facecolors='none',edgecolors=red)
a.text(13.5,2.5,'One of these two values',va='center',ha='center',color=red)
a.set(xticks=range(3,18),yticks=range(4),ylim=(-.25,3.5),xlabel='Signs k   /   open circles give alternatives',ylabel='Auxiliary products')
done(f,'08-orders','At k ≥ 8 an exact rank and partition test decides the value. A drop from three to two would persist at all higher orders.')
pdf.close()
