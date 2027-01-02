"""Passive proof figures. No numerical rank decision."""
from pathlib import Path
import json
import matplotlib as mpl
mpl.use('Agg')
from matplotlib import pyplot as plt
from matplotlib.patches import Patch
import numpy as np
D=Path(__file__).resolve().parent
data=json.loads((D/'stairs.json').read_text())
ink='#142d42';teal='#00786f';red='#be5027';steel='#4868a6';gray='#53697b'
plt.rcParams.update({'font.size':10,'text.color':ink,'axes.spines.top':False,
 'axes.spines.right':False,'axes.edgecolor':'#9dafbc','xtick.color':gray,'ytick.color':gray,
 'axes.labelcolor':gray,'axes.titleweight':'bold','axes.axisbelow':True,'legend.frameon':False,
 'pdf.fonttype':42,'lines.linewidth':2})
fig,((a,b),(c,d))=plt.subplots(2,2,figsize=(12,8.9))
fig.subplots_adjust(left=.082,right=.962,top=.805,bottom=.126,wspace=.28,hspace=.65)
fig.text(.055,.95,'TRACK T    /    PASSIVE ODD RINGS     •     g = 0',weight='bold',color=teal)
fig.text(.055,.887,'Every state is visible. How soon?',weight='bold',fontsize=25)
for axis,label in zip((a,b,c,d),('A   Incompatible boundary supports','B   The last line at nine rings',
                                 'C   Proven maximal growth on odd sizes','D   Where the residue calculation loses rows')):
    axis.set_title(label,loc='left',pad=14)
    axis.grid(axis='y',alpha=.24)
x=np.arange(15)
support=x[x%3==1]
mates=support^1
a.grid(False)
for y,row,color in [(2,support,steel),(1,mates,red),(0,x[x%3!=1],teal)]:
    a.scatter(x,x*0+y,c='#dce5e7',s=82,marker='s')
    a.scatter(row,row*0+y,c=color,s=82,marker='s')
for i in support:a.plot([i,i^1],[2,1],c=gray,lw=1,zorder=-1)
a.set(yticks=[0,1,2],yticklabels=['Required','Mates','Allowed'],ylim=(-.5,2.5),xticks=x,xlabel='Radial index    /    n = 15, d = 3')
a.spines['left'].set_visible(False)
x=np.arange(12);y=np.minimum(9+8*x,90)
b.step(x,y,where='post',c=teal)
b.scatter(x,y,s=20,color=teal)
b.scatter([10,11],[89,90],s=32,color=red,zorder=3)
b.annotate('89 → 90',xy=(10,89),xytext=(6.3,91),arrowprops=dict(arrowstyle='-',color=gray))
b.set(ylabel='Cumulative rank',xlabel='Derivative order',xticks=x,ylim=(0,100))
odd=data[::2]
x=[r['n'] for r in odd]
c.plot(x,x,c='#bdd1d5',lw=1.4)
for z,l,r in [(True,'Prime',teal),(False,'Composite',steel)]:
    u=[t for t in odd if (t['binary']==t['n'])==z]
    c.scatter([i['n'] for i in u],[i['prefix'] for i in u],s=16,color=r,label=l)
c.legend(loc='upper left')
c.set(xlabel='Odd grid size n',ylabel='Last order guaranteed by prefix proof')
d.bar(x,[i['d'] for i in odd],width=1.6,color=steel)
d.set(xlabel='Odd grid size n',ylabel='Binary rank deficit at order n')
fig.text(.052,.045,'A   Unit case, maximal possible support shown.    B   Exact rational certificate.    C   A lower bound on the prefix.    D   Binary losses need not persist over the rationals.',fontsize=9,color=gray)
for ext in ('png','pdf'):fig.savefig(D/('passive.'+ext),dpi=185)
digits=json.loads((D/'reveal_data.json').read_text())
digits.pop('directions')
carries=json.loads((D/'carry.json').read_text())
prep=json.loads((D/'lastbits_data.json').read_text())
residuals=[r for r in json.loads((D/'residual.json').read_text()) if r['eta']]
deep=json.loads((D/'deep.json').read_text())
pulse=json.loads((D/'pulse_data.json').read_text())
tails=json.loads((D/'tail.json').read_text())
early=json.loads((D/'boundary_data.json').read_text())['residues']
(D/'atlas.html').write_text((D/'template.html').read_text().replace('/*DATA*/',json.dumps(data)).replace('/*SIGNALS*/',json.dumps(digits))
    .replace('/*TAIL*/',json.dumps(tails))
    .replace('/*LATE*/',json.dumps(early))
    .replace('/*CARRIES*/',json.dumps([r for r in carries if not data[r['n']-3]['prime']]))
    .replace('/*RESIDUALS*/',json.dumps(residuals+[deep]))
    .replace('/*PULSE*/',json.dumps({k:pulse[k] for k in ('support','through','selected')}))
    .replace('/*PREP25*/',json.dumps({k:prep[k] for k in ('selected','nonzero')}))
    .replace('/*PRIME*/',json.dumps(json.loads((D/'prime_data.json').read_text())['selected'])))

fig,(a,b)=plt.subplots(1,2,figsize=(12,5.9))
fig.subplots_adjust(left=.08,right=.96,bottom=.21,top=.71,wspace=.31)
fig.text(.052,.92,'TRACK T    /    THE PASSIVE STAIRCASE     •     g = 0',weight='bold',color=teal)
fig.text(.052,.806,'The last order and a hidden digit',weight='bold',fontsize=25)
a.set_title('A    Bounds for the full grid',loc='left',pad=15)
for parity,col,name in [(0,steel,'Even n'),(1,teal,'Odd n')]:
    u=[z for z in data if z['n']%2==parity]
    a.scatter([z['n'] for z in u],[z['latest'] for z in u],s=12,color=col,label=name)
a.plot([3,129],[5,131],lw=1.4,c=red,label='Minimum n + 2')
a.legend(loc='upper left')
a.set(xlabel='Ring count n',ylabel='Saturation order',xlim=(0,132),ylim=(0,154))
a.grid(axis='y',alpha=.24)
b.set_title('B    Six bits at order 22 on the 24-ring grid',loc='left',pad=15)
b.set(xticks=range(6),xticklabels=list('123456'),yticks=range(6),yticklabels=[u[1] for u in digits['orders_bins']],xlabel='Preparation direction',ylabel='Bin at derivative order 22')
b.set_xlim(-.5,5.5);b.set_ylim(5.5,-.5)
for i,row in enumerate(digits['rows']):
    for j,v in enumerate(row):
        b.add_patch(plt.Rectangle((j-.48,i-.48),.96,.96,color=teal if v else '#e6edef'))
        b.text(j,i,str(32*v),color='white' if v else gray,ha='center',va='center',weight='bold')
for side in ['left','bottom']:b.spines[side].set_visible(False)
fig.text(.052,.054,'A    Dots show proved upper bounds.    B    Entries modulo 64. All six directions vanish through order 21 and vanish at every order modulo 32.',fontsize=9,color=gray)
for ext in ('png','pdf'):fig.savefig(D/('horizon.'+ext),dpi=185)

fig,(a,b)=plt.subplots(1,2,figsize=(12,5.95))
fig.subplots_adjust(left=.079,right=.96,bottom=.225,top=.706,wspace=.28)
fig.text(.052,.922,'TRACK T    /    THE PASSIVE STAIRCASE     •     g = 0',weight='bold',color=teal)
fig.text(.052,.807,'Every prime reaches the limit',weight='bold',fontsize=25)
a.set_title('A    Exact rank at eleven rings',loc='left',pad=14)
x=np.arange(14);y=np.minimum(11+10*x,132)
a.step(x,y,c=teal,where='post')
a.scatter(x[:-1],y[:-1],s=18,c=teal)
a.scatter([13],[132],s=36,c=red,zorder=4)
a.annotate('131 of 132',xy=(12,131),xytext=(5,133),arrowprops=dict(arrowstyle='-',color=gray))
a.annotate('Last direction',xy=(13,132),xytext=(8.4,69),arrowprops=dict(arrowstyle='-',color=red),color=red)
a.set(xticks=range(14),xlabel='Last derivative order included',ylabel='Independent rows',ylim=(0,148))
a.grid(axis='y',alpha=.24)
b.set_title('B    Proved excess above the minimum n + 2',loc='left',pad=14)
for test,col,name in [(lambda z:z['prime'],teal,'Prime'),(lambda z:not z['prime'] and z['n']%2,steel,'Odd composite'),(lambda z:z['n']%2==0,red,'Even')]:
    u=[z for z in data if test(z)]
    b.scatter([z['n'] for z in u],[z['latest']-z['n']-2 for z in u],s=16,color=col,label=name)
b.set(xlabel='Number of rings',ylabel='Extra orders in upper bound',ylim=(-.65,12.6),xlim=(0,132))
b.legend(ncol=3,fontsize=8.6,loc='upper left',columnspacing=1,handletextpad=.2)
b.grid(axis='y',alpha=.24)
fig.text(.052,.068,'A    Ten independent readings arrive at order 12. One more completes the state at 13.    B    A positive excess leaves the actual delay unresolved.',fontsize=9,color=gray)
for ext in ('png','pdf'):fig.savefig(D/('primes.'+ext),dpi=185)

fig,(a,b)=plt.subplots(1,2,figsize=(12.5,6.1))
fig.subplots_adjust(left=.071,right=.964,bottom=.234,top=.715,wspace=.29)
fig.text(.045,.925,'TRACK T    /    COMPOSITE GRIDS     •     PASSIVE g = 0',weight='bold',color=teal)
fig.text(.045,.813,'Which binary collisions persist?',weight='bold',fontsize=25)
a.set_title('A    Fast deficiency at prime squares',loc='left',pad=15)
d=json.loads((D/'transfer.json').read_text())['prime_squares']
xx=np.arange(len(d))
for i,v in enumerate(d.values()):
    a.vlines(i,0,v,color='#b8c9d0',lw=2)
    a.scatter(i,v,color=red if v else teal,s=66,zorder=3)
a.set(xticks=xx,xticklabels=list(d),xlabel='Prime p    /    ring count n = p²',ylabel='Missing fast directions, η₀',yticks=[0,1,2,3],ylim=(-.25,3.8),xlim=(-.7,len(d)-.3))
a.text(.03,.93,'Green certifies a line. Orange persists up the tower.',transform=a.transAxes,fontsize=9,color=gray)
a.grid(axis='y',alpha=.25)
b.set_title('B    Lifting the full passive record',loc='left',pad=15)
for n,col,sym in [(25,teal,'o'),(64,red,'s'),(105,steel,'^')]:
    r=next(r for r in carries if r['n']==n)
    v=n*(n+1)-r['unit_path_pivots']-np.cumsum(r['additional_pivots_by_valuation'])
    assert v[-1]==1 and min(v[:-1])>1
    x=np.arange(1,len(v)+1)
    b.step(x,v,where='post',color=col,lw=1.8,label='n = '+str(n))
    b.scatter(x,v,marker=sym,color=col,s=17,zorder=3)
b.set_yscale('log')
b.set(xticks=range(1,20,2),xlabel='Precision in bits    /    orders 0 to n + 1',ylabel='Surviving binary dimension',ylim=(.78,550),xlim=(.6,19.5),yticks=[1,3,10,30,100,300],yticklabels=['1','3','10','30','100','300'])
b.minorticks_off()
b.grid(axis='y',alpha=.25)
b.legend(loc='upper right')
fig.text(.045,.088,'A    Positive fast deficiency leaves rational rank undecided.     B    Each curve stops at one surviving direction, proving the rational line.',fontsize=9.5,color=gray)
fig.text(.045,.049,'The two panels use different lattices. Precision here refers to exact divisibility by powers of two. Real noise requires a separate analysis.',fontsize=9.5,color=gray)
for ext in ('png','pdf'):fig.savefig(D/('composites.'+ext),dpi=185)

fig,(a,b)=plt.subplots(1,2,figsize=(12.4,5.8),gridspec_kw={'width_ratios':[1,1.3]})
fig.subplots_adjust(left=.065,right=.955,bottom=.26,top=.69,wspace=.28)
fig.text(.05,.924,'TRACK T    /    PASSIVE ODD RINGS     •     g = 0',weight='bold',color=teal)
fig.text(.05,.802,'How the last columns become visible',weight='bold',fontsize=25)
a.set_title('A    Four independent rows at 243 rings',loc='left',pad=18)
a.set(xlim=(-.5,4.5),ylim=(3.5,-.5),yticks=[],xticks=range(5),xticklabels=['Fast 1','Fast 2','Fast 3','Fast 4','Slow'])
for i,row in enumerate(deep['matrix']):
    for j,v in enumerate(row):
        c=teal if j<4 else red
        a.add_patch(plt.Rectangle((j-.47,i-.46),.94,.92,color=c if v%2 else '#e6edef'))
        a.text(j,i,str(v%2),color='white' if v%2 else gray,ha='center',va='center',weight='bold',fontsize=15)
b.set_title('B    Three prepared differences at 27 rings',loc='left',pad=18)
b.set(xlim=(-.5,26.5),ylim=(2.5,-.5),yticks=[0,1,2],ylabel='Derivative order',xticks=[0,1,6,7,12,18,24,25,26],xlabel='Pooled sensor bin')
for i,val in enumerate(pulse['selected'][7]):
    for j in range(27):
        c=teal if j in pulse['support'] and val else '#e6edef'
        b.add_patch(plt.Rectangle((j-.45,i-.47),.9,.94,color=c))
for ax in (a,b):
    for side in ('left','bottom'):ax.spines[side].set_visible(False)
    ax.tick_params(length=0,pad=7)
fig.text(.05,.103,'A    Normalized residual modulo two. The first four columns give a unit minor, certifying rank 59,291 of 59,292 through order 244.',fontsize=10,color=gray)
fig.text(.05,.057,'B    Preparation 111. Teal shows 2048 modulo 4096. All later rows through order 29 vanish. These are arithmetic tests in different coordinates.',fontsize=10,color=gray)
for ext in ('png','pdf'):fig.savefig(D/('residual.'+ext),dpi=185)

fig,(a,b)=plt.subplots(1,2,figsize=(12.5,6.05))
fig.subplots_adjust(left=.072,right=.96,bottom=.235,top=.686,wspace=.29)
fig.text(.05,.921,'TRACK T    /    PASSIVE ODD RINGS     •     g = 0',weight='bold',color=teal)
fig.text(.05,.804,'Precision and the last missing direction',weight='bold',fontsize=24)
a.set_title('A    A single early comparison at 33 rings',loc='left',pad=17)
a.set(xlim=(-.5,3.5),ylim=(3.5,-.5),xticks=range(4),yticks=range(4),xlabel='Late coordinate v',ylabel='Late coordinate u')
a.tick_params(length=0,pad=7)
for side in ('left','bottom'):a.spines[side].set_visible(False)
for j,x in enumerate(early[4]):
    u,v=divmod(j,4)
    a.add_patch(plt.Rectangle((v-.482,u-.466),.964,.932,color=teal if v<2 else steel))
    a.text(v,u,str(x),weight='bold',color='white',fontsize=14,ha='center',va='center')
b.set_title('B    Complete passive record at 129 rings',loc='left',pad=17)
xx=np.arange(7,15)
floor=129//(2**(xx-4))
exact=np.array([sum(x>=j for x in tails['129']) for j in xx])
b.bar(xx,floor,width=.65,color=teal,label='Mandatory cuts')
b.bar(xx,exact-floor,bottom=floor,width=.65,color=red,label='Additional direction')
for x,y in zip(xx,exact):b.text(x,y+.25,str(y),weight='bold',ha='center')
b.set(xlabel='Binary digits retained',ylabel='Surviving directions',xticks=xx,yticks=[0,4,8,12,16],ylim=(0,18.4))
b.legend(frameon=False)
b.grid(axis='y',alpha=.25)
fig.text(.05,.088,'A    Order two, bin 5. Entries are 376u + 32v modulo 128 after division by 2¹⁵. Reducing modulo 64 pairs columns two steps apart.',fontsize=9.6,color=gray)
fig.text(.05,.05,'B    The ordinary input lattice loses information at finite precision. The rational kernel at order 130 is a line.',fontsize=9.6,color=gray)
for ext in ('png','pdf'):fig.savefig(D/('boundary.'+ext),dpi=185)
