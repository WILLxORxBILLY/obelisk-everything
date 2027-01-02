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
 'svg.hashsalt':'Obelisk-Event','svg.fonttype':'none','axes.spines.top':False,'axes.spines.right':False})
stamp=datetime(2027,1,2,tzinfo=timezone.utc)
pdf=PdfPages('Plates.pdf',metadata={'CreationDate':stamp,'ModDate':stamp})
def start(n,title,subtitle):
    f=plt.figure(figsize=(14,8.4),facecolor=paper)
    f.text(.048,.936,'OBELISK    /    DECEMBER 21 FORK                                                EVENT 53            •     '+n,fontsize=12,color=teal,weight='bold')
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
D=read('build');P=read('phase');S=read('stationary');H=read('../attach52/twins')['rows'];L=P['lags']
f=start('01','The act can change its own permission','One recipient, two possible grades. The fixed actor hits in both states. Only the second probe sees the change.')
a=axis(f,0,'Positive hit, guarded retry');labels(a,'Resident grade before proposal','Binary answer')
x=np.arange(2)
for i,(r,c,t) in enumerate([([1,1],blue,'Hit'),([0,1],red,'Changed probe'),([1,0],teal,'Admit')]):
 a.bar(x+(i-1)*.24,r,.21,color=c,label=t)
 for j,v in enumerate(r):a.text(j+(i-1)*.24,v+.04,str(v),ha='center')
a.set(ylim=(0,1.43),xticks=x,xticklabels=['2    •    initial','3    •    after hit'],yticks=[0,1]);a.legend(ncol=3,fontsize=10,frameon=False)
a=axis(f,1,'If a different recipient is read');a.axis('off')
for i,(l,r) in enumerate([('Actual grade','Read 2           Read 3'),('2    ·    fresh','admit              miss'),('3    ·    spent','duplicate         hold')]):
 for x,s in [(.03,l),(.47,r)]:a.text(x,.88-i*.18,s,transform=a.transAxes,fontsize=14,weight='bold' if not i else 'normal',color=teal if not i else ink)
a.text(.03,.25,'A missed use and a duplicate are both\\npossible behind a truthful reading of the\\nwrong recipient.'.replace('\\n','\n'),transform=a.transAxes,fontsize=14)
done(f,'01-permission','Latch.obl   /   Actor 1, probe 2, current recipient 2 or 3. Entries are exact decisions, with no observed frequency.')
f=start('02','What continuation has to remember','Independent trees, one epoch. A cut records a completed subset, with all possible orders merged.')
x=np.arange(37)
for i,k in enumerate(['sizes','edges']):
 a=axis(f,i,['2,924,207 distinct cuts','23,986,677 successful transitions'][i])
 a.bar(x,D[k],color=[teal,blue][i]);a.ticklabel_format(style='plain')
 a.set(xticks=np.arange(0,37,6),xlim=(-.8,36.8))
 labels(a,'Completed jobs out of 36',['Cuts','Admitted next jobs summed over cuts'][i])
done(f,'02-cuts','build.json   /   scan.log   •   13 high ideals × 11 low ideals in each of three blocks. The tighter exclusion experiment has 1,588,775 viable cuts.')
f=start('03','At exact renewal the two roles coincide','Proportional lows and Hᵢ = λ/2. The ratio of the second arguments is λ³. The left arguments agree throughout.')
for i,k in enumerate([1,2]):
 a=axis(f,i,['Second operand','Result'][i]);labels(a,'Common scale λ','Radius')
 x=np.linspace(2**(-2/7)+.00001,2**(1/7),600)
 for e,c,name in [([2,4][i],blue,'u'),([5,7][i],red,'next w')]:a.plot(x,x**e/2,c=c,label=name+'   ·   exponent '+str(e))
 a.scatter([1],[.5],color=ink,zorder=4);a.axhline(.125,ls=':',c=steel);a.set(xlim=(0,1.2),ylim=(0,1.08));a.legend(frameon=False,loc='upper left')
done(f,'03-return','Stationary.md   /   Analytic comparison of two calls where both triples are safe. Dotted line · floor 1/8. No propagation noise or controller choice.')
f=start('04','Every cut preserves the crossing, but a pair can break it','Lag 26, counted phases. Left · each isolated permission state. Right · pair of states from the same trial.')
a=axis(f,0,'Distinct permission states at each cut')
a.bar(range(37),[len(set(tuple(h[t])for h in P['paths']['fixed']))for t in range(37)],color=[red if t in(12,15)else teal for t in range(37)])
a.set(xticks=[0,6,12,15,18,24,30,36],ylim=(0,2.3),yticks=[0,1,2])
labels(a,'Successful jobs completed','States across four histories')
a=axis(f,1,'Four equal cells of 128 phases');z=L[26]['z'];assert sum(z)==0
a.bar(range(4),z,color=[blue if v>0 else red for v in z]);a.set(xticks=range(4),xticklabels=['− −','− +','+ −','+ +'],ylim=(-12,12))
labels(a,'Retained signs X, Y','Four-slide signed count')
done(f,'04-memory','phase.json   /   Both margins vanish. The loss on the pair equals 25/4096, giving r² = 38221/50176 instead of 16/21.')
f=start('05','What the controller must supply','Columns give actual job numbers. Each job changes exactly one resident. The policy chooses the actor before a hit.')
for i,(key,plan)in enumerate(D['plans'].items()):
 a=axis(f,i,['Fixed actors · five recipients','Selected actors · four recipients'][i])
 for z,(t,ids) in enumerate(plan):
  a.scatter(ids,[z+1]*len(ids),c=colors[z],s=55,marker='s')
 a.set(xticks=[0,6,12,18,24,30,35],xlim=(-1,36),ylim=(.5,5.5),yticks=range(1,6));labels(a,'Job number','Resident index')
done(f,'05-placement','build.json   /   One charged grade per resident. Distinct actor masks required · 12 fixed and 53 selected. The chart and routing are supplied.')
f=start('06','Rewiring the same two tree shapes','Inventory of 243 matched choices of four low leaves per word. Only 191 fit. All categories count expressions.')
a=axis(f,0,'Which admitted expressions identify the step?')
v=[t for t in S['variants']if not t['bad']]
for i,c in enumerate([False,True]):
 r=[x for x in v if bool(x['wall'])==c]
 a.bar(np.arange(3)+(i-.5)*.36,[len(r),sum(not x['mixed']for x in r),sum(not x['rMixed']for x in r)],.35,color=[teal,red][i],label=['Interior','Touches cap'][i])
a.legend(frameon=False);a.set(xticks=range(3),xticklabels=['Legal','By signed values','By radii'])
labels(a,'Nested criteria','Pairs of words')
a=axis(f,1,'Unique interior solution by signed values')
for i in range(3):
 x=np.arange(12)+(i-1)*.25
 def rad(s):
  z=list(map(Q,s.split(',')));return np.sqrt(float(sum(t*(t-z[j-1])for j,t in enumerate(z))))
 y=[rad(u[i])for u in S['alt']['calls'][:12]]
 a.bar(x,y,.24,color=colors[i],label=['Left','Right','Result'][i])
a.set(xticks=np.arange(12),ylim=(0,1),yticks=[0,.125,.25,.5,.75,1]);a.legend(ncol=3,frameon=False);labels(a,'Job offset in any block','Radius')
done(f,'06-words','stationary.json   /   High and low reassignment is explicit. Testing radii with the high inputs and K requires reaching the cap even for this solution.')
f=start('07','What an exterior record can distinguish','Both implementations separate the same cuts. Each column is a successful job index, independent of elapsed time.')
for i,t in enumerate([12,15]):
 a=axis(f,i,'Cut '+str(t)+' · step differences in the four orders')
 x=np.arange(t-2,t+1)
 for j,h in enumerate(H):
  a.bar(x+(j-1.5)*.2,[h['steps'][k-1]for k in x],.19,color=colors[j],label='Order '+str(j))
 a.set(xticks=x,ylim=(-1.2,1.2),yticks=[-1,0,1]);a.axhline(0,lw=.8,c=ink);a.legend(ncol=2,frameon=False)
 labels(a,'Successful job index (one-based)','Required update')
done(f,'07-orders','attach52/twins.json   /   Identity of the swapped jobs is hidden by their equal ordered operands and results. Zero steps have zero height.')
f=start('08','What the counted crossing can and cannot select','Left · true-scale cone section. Right · continuous equality family at zero bias and constant conditional magnitude.')
a=axis(f,0,'Folded radius and absolute bias')
x=np.linspace(0,1,401)
a.fill_between(x,x,1,color='#e6f2f2');a.plot(x,x,c=steel);a.plot(x,np.sqrt(32/3*(1-np.sqrt(1-3*x*x/16))),c=gold,lw=2,label='Crossing')
a.scatter([6/7,0],[np.sqrt(16/21),np.sqrt(.5)],c=[red,blue],clip_on=False,s=53,zorder=3)
a.set(xlim=(0,1),ylim=(0,1));a.set_aspect(1);a.legend(frameon=False,loc='lower right');labels(a,'d','r')
a=axis(f,1,'Spectral and conditional entropy')
def g(z):
 p=(1+np.sqrt(z))/2
 return -(p*np.log2(p)+(1-p)*np.log2(np.maximum(1-p,1e-99)))
for j,y in enumerate([g(x),g(1-x),g(x)+g(1-x)]):a.plot(x,y,c=[blue,teal,ink][j],label=['Spectral','Conditional','Sum'][j])
a.axvline(.5,c=steel,ls=':');a.set(xlim=(0,1),ylim=(0,2));a.legend(frameon=False);labels(a,'Squared radius','Bits')
done(f,'08-geometry','Red · d = 6/7 and r² = 16/21. Blue · d = 0 and r² = 1/2. The two experiments have different hypotheses. Sources · packet.csv and Geometry.md')
f=start('09','The price of keeping both cuts','Each mark is one nonzero lag in the actual 512 phases. Counts are exact. No independent redraw is assumed.')
for i,k in enumerate(['live','loss']):
 a=axis(f,i,['Cut 15 alone · 68 zero losses','Cuts 12 and 15 · 7 zero losses'][i])
 vals=[float(Q(t[k]))for t in L[1:]]
 assert vals.count(0)==[68,7][i]
 a.scatter(range(1,512),vals,c=[red if j in P['hidden']else teal for j in range(1,512)],s=11,clip_on=False)
 a.set(xticks=[0,128,256,384,511],xlim=(0,511),ylim=(0,.04))
 labels(a,'Lag in phases','Fraction of active defect removed')
done(f,'09-lags','phase.json   /   Red · 61 lags with zero loss at every individual cut and positive loss for the retained pair. Teal · remaining lags.')
pdf.close()
