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
 'svg.hashsalt':'Obelisk-Contact','svg.fonttype':'none','axes.spines.top':False,'axes.spines.right':False})
stamp=datetime(2027,1,2,tzinfo=timezone.utc)
pdf=PdfPages('Plates.pdf',metadata={'CreationDate':stamp,'ModDate':stamp})
def start(n,title,subtitle):
    f=plt.figure(figsize=(14,8.4),facecolor=paper)
    f.text(.048,.936,'OBELISK    /    DECEMBER 21 FORK                                          CONTACT 51            •     '+n,fontsize=12,color=teal,weight='bold')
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
S=read('schedule');W=read('wires');M=read('monitor');F=read('family');R=read('return');P=read('phase')
x=np.arange(37);rows=S['by_completed']
f=start('01','When equal results share a receiver','First 36 nominal hits. Each row is a complete class of two producers. Numbers identify real gates in postorder.')
for i in range(2):
 a=axis(f,i,['As specified','All six sources exchanged'][i])
 a.set_axis_off();a.set(xlim=(0,1),ylim=(-.55,5.65))
 for j,(k,l) in enumerate(W['pairs']):
  y=5-j
  for t,g in enumerate((k,l)):
   yy=y+.195*(1-2*t);rr=y+.195*(1-2*(t^i))
   a.text(.43,yy,str(g)+'   '+','.join(W['gates'][g]['args']),ha='right',va='center',fontsize=12)
   a.text(.8,rr,'to '+str(W['rows'][i*63]['parents'][j][t]),va='center',fontsize=12)
   a.plot([.46,.77],[yy,rr],c=[teal,blue][t],lw=2,marker='o',ms=4)
  if y:a.axhline(y-.5,color='#d9e0e2',lw=.65)
done(f,'01-sources','A, B, C are the high axes and a, b, c their halves. Every consumer receives exactly the same ordered signed operands in both histories. Source · wires.json')
f=start('02','A veto made from the original turns','Each column shows one committed X update. The forward read is a single comparison with p3 at the boundary.')
a=axis(f,0,'A cycle with six boundary grades')
for j,m in enumerate(M['states']):
 for t,v in enumerate(m['forward']):
  a.text(j,5-t,str(v),ha='center',va='center',size=13,color=red if j==2 and t==0 else ink)
 a.text(j,-1.25,str(m['test']),ha='center',size=15,color=teal if j!=2 else red,weight='bold')
a.set(xticks=range(6),yticks=range(-1,6),yticklabels=['Veto','p7','p5','p2','p1','p0','Start'],xlim=(-.55,5.55),ylim=(-1.7,5.6),xlabel='Residue before X')
a=axis(f,1,'Locally available X proposals')
for w in M['witness']:
 i,j=w['a'],w['b'];a.add_patch(Rectangle((i-.5,j-.5),1,1,facecolor=red if w['veto24'] else teal,ec=paper,lw=2))
 a.text(i,j,'Veto' if w['veto24']else 'Allow',ha='center',va='center',color='white',weight='bold')
a.set(xlim=(-.5,2.5),ylim=(-.5,3.5),xticks=range(3),yticks=range(4));a.set_aspect(1);a.grid(False);labels(a,'Committed X','Committed U')
done(f,'02-veto','The veto reads the start grade. Reverse the five actors for U. Three X and three U restore the start in any complete order. Source · monitor.json')
f=start('03','Safety alone leaves eight deadlocks','Distinct cuts grouped by completed products. Duplicate histories reaching one cut are counted once.')
for i,key in enumerate(['viable','trap_entries']):
 a=axis(f,i,['Cuts with a completion','Steps entering the trap for the first time'][i])
 if not i:a.bar(x,[r['cuts']-r[key] for r in rows],bottom=[r[key]for r in rows],color=red,label='Doomed')
 a.bar(x,[r[key]for r in rows],color=red if i else teal,label='Viable')
 if not i:a.legend(frameon=False)
 a.set(xticks=range(0,37,6),xlim=(-1,37));labels(a,'Hits completed before the decision',['Cuts','Steps'][i])
done(f,'03-progress','Counts from all 1,596,775 reachable cuts under local exclusion. The cycle guard removes 24,000 entry edges and all 8,000 doomed cuts. Source · schedule.json')
f=start('04','A whole replacement can leave the same stock','Exact signed products, with a common allowed startup error in 36 final-tree contacts. No gain variation afterward.')
a=axis(f,0,'Radii at the renewal cuts')
t=np.arange(8);h=np.array([float(Q(u['h']))for u in R['walks']]+[1])
for j,y in enumerate([2**((h-3)/2),2**((h-5)/2)]):a.scatter(t,y,color=[teal,blue][j],label=['High','Low'][j],s=48)
a.axhline(.125,c=red,ls='--',label='Floor');a.legend(frameon=False,ncol=3);a.set(xticks=t,ylim=(0,1));labels(a,'Generation','Radius / cap')
a=axis(f,1,'Earlier consecutive equality is excluded')
for j,k in enumerate(['gap','allow']):
 vals=[float(Q(r[k][0]if not j else r[k]))for r in R['bounds'][:6]]
 a.bar(t[:6]+.17*(2*j-1),vals,width=.34,color=[teal,red][j],label=['Required gap','Error budget'][j])
a.legend(frameon=False);a.set(xticks=t[:6],ylim=(0,1));labels(a,'Earlier cut in a consecutive pair','Log base √2, modulo two')
done(f,'04-stationary','The gap uses the lower endpoint of a rational enclosure. At cut 6 the high radius is 1/2 and low radius 1/4. This is a possible path. Source · return.json')
f=start('05','Successful replies can hide a shrinking product','Same tree in both runs. Compare constant opposite log errors of magnitude 1/10,000,000 at every new hit.')
a=axis(f,0,'Log separation after t replacements')
t=np.arange(10)
a.bar(t,2e-7*(7**t-1),color=[teal]*9+[red]);a.axhline(6,color=red,ls='--',label='Entire detection window');a.axhline(2.07,color=blue,ls=':',label='High invariant width')
a.set(xticks=t,ylim=(0,9));a.legend(frameon=False);labels(a,'t · completed generations','Log base √2')
a=axis(f,1,'Prior programs meeting at one packet')
x=[r['t']for r in R['packing']];y=[r['bits']for r in R['packing']]
a.bar(x,y,color=blue);a.set(xticks=[1,4,7,10,13,16,19,22],ylim=(0,45));labels(a,'Generations with exact post-startup gains','Lower bound on retained bits')
done(f,'05-feedback','Right · ceiling of log₂ of the number of odd target seeds. Zero when fewer than two targets lie inside the allowed startup interval. Source · return51.py')
f=start('06','What a hidden use costs','The earlier operand may supply a result for one extra addition. All product calculations still execute. One walk has 499,998 optional handoffs.')
for i,k in enumerate(['historyBits','flagBits']):
 a=axis(f,i,['Full history on any later demand','Closed reversible all-fresh flag'][i])
 y=[b[k]for b in R['bills']]
 b=a.bar([1,3,6],y,color=[teal,blue,steel]);a.bar_label(b,labels=[f'{z:,}'for z in y],padding=5)
 a.set(xticks=[1,3,6],ylim=(0,1.19*max(y)));a.ticklabel_format(style='plain',axis='y');labels(a,'Walks · 3 per frame','Bits')
done(f,'06-custody','Different scales. History counts independent no-adjacent strings. Flag size assumes per-symbol permutations. Both require actual evidence at the switch. Source · return.json')
f=start('07','The same reusable record costs the two signs differently','At each active name the least successor-stable refinement has q classes. Count the 512 phases equally within the name.')
for i,k in enumerate(['original','four_slide']):
 a=axis(f,i,['Original bit','Four-slide sign'][i])
 y=[float(Q(z['loss']))for z in P['stats'][k]]
 a.bar(np.arange(10),y,color=teal if not i else blue);a.set(ylim=(0,1.08),xticks=range(10),xticklabels=[str(2**j) for j in range(10)])
 labels(a,'q · categorical divisors of 512','Active defect removed')
 a.text(.04,.89,['First positive at 64  ·  5/64','First positive at 2  ·  25/4096'][i],transform=a.transAxes,color=ink)
done(f,'07-phase','The order-to-phase connection is an explicit intervention. Nominal orders can differ at the first committed class and end at the same grade. Source · phase.json')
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
pdf.close()
