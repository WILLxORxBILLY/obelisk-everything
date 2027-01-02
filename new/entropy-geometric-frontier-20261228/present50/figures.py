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
 'svg.hashsalt':'Obelisk-Return','svg.fonttype':'none','axes.spines.top':False,'axes.spines.right':False})
stamp=datetime(2027,1,2,tzinfo=timezone.utc)
pdf=PdfPages('Plates.pdf',metadata={'CreationDate':stamp,'ModDate':stamp})
def start(n,title,subtitle):
    f=plt.figure(figsize=(14,8.4),facecolor=paper)
    f.text(.048,.936,'OBELISK    /    DECEMBER 21 FORK                                          CLOSURE 50            •     '+n,fontsize=12,color=teal,weight='bold')
    f.text(.047,.861,title,fontsize=24,weight='bold')
    f.text(.048,.81,subtitle,fontsize=12,color=steel)
    return f
def done(f,name,foot):
    f.text(.05,.042,foot,fontsize=10.5,color=steel)
    f.canvas.draw()
    for z in f.findobj(mpl.text.Text):
        if not z.get_visible() or not z.get_text() or z not in f.texts:continue
        lo,_,hi,top=z.get_window_extent().extents
        assert lo>=0 and hi<=f.bbox.width and top<=f.bbox.height,(name,z.get_text())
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
def read(x):return json.load(open('../'+x+'.json'))
D=read('diamond');W=read('walk');P=read('filter');O=read('opening');C=read('logic')
rad=lambda v:float(Q(v))**.5
f=start('01','The six phases work without a permanent operand','Nominal first regeneration from the original six inputs. Each request uses its own measured branch. One unit of radius is the cap.')
a=axis(f,0,'Right references produced by K')
for i,k in enumerate(['high2','low2']):
 y=[rad(z[k])for z in D['stock']];a.bar(np.arange(6)+.18*(2*i-1),y,.34,color=[teal,blue][i],label=['High','Low'][i])
a.axhline(.125,c=red,ls='--');a.set(ylim=(0,1.01),xticks=range(6));labels(a,'Phase of the right operand','Radius');a.legend(frameon=False,ncol=2,loc='upper right')
a=axis(f,1,'All 30 matching requests')
for phase in range(6):
 R=[z for z in D['requests'] if z['left']==phase and z['results'][-1][-1]]
 for k in [1,2]:
  T=[z for z in R if len(z['results'])==k]
  a.scatter([phase+.16*(rad(z['sq'])-.5) for z in T],[rad(z['results'][-1][1]) for z in T],color=[teal,blue][k-1],marker=['o','^'][k-1])
a.axhline(.125,c=red,ls='--');a.set(ylim=(0,1.01),xticks=range(6),xlim=(-.45,5.45));labels(a,'Left phase + 0.16 × (input radius − 0.5)','Output radius')
done(f,'01-service','diamond.json    /    Circle = first fit, triangle = second fit. The dashed line is 1/8. Each of the other 150 requests refused twice.')
f=start('02','Which observable radius can represent the counted fold?','The same named axial query is held fixed. The right plot measures aggregate transverse length in units of one historical name.')
a=axis(f,0,'Permitted transverse component')
x=np.linspace(0,1,501);a.fill_between(x,0,np.sqrt(1-x*x),color='#dce8f8',label='Full ball');a.fill_between(x,0,1-x,color='#abd8cc',label='Signed finite mixtures')
a.scatter([6/7],[np.sqrt(4/147)],color=red,zorder=4);a.annotate('Counted',(6/7,np.sqrt(4/147)),(.64,.42),arrowprops=dict(arrowstyle='-',color=red))
a.set(xlim=(0,1),ylim=(0,1),aspect='equal');labels(a,'Absolute axial mean','Transverse length');a.legend(frameon=False,loc='lower left')
a=axis(f,1,'Sharp threshold for coarsening')
k=np.arange(25);a.plot(k,8+.84*k+17/.84,'.',c=blue,label='Upper certificate, K ≤ 24')
a.axhline(np.sqrt(2352),c=red,label='Required  √2352')
a.scatter([0,25],[8,26+16*np.sqrt(2)],c=teal,label='Attained capacities',zorder=4)
a.set(xlim=(-.6,26),ylim=(0,52));labels(a,'Names lost to mergers, K','Transverse capacity × 294');a.legend(frameon=False,loc='lower right',fontsize=10)
done(f,'02-attachment','joint.json · Face.md    /    At K = 24 the squared upper certificate falls short by 2,652,719 / 275,625. At K = 25 the construction gives 26 + 16√2.')
f=start('03','Two public comparisons can preserve the centre','Every bar uses the 512-phase order at one active name. All eight active names repeat these totals. The six-bit mask is an integer index.')
a=axis(f,0,'Signed character sum, target mask 51')
a.bar(range(64),P['Z'],color=[red if k<0 else teal for k in P['Z']]);a.axhline(0,c=ink,lw=.8)
a.set(xticks=[0,10,20,30,40,51,63],xlim=(-1,64),ylim=(-70,540));labels(a,'Additional mask','Signed count')
a=axis(f,1,'Which first XOR address can be public?')
Y=[float(Q(z[-1]))*1024 for z in P['tap']];a.bar(range(6),Y,color=blue);a.scatter([2],[0],c=teal,zorder=4)
for i,v in enumerate(Y):a.text(i,v+.48,str(int(v)),ha='center')
a.set(xticks=range(6),xticklabels=['0,4','0,6','0,10','4,6','4,10','6,10'],ylim=(0,16));labels(a,'First pair of lags, in phases','Active loss × 1024')
done(f,'03-filter','filter.json    /    Nonzero masks in the even set 2 through 30, plus mask 51, forbid a third independent reply on any balanced path.')
f=start('04','A more private opening can expose more individuals','All 135 nonzero singular grades. Each path includes the ordered actors and answers. The right panel prices a separate public controller.')
a=axis(f,0,'Number of grades by final ambiguity')
for i,(k,n) in enumerate([('singles8','Fewest singletons'),('singles7','Seven reads'),('entropy','Most entropy')]):
 counts=[sum(j==len(l) for l in O[k]['leaves'].values())*j for j in range(1,8)]
 a.bar(np.arange(1,8)+(i-1)*.255,counts,.25,label=n,color=colors[i])
a.legend(frameon=False,fontsize=10);labels(a,'Grades still possible on this path','Number of input grades');a.set(ylim=(0,101))
a=axis(f,1,'Public orientation cost')
for p,q,v in [(9,64,1920),(65,134,270),(135,269,2),(270,300,1)]:
 a.hlines(v,p,q,color=blue,lw=3);a.text((p+q)/2,v+80,str(v),ha='center')
a.set(xlim=(0,305),ylim=(-10,2200),xticks=[0,65,135,200,270]);labels(a,'Available private labels','Required public states')
done(f,'04-custody','opening.json · Budget.md    /    Nine private labels minimum. The public cost remains one beyond 270. Final two levels differ by less than a plot pixel.')
f=start('05','How many refusals buy a replacement?','Exact cap walks for the measured startup and five boundary inputs. The final five are stress cases, with gains specified in walk.json.')
a=axis(f,0,'Work for one six-expression stock')
i=np.arange(6);h=np.array([z['writes'] for z in W]);t=np.array([z['calls']for z in W])
a.bar(i,h/1e6,color=teal,label='Hit');a.bar(i,(t-h)/1e6,bottom=h/1e6,color=gold,label='Refusal')
a.set(xticks=i,xticklabels=[w['key']for w in W],ylim=(0,4.2));a.tick_params(axis='x',labelrotation=25,labelsize=9);a.legend(frameon=False,loc='upper left');a.set_ylabel('Million product attempts')
a=axis(f,1,'All successful walk radii including intermediates')
for j,w in enumerate(W):
 l,u=[2**(int(w[k])/2e24) for k in ['lo','hi']];a.vlines(j,l,u,color=blue);a.scatter([j,j],[l,u],color=blue)
a.axhline(.125,color=red,ls='--');a.set(xticks=i,xticklabels=[w['key']for w in W],ylim=(0,1.04));a.tick_params(axis='x',labelrotation=25,labelsize=9);a.set_ylabel('Radius, outer wall = 1')
done(f,'05-walk','walk.json    /    Segments span observed minimum to maximum, not statistical intervals. Worst-case bound 8,000,084 attempts. Exponent error ≤ 2,500,001 × 10⁻²⁴.')
f=start('06','An actual four-slide truth column under storage loss','Input 0111 at lags 0, 4, 6, 10. All open candidates get an opportunity each sweep. One sweep multiplies every stored radius by .997.')
a=axis(f,0,'Envelope of all retained operands')
s=C['path']['pulse'];x=np.arange(1,len(s)+1)
a.plot(x,[np.sqrt(int(t[-2])/2**160)for t in s],c=teal,lw=1);a.fill_between(x,*[[np.sqrt(int(t[j])/2**160)for t in s]for j in (-2,-1)],color='#b4dbd1')
a.axhline(.125,color=red,ls='--');a.set(xlim=(0,len(s)),ylim=(0,1.03));labels(a,'Sweep number','Radius including old inputs')
a=axis(f,1,'Attempts and filled output slots')
for j,k,c in [(2,'Attempts',ink),(3,'Wrong phase',blue),(4,'Overflow',gold),(6,'Filled slots',teal)]:
 a.step(x,[r[j]for r in s],label=k,c=c,lw=1.4)
a.legend(frameon=False,ncol=2,fontsize=10);a.set(xlim=(0,len(s)),ylim=(0,68));labels(a,'Sweep number','Number in this sweep')
done(f,'06-sweeps','logic.json    /    Exact shifted-interval decisions. The shaded range covers the occupied slots at each cut. The two upkeep layers are included.')
f=start('07','Three geometric questions, three different readings','Historical cone chart on an equal scale. The horizontal coordinate is absolute bias. The vertical coordinate is the unfolded radius.')
a=axis(f,0,'The actual counted and conditional points')
x=np.arange(401)/400
a.fill_between(x,x,1,color='#e5efed');a.plot(x,x,color=steel);a.plot(x,np.ones_like(x),color=steel)
goldr=np.sqrt(32/3*(1-np.sqrt(1-3*x*x/16)));a.plot(x[goldr<=1],goldr[goldr<=1],color=gold,lw=1.7)
for u,v,tag,col,dx,dy in [(6/7,np.sqrt(16/21),'Counted',red,-.23,-.015),(0,2**-.5,'Sum peak',blue,.04,-.02),(0,1,'Active name',teal,.04,-.07),(6/7,6/7,'Winner kept',teal,-.08,-.13)]:
 a.scatter(u,v,color=col,zorder=4);a.text(u+dx,v+dy,tag,color=col)
a.set(xlim=(-.04,1.04),ylim=(-.04,1.04),aspect='equal');labels(a,'Absolute bias','Radius')
a=axis(f,1,'Entropy of a balanced-magnitude refinement')
def entropy(x):
 p=(1+x)/2
 return -(p*np.log2(p)+(1-p)*np.log2(np.maximum(1-p,1e-300)))
a.plot(x,entropy(np.sqrt(x)),color=blue,label='Spectral')
a.plot(x,entropy(np.sqrt(1-x)),color=teal,label='Conditional')
a.plot(x,entropy(np.sqrt(x))+entropy(np.sqrt(1-x)),color=ink,label='Sum')
a.scatter(.5,2*entropy(np.sqrt(.5)),color=red,zorder=5)
a.set(xlim=(0,1),ylim=(0,2));a.legend(frameon=False,ncol=2,loc='upper center');labels(a,'Squared radius at zero bias','Bits')
done(f,'07-cone','Historical chart · Geometry.md    /    Gold is the small root of 4k²(r² − d²) = r⁴ inside the cell. Right panel assumes constant absolute local bias.')
f=start('08','Dependencies of the three conclusions','Each arrow is a proof dependency. Boxes identify assumptions, operations or outputs. Position indicates logical order only.')
a=f.add_axes([.03,.093,.94,.66]);a.set(xlim=(0,1),ylim=(0,1));a.axis('off')
for j,col in enumerate([['Six unit inputs\nK, cap, custody','Seven leaves\ntwo scales','Cap outcomes\n+ integer counts','Two frames +\nreturning pairs','Moving service\n0 permanent'],['Phases + charge\nordered section','Exclusive\ncomparison','Actual winning\naddress','512 phase counts\n+ mask 51','Balanced linear\ndepth ≤ 2'],['Ten cases\ntwo blocks','Signed lift\n4,320 projectors','Axis 231\nfinite hull','Same d, U\nfrom F09','Finite gap U/4\n25 in full ball*']]):
 y=.835-j*.333
 for i,t in enumerate(col):
  x=.102+.199*i
  a.add_patch(Rectangle((x-.085,y-.081),.17,.162,color=['#deeDE8','#e5ebf5','#f5e8dc'][j]))
  a.text(x,y,t,ha='center',va='center',fontsize=12)
  if i:a.annotate('',(x-.085,y),(x-.114,y),arrowprops={'arrowstyle':'->','color':steel})
a.annotate('',(.699,.25),(.699,.42),arrowprops={'arrowstyle':'->','color':steel})
done(f,'08-map','* 25 lost name distinctions copy the old numerical radius with supplied continuum preparation. Recomputing F09 after merging gives a different U.')
pdf.close()
