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
 'svg.hashsalt':'Obelisk-mass','svg.fonttype':'none','axes.spines.top':False,'axes.spines.right':False})
stamp=datetime(2026,12,31,tzinfo=timezone.utc)
pdf=PdfPages('Plates.pdf',metadata={'CreationDate':stamp,'ModDate':stamp})
def start(n,title,subtitle):
    f=plt.figure(figsize=(14,8.4),facecolor=paper)
    f.text(.048,.936,'OBELISK    /    DECEMBER 21 FORK                                          MEASURE AND RETURN            •     '+n,fontsize=12,color=teal,weight='bold')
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

D=json.loads(Path('../mass.json').read_text()); M=D['models']; C=json.loads(Path('../recover.json').read_text())
def axis(f,i,title):
    a=f.add_axes([.084+.474*i,.18,.384,.536],facecolor=paper)
    a.set_title(title,weight='bold',loc='left',fontsize=14,pad=19)
    a.grid(axis='y',lw=.55,color='#d6e4e5');a.set_axisbelow(True)
    return a
def labels(a,x,y):a.set_xlabel(x,labelpad=11);a.set_ylabel(y,labelpad=10)
def highlight(a,x,y,lab,offset=(9,10)):
    a.scatter([x],[y],s=50,c=red,zorder=9,edgecolor=paper)
    a.annotate(lab,(x,y),offset,textcoords='offset points',color=red,weight='bold',zorder=10)
f=start('01','One point before and after the fold','The counted crossing has height 1/7, depth 6/7, squared radius 16/21 and transverse area 4π/147.')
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
    path(.22,np.array([0,v]),z,red,2,1)
    highlight(a,*point(.22,v,z),'√U' if i else 'r')
    if i:path(theta,2**-.5,0,gold,2,1)
    else:path(theta,d,z,blue,1.5,1)
    a.text(-1.21,1.28,['Apex at h = 1','Pole at d = 1'][i],color=blue,weight='bold')
done(f,'01-fold','Along a fixed depth the two areas agree by s ds = r dr. The gold circle is the limiting entropy equilibrium. No sampling rule is used.')
def number(k,key):return float(Q(M[k][key]))
f=start('02','A free crossing has a boundary and an interior','Each point specifies two population totals. The marked laws retain all original addresses and all 286 flat names.')
x=np.linspace(0,.06,500)
b=np.sqrt(np.sqrt(64*x/3)-x)
a=axis(f,0,'Feasible mean crossing')
a.fill_between(x,0,np.minimum(1-x,b),color='#d2eee5');a.plot(x,1-x,color=ink)
a.plot(x[b<=1-x],b[b<=1-x],color=teal,lw=2.8)
a.set_ylim(0,1.075);a.set_xlim(0,.06)
a.text(.033,.43,'Some phase law works',color=teal,ha='center',weight='bold')
a.text(.008,.846,'Excluded',color=steel,ha='center')
labels(a,'Total active mass  a','Absolute flat contribution  |b|')
b=axis(f,1,'Uniform phase on every address')
y=np.linspace(1,1.6,401);t=64/(64*y*y+3)
b.plot(3*t*t/64,y*t,color=teal,lw=3);b.set_xlim(.005,.05);b.set_ylim(.56,1.018)
labels(b,'Total active mass  a','Signed flat contribution  b')
for k,lab,off in [(0,'4/147, 6/7',(8,-19)),(1,'192/4489, 64/67',(-112,13)),(2,'12/961, 22/31',(7,-17))]:
    a.scatter(number(k,'a'),number(k,'b'),s=33,zorder=4,c=red)
    highlight(b,number(k,'a'),number(k,'b'),lab,off)
done(f,'02-shell','Teal curve · 3(b² + a)² = 64a. Green region · mean residual zero is attainable. The line |b| = 1 − a is excluded by full support.')
f=start('03','Identical coordinates can conceal a different law','Take four address pairs with opposite phase tilts ±1/512. Each balanced product has the same original counted depth and variance.')
a=axis(f,0,'Mass at phase zero × 512')
a.bar(range(8),[1+511*float(Q(e))for e in M[6]['z']],color=[teal,blue]*4)
a.axhline(1,color=ink,lw=1.5,ls='--');labels(a,'Address','Conditional mass relative to uniform')
a.text(.42,2.16,'1023/512',weight='bold',color=teal);a.text(.56,.18,'1/512',color=blue,weight='bold');a.set_ylim(0,2.45)
b=axis(f,1,'Actual four-slide bias × 512')
y=np.array(D['trace'][:24]);b.step(range(24),y,where='mid',color=teal,lw=2.8,label='Address 0')
b.step(range(24),-y,where='mid',color=blue,lw=2.4,label='Address 1')
b.axhline(0,color=ink,ls='--',label='Active mean');b.set_ylim(-1.33,1.74);b.legend(frameon=False,ncol=3,fontsize=9)
labels(b,'Initial delay','Scaled conditional bias')
done(f,'03-tilts','The active mass is 1048576/38535021. Its defect is exactly 4/147 and the fourth return is (4/147)/262144. The fair source excludes this example.')
f=start('04','Where the missing information survives','One exceptional phase survives a common change of order and even a separate address permutation at every phase.')
for j in range(2):
    a=axis(f,j,['Before the intervention','After relabeling and address motion'][j])
    z=np.ones((8,16));z[:,11 if j else 0]=[1.5 if i in ([0,2,4,6],[1,2,6,7])[j] else .5 for i in range(8)]
    a.grid(False);a.imshow(z,aspect='auto',cmap=mpl.colors.ListedColormap([blue,'#e3ede9',red]))
    for i in range(8):a.text(11 if j else 0,i,'+' if z[i,11 if j else 0]>1 else '−',color='white',weight='bold',ha='center',va='center')
    a.set_xticks([0,3,6,9,11,13,15]);labels(a,'Phase index, first 16 shown','Address')
done(f,'04-column','Relative to 1/4096 on the active block, red has mass 3/2 and blue 1/2. Every unshown entry is ordinary. All common balanced signs pass.')
f=start('05','A comparison family that prices the flat names','Each of 286 questions changes which seventeen indexed flat readings count as negative. Inputs and firings stay fixed.')
a=axis(f,0,'Rows of the 17-of-286 incidence matrix');a.grid(False)
h=np.zeros((286,286),dtype=int)
for i,r in enumerate(C['flags']):h[i,r]=1
a.imshow(h,aspect='auto',cmap=mpl.colors.ListedColormap(['#dfefea',teal]));a.axhline(269,color=red,lw=2)
a.set_xticks([0,70,140,210,269]);a.set_yticks([0,70,140,210,269]);labels(a,'Indexed flat at E₀','Start of negative window')
b=axis(f,1,'Single exchanges can miss the wrong law')
b.bar(range(3),[-63,63,189],color=[teal,blue,red],width=.48);b.axhline(0,color=ink,lw=.9)
b.set_xticks(range(3),['Original','One swap','Two swaps']);b.set_ylim(-110,225)
for i,x0 in enumerate([-63,63,189]):b.text(i,x0+(10 if i else -22),str(x0),ha='center',weight='bold')
labels(b,'Opposite signs interchanged','Signed flat sum in relative units')
done(f,'05-flags','Left · the original list starts at 269. Right · weights 4 and 67 on the two flat types fool every single opposite swap because depth is squared.')
f=start('06','One new address reveals seven independent imbalances','XOR three delayed four-slide bits into the retained address. Keep the original sign question on the same preparation.')
a=axis(f,0,'The address displacement by phase');a.grid(False)
a.imshow(np.array(C['combinations']).reshape(16,32),cmap=mpl.colors.ListedColormap(colors+['#bbc9c3']),aspect='auto')
labels(a,'Low five phase bits','High four phase bits')
b=axis(f,1,'Exact correlations before normalization')
v=C['four'][0]['C'];b.bar(range(8),v,color=[teal if i>=0 else red for i in v],width=.65);b.axhline(0,color=ink,lw=.9)
for i,c in enumerate(v):b.text(i,c+(1.3 if c>=0 else -3.5),str(c),ha='center',weight='bold')
b.set_ylim(-14,50);b.set_xticks(range(8));labels(b,'Address character in binary mask order','Signed count  C')
done(f,'06-routing','The shifts are 1, 3 and 5. Only the constant mode has zero correlation. The test is applied after conditional phase uniformity has been established.')
f=start('07','The conditional tests separate the alternatives','Green means that the stated scalar test passes. Each row uses one fixed law throughout, with all 4,382 words present.')
a=f.add_axes([.33,.17,.607,.55]);a.set_frame_on(False)
labels1=['Counted','Uniform phase · y = 1','Uniform phase · y = 11/8','Small motion on shell','Two flats changed','Unequal address weights','Same point · tilted','Equal groups · tilted','Exceptional column']
for i,t in enumerate(C['tests']):
    for j,v in enumerate([True,t['count']==286,t['anchors']==2,t['post']=='0']):
        a.add_patch(Rectangle((j+.015,i+.06),.97,.86,fc='#d0ece4' if v else '#fee0d4',ec='none'))
        a.text(j+.5,i+.5,'Pass' if v else 'Fail',color=teal if v else red,ha='center',va='center',weight='bold')
a.set_xlim(0,4);a.set_ylim(9,0);a.set_yticks(np.arange(9)+.5,labels1);a.set_xticks(np.arange(4)+.5,['512 delays','286 coarse lists','Two complements','New address'])
a.xaxis.tick_top();a.tick_params(length=0,pad=11)
done(f,'07-tests','The last column alone cannot calibrate the law. The joint test uses alternative flat signs and conditioning records as explicit extra requirements.')
f=start('08','From the December return to the missing premise','Each arrow uses the condition written at its destination. A question that can be asked need not have a prescribed answer.')
a=f.add_axes([.05,.126,.90,.59]);a.axis('off')
for j,(title,lines) in enumerate([('What is forced',['Same starts and admitted calls','F09 · residual squared length','F10 · weighted sign variance','F11 · products on one input']),('What the shell leaves free',['Four slides at 0, 4, 6, 10','512 delays · rank 511 plus one','Mean error = baseline + squares','Mass ambiguity on the shell']),('What would identify the law',['Coarse signs and two reversals','286 indexed questions on flats','Original mean fixes phase laws','One new address fixes the rest'])]):
    x=.015+j*.339;c=[teal,blue,red][j]
    a.text(x+.143,.95,title,color=c,ha='center',size=14,weight='bold')
    for i,s0 in enumerate(lines):
        y=.74-i*.22
        a.add_patch(FancyBboxPatch((x,y),.286,.13,boxstyle='round,pad=.005,rounding_size=.012',fc='#f5f8f6',ec=c))
        a.text(x+.143,y+.065,s0,size=11,ha='center',va='center')
        if i<3:a.annotate('',(x+.143,y-.078),(x+.143,y-.006),arrowprops=dict(arrowstyle='->',color=c))
    if j<2:a.annotate('',(x+.331,.805),(x+.298,.805),arrowprops=dict(arrowstyle='->',color=ink))
done(f,'08-chain','The third column is an inverse criterion. Neither stationarity nor a frequency of firing has been added to the primitive turn.')
f=start('09','Three outputs recover one unchanged answer','A record groups selected outcomes. All remaining plus answers form one cell, and all remaining minus answers another.')
a=axis(f,0,'Equal folded area at the count')
p=np.linspace(2.63,9,400)
a.plot(p,2*p/(p-2),lw=2.8,color=teal)
a.fill_between(p,2*p/(p-2),9,color=teal,alpha=.07)
a.set_xlim(0,9);a.set_ylim(0,9);a.set_aspect('equal',adjustable='box')
for x,y,c,t,delta in [(4,4,blue,'4 plus  ·  4 minus',(-114,20)),(6,3,red,'6 plus  ·  3 minus',(9,14))]:
    a.scatter(x,y,color=c,s=64,zorder=5)
    a.annotate(t,(x,y),xytext=delta,textcoords='offset points',weight='bold',color=c,size=10)
a.text(4.3,7.3,'4pq / (p + q) = 8',color=teal,size=13)
labels(a,'Positive mass p in units of 1/294','Negative mass q in the same units')
a=axis(f,1,'What the three outputs retain')
a.axis('off')
for k,(tag,mix,outp,outn,desc) in enumerate([('Flat anchor',(4,4),269,17,'Four positive and four negative flats'),('Asymmetric',(6,3),267,18,'Six positive and three negative flats'),('Edge 01',(4,4),269,17,'Four plus, three minus, two negative half-addresses')]):
    y=.877-.325*k
    a.text(.01,y,tag,weight='bold',size=12)
    for x,c,v in zip([.01,.34,.67],[blue,teal,red],[str(outp)+' plus',str(mix[0])+' + '+str(mix[1])+' mixed',str(outn)+' minus']):
        a.add_patch(FancyBboxPatch((x,y-.14),.29,.095,boxstyle='round,pad=.008',edgecolor=c,facecolor='#fffefa'))
        a.text(x+.145,y-.094,v,ha='center',va='center',color=c,weight='bold')
    a.text(.01,y-.207,desc,size=10.3,color=steel)
done(f,'09-three','Numbers are masses in units of 1/294. Boxes denote output labels. Their widths carry no probability. Two outputs cannot produce this area on any finite dyadic refinement.')
f=start('10','Why one omitted edge is enough','The questions change the conditioning record only. The negative answer is always the original delayed four-slide event.')
a=axis(f,0,'Eight pair sums determine eight masses')
a.axis('off')
xy=[(.51,.48),(.26,.82),(.76,.82),(.09,.42),(.23,.16),(.51,.08),(.79,.16),(.93,.42)]
for i,j in [(0,1),(1,2),(0,2)]+[(0,k) for k in range(3,8)]:
    a.plot([xy[i][0],xy[j][0]],[xy[i][1],xy[j][1]],lw=2.7,c=red if j==7 else blue if j<=2 else teal,ls='--' if j==7 else '-')
for i,(x,y) in enumerate(xy):
    a.scatter(x,y,s=1100,color=blue if i<=2 else teal if i!=7 else red,zorder=4)
    a.text(x,y,str(i),color='white',ha='center',va='center',weight='bold',zorder=5)
a.set_xlim(0,1);a.set_ylim(-.11,1)
a.text(.5,-.10,'Omit 07 only at delay 511 · normalization supplies the sum',size=10.3,color=red,ha='center')
a=axis(f,1,'The square derivative at the counted law')
a.axis('off')
for i,(name,t,c) in enumerate([('Delay zero','286 flat settings + 8 edges',teal),('Delays 1 through 510','510 × 8 edges',blue),('Delay 511','7 edges + 1 normalization',red)]):
    y=.83-.245*i
    a.add_patch(FancyBboxPatch((.012,y-.096),.968,.17,boxstyle='round,pad=.008',fc='#f4f7f6',ec=c))
    a.text(.05,y+.006,name,color=c,weight='bold',size=12)
    a.text(.05,y-.059,t,color=steel,size=11)
    a.text(.934,y-.026,['294','4,080','8'][i],color=c,weight='bold',ha='right',size=17)
a.text(.02,.114,'4,381 scalar tests + normalization',weight='bold',size=15)
a.text(.02,.02,'Full rank 4,382   /   verified modulo 1,000,003',color=steel,size=12)
done(f,'10-edge','Each edge selects two active addresses on a minus answer. The comparison needs the name and its answer. The postprocessing does not demand a history or choose a prior.')
pdf.close()
