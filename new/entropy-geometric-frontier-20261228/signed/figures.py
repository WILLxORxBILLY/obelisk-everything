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
D=json.loads(Path('source.json').read_text())
rows=D["rows"]
ink='#112d40';steel='#47637a';paper='#fffefa';teal='#007468';red='#b84228';blue='#3968b0';gold='#925d08'
colors=[teal,blue,red,gold,'#85539a','#534899',steel]
mpl.rcParams.update({'font.family':'DejaVu Sans','font.size':11,'axes.edgecolor':'#bccbd0',
 'axes.labelcolor':steel,'xtick.color':steel,'ytick.color':steel,'text.color':ink,
 'svg.hashsalt':'Obelisk-294','svg.fonttype':'none','axes.spines.top':False,'axes.spines.right':False})
stamp=datetime(2026,12,30,tzinfo=timezone.utc)
pdf=PdfPages('Plates.pdf',metadata={'CreationDate':stamp,'ModDate':stamp})
def start(n,title,subtitle):
    f=plt.figure(figsize=(14,8.4),facecolor=paper)
    f.text(.048,.936,'OBELISK    /    DECEMBER 21 FORK                                          SIGNED RETURN           •     '+n,fontsize=12,color=teal,weight='bold')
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
def num(q):return float(Q(q))
def grid(a,title):
    a.set_facecolor(paper);a.set_title(title,loc='left',weight='bold',fontsize=13,pad=12)
    a.grid(color='#d9e4e4',lw=.6);a.set_axisbelow(True)
def pair(x,y):
    a,b=[f.add_axes([i,.244,.385,.47]) for i in (.09,.57)]
    for ax,title in zip((a,b),(x,y)):grid(ax,title)
    return a,b
def key(ax,n=2):
    ax.legend(ncol=n,frameon=False,bbox_to_anchor=(0,-.20),loc='upper left',fontsize=10)
def textbank(x,ss):
    for i,t in enumerate(ss):
        f.text(x,.707-.071*i,t,fontsize=12.2,color=teal if i in (0,4,7) else ink,weight='bold' if i in (0,4) else 'normal')
u,t,q,w,k,lo,hi=np.array(D['curve']).T
f=start('01','Where the signed answer can hide','Uniform names • 269 positive flats, 17 negative flats and 8 active addresses. The radius in the right plot is measured in Walsh coordinates.')
a,b=pair('The original cell at fixed azimuth','A circular slice of the crossing sphere')
r=np.linspace(0,1,500)
a.fill_between(r,1-r,1,color='#e4efeb')
a.plot(r,1-r,color=steel);a.axvline(1,color=ink)
a.plot(r,1-r*np.sqrt(1-3*r*r/64),c=red,lw=2,label='64U = 3r⁴')
a.scatter([0,1/np.sqrt(2),1],[1,1,1],marker='D',s=48,c=[ink,teal,ink])
a.text(.03,.936,'Spectral peak',fontsize=9)
a.text(.94,.932,'Conditional peak',ha='right',fontsize=9)
a.text(.61,.11,'Cone',rotation=-35,color=steel)
a.text(.46,1.037,'Axial maximum along the top',fontsize=10)
a.text(.40,.57,'Equilibrium circle',color=teal,fontsize=10)
a.annotate('',(.707,1),(.61,.61),arrowprops=dict(arrowstyle='->',color=teal))
a.scatter(np.sqrt(t),1-(6/7+4*u/147),s=17,c=teal,zorder=4,label='Uniform section')
a.set(xlim=(-.04,1.06),ylim=(-.03,1.106),xlabel='Radius r',ylabel='Height h = 1 − d')
key(a)
v=np.sqrt(np.maximum(0,q-u*u))
b.fill_between(u,-v,v,color='#f0f4f1')
for c in np.linspace(-1,1,13):
    b.plot(u,c*v,lw=1,color='#90bcb6')
for j in range(0,361,30):b.plot([u[j]]*2,[-v[j],v[j]],c='#659f98',lw=1)
b.plot(u,v,c=teal);b.plot(u,-v,c=teal)
b.scatter([u[0],0],[0,0],color=ink,s=32,zorder=3)
b.text(-.129,.008,'β',weight='bold')
b.text(-.004,.009,'Counted',ha='right',weight='bold')
b.text(-.065,.008,'Each interior latitude',ha='center',bbox=dict(fc=paper,ec='none',pad=4))
b.text(-.065,-.008,'is a six-sphere',ha='center',bbox=dict(fc=paper,ec='none',pad=4))
b.set(xlabel='Active mean u',ylabel='One projected Walsh coefficient')
f.text(.57,.113,'The equal-depth sphere and cylinder walls share area dθ dd.',fontsize=10.6,color=steel)
done(f,'01-sphere','The upper disk belongs to the closure. The scalar crossing fixes the length of the contrast vector at each u and leaves its direction free.')

f=start('02','What a name label contributes','The rational pair at depth 62894/73633 has the same entropy, spectrum and every unlabelled moment. Only one signed coefficient separates it.')
a,b=pair('Conditional means at the eight addresses','Raw orders of the signed probes')
x=np.arange(8)
for i,(c,vv) in enumerate(zip([teal,blue],rows[-2:])):
    a.bar(x+(i-.5)*.36,[num(y) for y in vv['m']],.36,color=c,label=['Preparation A','Preparation B'][i])
    b.bar(x+(i-.5)*.36,[num(y) for y in vv['walsh']],.36,color=c)
for ax,s in ((a,'Address, starting at 286'),(b,'Mask, in bit order')):
    ax.axhline(0,color=ink,lw=1);ax.set_xticks(x,[format(i,'03b') for i in x]);ax.set_xlabel(s)
for j in x:b.text(j,.052,str(12-3*int(j).bit_count()),ha='center',color=red if j==1 else steel,weight='bold')
b.set_ylim(-.124,.066)
b.text(3.8,-.055,'Order-nine difference',ha='center',color=red,weight='bold')
b.text(3.8,-.072,'597 / 10519',ha='center',color=red)
key(a)
f.text(.57,.117,'An address-controlled turn lowers the read to three leaves.',fontsize=10.7,color=teal)
done(f,'02-probes','Raw products are passive marginal readings. The controlled experiment also requires a supplied address, dispatch and a hidden-leaf turn.')

f=start('03','Recovering the literal plane','The flat cost counts previously forced positive names contributing to a mixed output. The observation changes. The input law stays fixed.')
a,b=pair('Hidden diagonal discrepancy at fixed u','Positive flat mass needed for a new record')
a.fill_between(u,lo,hi,color=blue)
a.plot(u,(lo+hi)/2,c=teal)
a.axhline(6/7,c=steel,ls=':')
a.text(-.128,.875,'Counted gap   6/7',color=steel)
a.set(xlabel='Active mean u',ylabel='d − E[mδ] / U')
i=a.inset_axes([.51,.61,.445,.32])
i.fill_between(u,0,(hi-lo)*10000,color=blue)
i.set_xticks([]);i.tick_params(labelsize=8)
i.set_title('Gap width × 10⁴',loc='left',fontsize=9,pad=3)
b.plot(u,k,lw=2,c=teal)
b.axhline(24,ls='--',c=steel)
b.scatter([0,0],[24,25],c=[teal,red],s=60,zorder=3)
b.text(-.122,24.94,'25   •   deterministic at counted',color=red,weight='bold')
b.text(-.122,24.22,'24   •   arbitrary splitting',color=teal,weight='bold')
b.set(xlabel='Active mean u',ylabel='Positive names or equivalent mass',ylim=(23.1,25.21))
f.text(.09,.116,'The blue interval comes from the exact third moment bounds.',fontsize=10.7,color=steel)
f.text(.57,.116,'24 at counted requires 13 to divide the uniform auxiliary size.',fontsize=10.7,color=steel)
done(f,'03-repair','One raw unit is 1 / 150528. The deterministic construction uses two mixed bins (9248, 578) and (5600, 525) in positive and negative units.')

f=start('04','A rotation is a test of the operator','One conditional block • the first two lags of a stationary binary trace obey 2|c₁| ≤ 1 + c₂. The signed rotation has c₂ = 2c₁² − 1.')
a,b=pair('Possible stationary binary correlations','Sharp two-lag error on the active section')
x=np.linspace(-1,1,400)
a.fill_between(x,2*np.abs(x)-1,1,color='#dcece7')
a.plot(x,2*np.abs(x)-1,c=teal,lw=1.6,label='Binary boundary')
a.plot(x,2*x*x-1,c=red,lw=2,label='Operator')
a.set(xlabel='First lag',ylabel='Second lag')
a.text(-.49,.55,'Stationary binary region',color=teal,weight='bold')
key(a)
x=np.linspace(0,.253,300)
b.plot(x,2*x*(1-x)/3,c=red,lw=2.7)
for v0 in D['roots']:
    j=num(v0['aLo'])
    b.scatter(j,2*j*(1-j)/3,c=ink,s=30,zorder=3)
    b.text(j+.003,2*j*(1-j)/3-.006,str(v0['count']))
b.set(xlabel='Absolute bias |m|',ylabel='Least maximum lag error')
f.text(.57,.116,'Dot labels count equal-magnitude assignments on four latitudes.',fontsize=10.5,color=steel)
done(f,'04-lags','The optimum squared error of stationary binary reflection with unrestricted sign coupling is exactly six times this lag error.')

f=start('05','A single path can pass every short test','All-ready names are independent. A mark may inspect names k steps apart. Independent marks within k-letter windows can still bias time shares.')
a=f.add_axes([.094,.23,.426,.49]);grid(a,'Sharp bias available to a sparse mark')
z=D['paths']['bounds'][:12]
a.plot([y['k'] for y in z],[y['Mlo']/1e12 for y in z],'-o',c=teal,lw=2)
a.axhspan(.248,.253,color=red,alpha=.6)
a.text(6,.276,'Largest coordinate',color=red)
a.set(xlabel='Matched window length k',ylabel='Achievable |m| up to',xticks=range(1,13))
textbank(.56,['THE WHOLE SPHERE FITS AT FOUR','M₄ ≈ 0.288848139714','M₅ ≈ 0.231546376138','0.248 < maximum coordinate < 0.253','A DIFFERENT CLOCK ON ONE PATH','Unit attempts    •    active mass 4/147','Extra pivot tick    •    113/4143','Same calls, decisions and replies.'])
done(f,'05-windows','The threshold 4 is for the sparse mark family. With arbitrary finite hidden state the worst occupation error under k-letter agreement is of order 1/√k.')

f=start('06','Which memory is being counted?','Left, stationary exchange within the 256 opposite pairs per active name. Right, the disjoint parser with the full input supplied to the inverse.')
a=f.add_axes([.09,.24,.40,.47]);grid(a,'Motion on the rational example of report 18')
z=D['private']['shared']
for lab,c,key0 in [('One independent register',blue,'move'),('Law selected by name',teal,'separate')]:
    a.plot([1,2,3,4],[num(y[key0]) for y in z],'-o',lw=2,c=c,label=lab)
a.axhline(num(D['private']['ceiling']),c=red,ls='--',label='Correlated ceiling')
a.axhline(num(D['private']['U']),c=ink,ls=':',label='Mean defect')
a.set(xlabel='Private atoms H',ylabel='Packet move probability',xticks=[1,2,3,4],ylim=(-.001,.028))
key(a)
textbank(.55,['KNOWN-LETTER UNDO','Forecast    •    295 codes, 1 receipt value','Command    •    303 codes, 2 receipt values','Raw word    •    4,405 codes, 23 receipt values','WHERE DO THE OLD BITS GO?','One code per raw class needs 512 values.','The 23-value scheme also saves a fresh index.','Receipt logs can grow without bound.'])
done(f,'06-memory','Open word exchange, a saved receipt and an autonomous closed replay make different resources available. No register here is imposed by the clock.')

data=json.loads(Path('information.json').read_text())
f=start('07','How much can a sign know about its wait?','Independent names • p = 3/620 at an active start • fair starting sign. Minimize information about future names at a fixed elapsed bias.')
a,b=pair('Minimum information per start, in bits','Optimal conditional sign at m = 1/5')
xx=np.linspace(0,.255,52)
a.plot(xx,xx*xx/(2*(1-3/620)*np.log(2)),ls='--',c=steel,label='Quadratic bound')
for j,c,lab in [(0,blue,'144'),(1,red,'288'),(5,teal,'8192')]:
    a.plot(xx,[r[j]['bits'] for r in data['curves']],lw=2.1,label='Delay '+lab,c=c)
    obj=data['curves'][40][j];L=obj['L']
    z=np.arange(1,1101)
    y=np.tanh(obj['intercept']+obj['slope']*np.where(z<=L,z*3/620-1,L*3/620))
    b.plot(z,y,lw=2,c=c,label=lab+' letters')
a.set(xlabel='Absolute held mean',ylabel='Bits')
b.set(xlabel='Return time in attempts',ylabel='Mean sign given the wait')
key(a);key(b,3)
done(f,'07-information','Finite delays use a supplied queue. The unlimited optimum at nonzero bias has infinite Hankel rank. Curves use rounded numerical solutions.')
pdf.close()
