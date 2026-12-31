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
 'svg.hashsalt':'Obelisk-exchange','svg.fonttype':'none','axes.spines.top':False,'axes.spines.right':False})
stamp=datetime(2026,12,31,tzinfo=timezone.utc)
pdf=PdfPages('Plates.pdf',metadata={'CreationDate':stamp,'ModDate':stamp})
def start(n,title,subtitle):
    f=plt.figure(figsize=(14,8.4),facecolor=paper)
    f.text(.048,.936,'OBELISK    /    DECEMBER 21 FORK                                          PRIVATE EXCHANGE            •     '+n,fontsize=12,color=teal,weight='bold')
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
def highlight(a,x,y,lab,offset=(9,10)):
    a.scatter([x],[y],s=50,c=red,zorder=9,edgecolor=paper)
    a.annotate(lab,(x,y),offset,textcoords='offset points',color=red,weight='bold',zorder=10)
f=start('01','One point before and after the fold','The original crossing has h = 1/7 and area 4π/147. The inset ring on each section marks the finite optimum, area 51π/7168.')
theta=np.linspace(0,np.pi*2,141);d=6/7;r=(16/21)**.5;s=(4/147)**.5
for i in range(2):
    a=axis(f,i,['Original meridian on the cylinder','Signed upper half-ball'][i])
    a.axis('off');a.set_aspect('equal');a.set_xlim(-1.26,1.26);a.set_ylim(-.5,1.43)
    def point(t,v,h):return v*np.cos(t),.43*v*np.sin(t)+.903*h
    def path(t,v,h,c=steel,l=.68,alpha=.44):a.plot(*point(t,v,h),c=c,lw=l,alpha=alpha)
    for z in np.linspace(0,1,11):
        path(theta,(1-z*z)**.5 if i else 1,z)
        if not i:path(theta,1-z,z,blue,alpha=.35)
    for t in np.arange(12)*np.pi/6:
        z=np.linspace(0,1,101)
        path(t,(1-z*z)**.5 if i else np.ones_like(z),z)
        if not i:path(t,1-z,z,blue,alpha=.38)
    path(theta,1,0,teal,2,1)
    z=d if i else 1-d;v=s if i else r;v0=0 if i else d
    a.fill(*point(np.r_[theta,theta[::-1]],np.r_[theta*0+v,theta*0+v0],z),color=red,alpha=.3)
    path(theta,v,z,red,1.8,1)
    path(theta,(51/7168+(0 if i else d*d))**.5,z,ink,1.4,1)
    path(.22,np.array([0,v]),z,red,2,1)
    highlight(a,*point(.22,v,z),'√U' if i else 'r')
    if i:path(theta,2**-.5,0,gold,2,1)
    else:path(theta,d,z,blue,1.5,1)
    a.text(-1.21,1.28,['Apex at h = 1','Pole at d = 1'][i],color=blue,weight='bold')
done(f,'01-fold','Along a fixed depth the two areas agree by s ds = r dr. The gold circle is the limiting entropy equilibrium. No sampling rule is used.')

dat=json.loads(Path('../exchange.json').read_text())
f=start('02','Four private rows, one public comparison','Read left to right. The same balanced operation on two pairs makes the lists identical after one private swap.')
a=f.add_axes([.05,.124,.9,.635]);a.set(xlim=(0,14),ylim=(0,6));a.axis('off')
def tile(x,y,s,c):
    a.add_patch(FancyBboxPatch((x-1.04,y-.36),2.08,.72,boxstyle='round,pad=.04,rounding_size=.11',fc=c,ec='none'))
    a.text(x,y,s,color='white',ha='center',va='center',fontsize=14,weight='bold')
for i,(x,rows) in enumerate(zip((1.3,5,9,12.7),[['111','100','010','001'],['211','011','011','01−1'],['211','01−1','011','011'],['110','101','011','000']])):
    a.text(x,5.62,['Input L','Mix L','Mix R','Input R'][i],ha='center',weight='bold',fontsize=14)
    for j,s in enumerate(rows):tile(x,4.82-1.17*j,'  '.join(s) if len(s)==3 else '0  1  −1',red if s in ('111','01−1') else [ink,teal,teal,ink][i])
for i in (0,2):
    for x,k in ((1.3,1),(12.7,-1)):
        for j in [0,1]:
            for l in [0,1]:
                a.plot([x+1.1*k,x+2.6*k],[4.82-1.17*(i+j),4.82-1.17*(i+l)],lw=2,c=red if j*l else blue,ls='--' if j*l else '-')
for i,j in enumerate([0,3,2,1]):
    a.plot([6.1,7.9],[4.82-1.17*i,4.82-1.17*j],c=red if i==3 else gold,lw=2.5)
a.text(7,.27,'Both inputs  •  diagonal 2, off-diagonal 1      /      Parity 111 appears only at left',fontsize=14,ha='center',weight='bold')
done(f,'02-exchange','Dashed links subtract. A row sign can be reversed. The seven nonblank inputs give the smallest parity separation.')

f=start('03','A single public bit tests the private change','Use rows (1, 1) and (1, 0). Their sum and difference are (2, 1) and (0, 1). Size each coordinate by its absolute value to power k.')
a=axis(f,0,'Pass fraction by exponent')
x=np.linspace(.2,5,141);a.plot(x,x*0+2/3,c=ink,label='Unchanged target');a.plot(x,2**x/(2**x+2),c=teal,lw=3,label='After mixing')
for j in (1,2,3,4):highlight(a,j,2**j/(2**j+2),dat['powers'][j-1][-1])
labels(a,'Exponent k','Pass fraction');a.legend(frameon=False,loc='lower right')
a=axis(f,1,'Remaining freedom under exact privacy')
x=np.linspace(0,1,201)
for k,c in ((1,teal),(2,blue),(7,red)):
    a.plot(x,x*x/(x*x+k*(1-x)**2),c=c,lw=2.7,label='Dark unit cost '+str(k))
a.legend(frameon=False,loc='upper left');labels(a,'Bright amount x   /   dark amount 1 − x','Pass fraction')
done(f,'03-binary','The right curves all obey the private test for every input. Equal elementary calibration selects the teal curve. Real interpolation shown.')

f=start('04','What the copied sign costs the reference','Eight active names share these 512 phases. Each of the 286 inactive flat names is kept in the counted denominator.')
rig=json.loads(Path('../../capture/rig.json').read_text())
a=axis(f,0,'The installed 55/64 site')
a.grid(False);a.set(yticks=[0,4,8,12,15],xticks=[0,8,16,24,31],ylim=(16,-1),xlim=(-1,32));a.set_aspect(1.38)
for j,(b,t) in enumerate(zip(rig['sign'],rig['series'][18]['bits'])):
    a.scatter(j%32,j//32,s=92,c=teal if not b else red,lw=0)
    if b!=t:a.scatter(j%32,j//32,s=19,c=paper,lw=0)
labels(a,'Phase modulo 32','Block')
a=axis(f,1,'Return in the two-dimensional record')
n=np.arange(129);z=(1-n/128)**2/2
a.stackplot(n,np.repeat(.5,129),z,.5-z,colors=[teal,blue,'#db9c87'])
for t,h,col in [('Old ray   1/2',.23,'white'),('Signed ray',.62,'white'),('Leakage',.88,ink)]:
    a.text(79 if h>.8 else 14 if h>.5 else 48,h,t,color=col,weight='bold',fontsize=13)
a.axvline(18,c=ink,lw=1.4);a.set_xlim(0,128);a.set_ylim(0,1.01);highlight(a,18,.5+z[18],'1071/8192 lost',(8,7))
labels(a,'Errors per orientation','Fraction of joint intensity')
done(f,'04-receipt','Teal and rust denote the two signs. White centers mark the 36 errors. The two retained intensities are 1/2 and 3025/8192.')

f=start('05','The cost of actually asking for the old ray','Each schedule fixes all gates and measurements. The vertical scale is the base-two logarithm of the attainable fraction of the ideal effect.')
a=axis(f,0,'Adaptive Clifford test')
x=np.arange(541)
for n,c in ((255,teal),(501,blue)):
    a.plot(x,np.minimum(0,x-n),lw=3,c=c,label='Rank '+str(n+10))
    highlight(a,n,0,str(n),(-16,-28))
a.legend(loc='lower right',frameon=False);labels(a,'Schedule budget B in bits','log₂ η');a.set_ylim(-530,25)
a=axis(f,1,'Correction wires by monomial degree')
x=np.arange(2,9)
for n,c in ((510,blue),(264,teal)):
    cnt=[sum(j.bit_count()==h for j in range(1,n+1)) for h in x];assert sum(cnt)==n-9
    a.bar(x+(.18 if n>300 else -.18),cnt,.35,color=c)
    if n==264:
        for j,h in zip(x,cnt):a.text(j-.18,h+3,str(h),ha='center',color=c,weight='bold')
labels(a,'Degree of binary product','Number of auxiliary coordinates')
done(f,'05-schedules','At full strength, the old input requires at least 255 bits of schedule entropy on the smaller orbit. A rolling bit suffices if disposal is free.')

f=start('06','The omitted correction leaves a visible sign','Erase wire 3 by reading in the X basis. On the minus reply its phase is the product of the two lowest bits.')
for i in (0,1):
    a=axis(f,i,['Minus branch without correction','Minus branch with controlled sign'][i]);a.grid(False)
    a.set(xlim=(-.68,1.68),ylim=(-.74,1.74),xticks=[0,1],yticks=[0,1]);labels(a,'Phase bit 0','Phase bit 1')
    for x in range(2):
        for y in range(2):
            odd=x*y*(1-i)
            a.add_patch(Rectangle((x-.465,y-.455),.93,.91,facecolor=red if odd else teal))
            a.text(x,y,'−' if odd else '+',weight='bold',color='white',size=34,ha='center',va='center')
    a.text(.5,1.53,['Mean 1/2    •    pass 1/4','Mean 1    •    pass 1'][i],ha='center',fontsize=13,weight='bold')
done(f,'06-correction','The plus branch passes with certainty. Averaging both gives 5/8 if only this correction is omitted and one with all corrections.')

f=start('07','Certainty on the old state leaves extra acceptances','All curves use the same quadratic total. An extra fraction δ of the orthogonal complement also passes.')
a=axis(f,0,'Two coordinates, old direction at zero')
x=np.linspace(0,90,151)
for j,c in ((1,ink),(.4,red),(0,teal)):
    a.plot(x,j+(1-j)*np.cos(x*np.pi/180)**2,lw=3,c=c,label='δ = '+str(j))
labels(a,'Angle to old direction in degrees','Acceptance');a.legend(frameon=False,loc='lower left')
a=axis(f,1,'A copied balanced tag')
x=np.linspace(0,1,101);a.plot(x,(1+x)/2,c=red,lw=3);a.axhline(.5,c=teal,ls='--',lw=2)
highlight(a,0,.5,'1/2 at unit budget');highlight(a,1,1,'All pass',(-72,-26));labels(a,'Excess δ   /   two inputs','Joint return')
done(f,'07-budget','At most one total acceptance across the coordinate inputs forces δ = 0 and removes all positive residuals in every dimension.')
orbit=json.loads(Path('../orbit.json').read_text())
f=start('08','One marked preparation tests every missing direction','Each curve is the energy of a normalized signed row in a real frequency space. All 256 weights are strictly positive in both experiments.')
for i,key in enumerate('FG'):
    a=axis(f,i,['Four-slide sign F','Site G at 55/64'][i])
    src=orbit[key]
    y=np.array([x[0]/1e18 for x in src['all']])
    x=np.arange(1,257);j=src['frequency']
    a.set_yscale('log');a.set_xlim(-4,261);a.set_ylim(7e-7,.07)
    a.vlines(x,y,.0005,lw=.86,color=teal if i==0 else blue,alpha=.67)
    a.scatter(x,y,c=teal if i==0 else blue,s=8)
    highlight(a,j,y[j-1],'Minimum at '+str(j),(10,-10 if i else 4))
    labels(a,'Frequency j   /   512 steps','Weight   •   log scale')
done(f,'08-orbit','Exact refusal identifies the whole return test under advance invariance. An error of about 0.000001755 on F can hide an entire frequency plane.')
pdf.close()
