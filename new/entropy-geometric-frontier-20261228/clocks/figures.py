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
D=json.loads(Path('data.json').read_text())
rows=D['laws']
ink='#112d40';steel='#47637a';paper='#fffefa';teal='#007468';red='#b84228';blue='#3968b0';gold='#925d08'
colors=[teal,blue,red,gold,'#85539a','#534899',steel]
mpl.rcParams.update({'font.family':'DejaVu Sans','font.size':11,'axes.edgecolor':'#bccbd0',
 'axes.labelcolor':steel,'xtick.color':steel,'ytick.color':steel,'text.color':ink,
 'svg.hashsalt':'Obelisk-294','svg.fonttype':'none','axes.spines.top':False,'axes.spines.right':False})
stamp=datetime(2026,12,30,tzinfo=timezone.utc)
pdf=PdfPages('Plates.pdf',metadata={'CreationDate':stamp,'ModDate':stamp})
def start(n,title,subtitle):
    f=plt.figure(figsize=(14,8.4),facecolor=paper)
    f.text(.048,.936,'OBELISK    /    DECEMBER 21 FORK                                          CLOCK CHANGE           •     '+n,fontsize=12,color=teal,weight='bold')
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
f=start('01','Where the counted point sits','The original positive cell and its half-ball image. Depth d = 1 − h. The top disk belongs to the closure.')
r=np.linspace(0,1,501);d=r*np.sqrt(1-3*r*r/64);s=np.sqrt(3)*r*r/8
R=np.sqrt(16/21);H=1/7;S=2/np.sqrt(147)
for i in range(2):
    a=f.add_axes([.058+i*.326,.24,.285,.49])
    grid(a,['Original cone and cylinder','Transverse radius and height'][i])
    a.set_aspect('equal');a.set_xlim(-.025,1.04);a.set_ylim(-.025,1.04)
    a.set_ylabel('h',rotation=0,labelpad=10)
    if i==0:
        a.fill_between(r,1-r,1,color='#e0eee9')
        a.plot(r,1-r,c=steel);a.plot([1,1],[0,1],c=ink,lw=2)
        a.text(.31,.56,'Cone   r = d',rotation=-45,ha='center',color=steel)
        a.text(.96,.64,'Wall   r = 1',rotation=90,ha='center',color=ink)
        a.plot([6/7,R,R],[H,H,1-R],c=ink,lw=2)
        a.text(.10,.83,'0 < d ≤ r ≤ 1',weight='bold');a.set_xlabel('Original radius r')
    else:
        a.fill_between(r,1-np.sqrt(1-r**2),1,color='#e0eee9')
        a.plot(r,1-np.sqrt(1-r**2),color=ink,lw=2);a.plot([0,0],[0,1],c=steel,lw=2)
        a.text(.29,.80,'s² + d² = r²',weight='bold')
        a.text(.52,.12,'Wall image',color=ink,rotation=32);a.set_xlabel('Transverse radius s')
    x=S if i else R
    a.plot(s if i else r,1-d,color=red,lw=2.5)
    a.scatter(x,H,s=80,color=red,edgecolor=paper,zorder=6)
    a.annotate('Counted point',(x,H),(.29,.37) if i else (.42,.15),
        arrowprops={'arrowstyle':'->','color':red},color=red,fontsize=10)
    a.scatter(1/np.sqrt(2),1,marker='D',s=45,c=blue,zorder=5)
f.text(.708,.698,'EXACT COORDINATES',color=teal,weight='bold')
for k,line in enumerate(['h = 1/7      d = 6/7','r² = 16/21      s² = U = 4/147','Feet  (d, h)  and  (r, 1 − r)','k = 4/√3','4k²(r² − d²) = r⁴','Red curve   U = 3r⁴/64','Blue diamond   d = 0, r² = 1/2']):
    f.text(.708,.635-.054*k,line,fontsize=12,color=red if k==5 else blue if k==6 else ink)
f.text(.707,.205,'At fixed d,   s ds = r dr.\nOn the wall,   dA = |dd| dθ.',color=steel,fontsize=12,linespacing=1.6)
f.text(.05,.11,'The diamond marks entropy equilibrium. The shell and equilibrium have different defining equations.',fontsize=12)
done(f,'01-geometry','A meridian suppresses azimuth. On the unit wall the hemisphere and cylinder give equal areas to equal height bands.')

def pair(h1,h2):
    a=f.add_axes([.09,.25,.371,.445]);b=f.add_axes([.56,.25,.371,.445])
    grid(a,h1);grid(b,h2)
    return a,b
def legend(a,n=2):
    a.legend(loc='upper center',bbox_to_anchor=(.5,-.228),fontsize=10,ncol=n,frameon=False)
f=start('02','One source, four different questions','All 36 counters ready. Count each guest through the first address hit. The arriving signs are conditionally fair.')
a=f.add_axes([.082,.235,.424,.466]);grid(a,'Per name in units of 1/294')
for j,(title,color) in enumerate(zip(['Arrivals','Pre-attempt','Closures','Idle reply wait'],[red,teal,blue,gold])):
    a.bar(np.arange(3)+.178*(j-1.5),[294*num(x) for x in rows[j]['p']],.165,label=title,color=color)
a.axhline(1,c=ink,lw=1,ls='--');a.set_xticks(range(3),['269 aligned','17 mixed','8 active'])
a.set_ylim(0,2.15);legend(a)
f.text(.56,.726,'NAME MASS AND MEAN RESIDENCE',weight='bold',color=teal)
for i,name in enumerate(['Aligned','Mixed','Active']):
    x=rows[0]['p'][i]
    f.text(.56,.65-i*.072,name,weight='bold')
    f.text(.65,.65-i*.072,x)
    f.text(.78,.65-i*.072,'×   '+str(1/Q(x))+'   =   1',color=teal)
f.text(.56,.375,'Active share of each ensemble',weight='bold')
for j,v in enumerate(['Arrivals and closures      6/155','Before a guest tick         4/147','Waiting for idle reply      8/151']):
    f.text(.56,.312-.06*j,v,color=[red,teal,gold][j],fontsize=12)
done(f,'02-residence','The success clock closes on a reply. Under idle service, the receiver waits for its sign too. There are then 302 matching cells.')
f=start('03','From counter comparisons to histories','Each filled cell is a positive comparison. The 310 indexed packets have 26 distinct counter profiles.')
a=f.add_axes([.083,.174,.34,.559])
a.set_xlim(-.5,25.5);a.set_ylim(35.5,-.5)
a.set_xticks(range(26),D['profiles'],rotation=90,fontsize=9)
a.set_yticks(range(36),D['counters'],fontsize=8)
a.tick_params(length=0,pad=4)
for i,line in enumerate(D['incidence']):
    a.axhspan(i-.5,i+.5,color=['#eef4f4','#f8fafa'][(i//9)%2])
    for j,v in enumerate(line):
        if v:
            a.add_patch(Rectangle((j-.42,i-.43),.84,.86,color=red if D['multiplicity'][j]>1 else teal))
f.text(.08,.752,'36 counters × 26 profiles',weight='bold')
f.text(.08,.093,'Repeated columns   x0 × 269   ·   x270 × 17',color=red)
f.text(.492,.746,'FIRST HIT BY SUPPLIED MENU',weight='bold',color=teal)
for j,txt in enumerate(['Slot','Early','Aligned','Mixed','Flexible','Total']):
    f.text(.49+.078*j,.681,txt,color=steel,weight='bold',fontsize=10.8)
for i,v in enumerate(D['menus']):
    for j,txt in enumerate([['1','2','3','4','Fixed'][i],*v['edges'],v['n']]):
        f.text(.49+.078*j,.622-.052*i,str(txt),color=ink if i<4 else blue,fontsize=12)
f.text(.49,.331,'Choose slots 1–4 with probability 1/4 each.',weight='bold')
f.text(.49,.256,'At each slot use equal odds over its first hits.\nOf flexible hits, 87/149 go to mixed histories.',linespacing=1.6)
f.text(.49,.18,'After routing    269/294   +   17/294   +   8/294',color=teal,weight='bold')
f.text(.49,.108,'Best fixed menu    5/286 of flexible hits to mixed.',color=blue)
done(f,'03-counters','The entire incidence frame has 930 indexed hits. Terminal masses depend on the admitted menu and completion law.')

f=start('04','The arrival itself permutes the slots','Before reading each symbol, the receiver is fresh or holding a name. The same periodic input 001 drives all three initial slots.')
a=f.add_axes([.09,.255,.55,.438])
a.set_xlim(-.24,6.24);a.set_ylim(-.5,2.55);a.set_facecolor(paper)
a.set_xticks(range(7));a.set_xlabel('Letters consumed');a.set_yticks([0,1,2],['Hold 1','Hold 0','Fresh'])
a.spines['left'].set_visible(False);a.tick_params(axis='y',length=0)
for i,c in enumerate('001001'):a.text(i+.5,2.37,'read '+c,ha='center',color=steel,fontsize=10)
for v,col in zip(D['cycles'][:3],[teal,red,blue]):
    s=[v['rows'][i%len(v['rows'])][2] for i in range(7)]
    a.plot(range(7),[1-x for x in s],'-o',ms=9,color=col,lw=2.5)
f.text(.705,.721,'HELD SHARES   (0, 1)',weight='bold',color=teal)
for j,(v,col) in enumerate(zip(D['cycles'][:3],[teal,red,blue])):
    f.text(.705,.643-j*.075,['Fresh','Hold 0','Hold 1'][j],color=col,weight='bold')
    f.text(.81,.643-j*.075,'('+', '.join(v['share'])+')',weight='bold',color=col)
f.text(.705,.355,'All slots together',weight='bold')
f.text(.705,.289,'(1/2, 1/2) at every tick\namong held slots.',linespacing=1.5)
f.text(.09,.121,'The two components have different numbers of guest ticks. Pool counts before dividing.',color=steel)
done(f,'04-orbits','A stationary random initial phase gives arrival shares (2/3, 1/3). The ordinary Markov chain with the same adjacent counts has uniform held shares.')
f=start('05','What an observer can recover','A fixed opposite pair. Three possible initial private phases and target colour 1. The other target colour negates all labels modulo 3.')
for i,v in enumerate(D['turns'][:3]):
    a=f.add_axes([.05+i*.217,.29,.19,.432]); a.axis('off')
    a.set_xlim(-.5,2.5);a.set_ylim(4.9,-.68)
    a.set_title('Phase %s   /   %s'%(i,v['word']),fontsize=12,color=teal,weight='bold')
    for t,r in enumerate(v['steps']):
        if t<len(v['word']):
            k=int(v['word'][t])
            for j in range(3):
                j2=k+(1-(j-k)) if j in (k,k+1) else j
                a.plot([j,j2],[t,t+1],lw=2,color=teal if j!=j2 else '#bccbd0')
        for j,x in enumerate(r):
            a.scatter(j,t,c=blue if j==2 else ink,s=590,zorder=4)
            a.text(j,t,str(x),color=paper,ha='center',va='center',zorder=5,weight='bold')
    a.text(1,4.78,'Probes   '+str(v['probes']),ha='center',fontsize=10,color=steel)
f.text(.723,.70,'WHO SEES THE ANSWER?',color=teal,weight='bold')
for i,(u,v) in enumerate([('One private phase','Fair sign remains hidden.'),('Schedule alone','Fair sign remains hidden.'),('Both phases','Difference gives the sign.'),('Relative product','Two queries recover both\nfull words on a pivot.')]):
    f.text(.723,.622-.116*i,u,weight='bold',fontsize=12)
    f.text(.723,.578-.116*i,v,fontsize=11,va='top')
f.text(.05,.177,'(j, −j, s)    →    (j + s, −j − s, −s)     over F₃',weight='bold',fontsize=15)
f.text(.05,.111,'Blue marks the target slot. Each digit selects the left (0) or right (1) adjacent crossing.',fontsize=11)
done(f,'05-actuator','Private phase is uniform given the pair. Restoring its law permits a pivot. Restoring the exact private transformation forbids one.')

f=start('06','Two tests for the counted geometry','Left, vary the noise on the sign of a repeat. Right, pool two opposite bias profiles, each exactly at the counted point.')
a,b=pair('Fixed uniform names','Pooling two counted clocks')
x=[num(v['a']) for v in D['series']]
for k,c,t in [('mark',teal,a),('pool',blue,b)]:
    v=[r[k] for r in D['series']]
    t.plot(x,[num(r['F']) for r in v],color=c,lw=2.8)
    t.axhline(0,color=red,ls='--')
    t.set_xlabel('Sign noise' if k=='mark' else 'Fraction from plus clock')
    t.set_ylabel('64U − 3r⁴')
    for i in [0,50,100]:t.scatter(x[i],num(v[i]['F']),color=c,s=55,zorder=4)
a.text(.30,.24,'Waits at zero noise\n1 and 587 attempts',transform=a.transAxes,fontsize=10)
a.text(.5,.63,'Two zeros near the peak\n≈ 0.434285 and exactly 1/2',transform=a.transAxes,fontsize=10,ha='center',color=teal)
b.text(.5,.83,'34917 / 38416',ha='center',weight='bold',transform=b.transAxes)
f.text(.072,.106,'U at zero noise   587/3176523',weight='bold',color=teal)
f.text(.537,.106,'Pooling gain in U   9/588 at the midpoint',weight='bold',color=blue)
done(f,'06-crossing','Positive residual means excess transverse variance at that radius. Both endpoint clocks on the right have active means of magnitude 3/5.')
f=start('07','What is needed to undo a tick?','On a matched address, exchange the held and second raw word and rewrite the first address. The first rank u stays on its port.')
x=[.145,.37,.58]
for j,name in enumerate(['Held','First guest','Second guest']):
    f.text(x[j],.717,name,ha='center',weight='bold',color=steel)
    for y,s in [(.613,['i, x','i, u','b, y']),(.32,['b, y','b, u','i, x'])]:
        f.text(x[j],y,s[j],color=paper,bbox=dict(boxstyle='round,pad=.55',fc=[teal,blue,ink][j],ec='none'),
            fontsize=14,weight='bold',ha='center',va='center')
for j,j1 in enumerate([2,1,0]):
    a=mpl.patches.FancyArrowPatch((x[j],.563),(x[j1],.373),arrowstyle='-|>',mutation_scale=16,transform=f.transFigure,lw=2.5,color=[teal,blue,ink][j])
    f.add_artist(a)
f.text(.704,.692,'PORT CONTRACT',weight='bold',color=teal)
for j,s in enumerate(['Incoming guest law p × p','A flat first guest needs','512 pad values, or 9 bits.','Retain both outputs.','Repeat to invert.','On a miss, do nothing.']):
    f.text(.704,.625-j*.065,s,weight='bold' if j==2 else 'normal',fontsize=11.5)
f.text(.061,.171,'Exact checked domain     2,890,427,215,872 valid triples      •      9,831,385,088 hits',weight='bold',color=teal)
f.text(.061,.111,'The answer is reproduced and then uncomputed before the exchange. The next held word is a reset.',color=steel)
done(f,'07-ports','External guest words carry the information needed for reversal. The gate realizes the full waiting transition law for independent guests.')
f=start('08','A stationary edge count can hide the wrong path','Two names, p = (2/3, 1/3). Waiting kernel W has diagonal 7/9 and off-diagonal 2/9. Both models have the same stationary pair law.')
a,b=pair('Exact open dynamics','A shortest closed calendar')
n=np.arange(17)
a.plot(n,.5+.5*(5/9)**n,'o-',color=teal,lw=2.2,label='Probability of name 0')
a.axhline(.5,color=ink,ls='--',label='Stationary 1/2')
a.axhline(2/3,color=red,lw=1.7,ls=':',label='Incoming 2/3')
a.set_xlabel('Ticks from held name 0');a.set_ylim(.42,1.04);legend(a)
cal=list(map(int,D['calendar']*2))
b.step(range(36),cal,where='post',color=blue,lw=2.4)
b.scatter(range(36),cal,color=blue,s=20)
b.axvline(18,c=red,ls='--');b.set_ylim(-.2,1.2);b.set_yticks([0,1],['0','1'])
b.set_xlabel('Ticks from phase zero');b.set_ylabel('Name')
b.text(17.5,.48,'000000001111111101',ha='center',bbox=dict(fc=paper,ec='none'),fontsize=13,weight='bold')
f.text(.565,.116,'Word 0101      open 4/729     closed 0',color=blue,weight='bold')
done(f,'08-paths','Stationary word probabilities use a uniform initial phase for the calendar. A finite closed permutation cannot realize indefinite fresh branching.')
f=start('09','What one move receipt changes','The same passive sign read through three views. Hit chance 1/2 for visibility. The interactive values include the counted rate 1/294.')
a,b=pair('Defect for an initially fair sign','Hidden phase • erased contrast')
rows1=[r for r in D['transport'] if r['p']=='1/2'][:17]
z=np.arange(len(rows1))
w=np.array([num(r['erased']) for r in rows1])
for v,name,c in [(1-w**2,'Erased',blue),(1-w,'All hit flags',teal),(0*w,'Move parity',red)]:
    a.plot(z,v,'o-',ms=4.5,lw=2,c=c,label=name)
for k,name,c in [('iid_partial','No phase',ink),('phase','Two phases',teal),('slow0','Slow 0',red),('slow1','Slow 1',blue)]:
    b.plot(z,[num(r[k]) for r in rows1],'-o',ms=4,lw=2,c=c,label=name)
for y,label in [(1/9,'1/9'),(9/25,'9/25')]:
    b.axhline(y,color=steel,ls=':',lw=1)
    b.text(16.94,y,label,va='center',fontsize=10)
for ax in (a,b):
    ax.set_xlabel('Ticks');legend(ax)
done(f,'09-parity','Left, erased and flag views have equal transmission but opposite defect extrema. Right, neutral skips change the limiting two-phase signal.')

f=start('10','All crossings at uniform name mass','Allow a different time bias on each of the eight varying names. Every point between the endpoints lifts to a six-dimensional sphere.')
a=f.add_axes([.092,.258,.423,.452]);grid(a,'Mean and mean square of eight active biases')
root=-.130983688326646
m=np.linspace(root,0,351)
d0=6/7+4*m/147
q=1-(147/4)*(3/64)*(2*d0**2/(1+np.sqrt(1-3*d0**2/16)))**2
a.fill_between(m,m*m,q,color='#e4f2ef')
a.plot(m,m*m,c=steel,ls='--',lw=1.8,label='Equal biases')
a.plot(m,q,c=teal,lw=2.8,label='Scalar crossing')
a.scatter([root,0],[root**2,0],c=teal,s=48,zorder=4)
a.scatter([-1155/10519],[1593112/110649361],c=red,s=66,zorder=4)
a.set_xlabel('Mean bias');a.set_ylabel('Mean square')
legend(a)
f.text(.56,.73,'EXACT RATIONAL WITNESS',color=red,weight='bold')
for i,s in enumerate(['Mean     −1155 / 10519','Square mean     1593112 / 110649361','Depth d     62894 / 73633','Radius r²     55696 / 73633','64U − 3r⁴     0','All eight biases below d.','Literal hidden plane impossible.']):
    f.text(.56,.66-.065*i,s,fontsize=12,color=red if i==4 else ink,weight='bold' if i>=5 else 'normal')
f.text(.556,.135,'Left endpoint ≈ −0.1309836883',color=steel,fontsize=11)
done(f,'10-section','The dashed parabola is the variance floor. Only the right endpoint gives the signed quarter turn on every varying name.')

import csv
periods=list(csv.DictReader(Path("periods.csv").read_text().splitlines()))
f=start('11','How long must a closed replay be?','One periodic orbit with uniform phase. Match every stationary word of the chosen length in the independent waiting process.')
a=f.add_axes([.09,.265,.43,.45]);grid(a,'Minimum persistent bits on one cycle')
for key,title,c in [('all','All-ready',teal),('opt','Uniform',blue)]:
    h=[r for r in periods if r['law']==key]
    for k,name,style in [('raw','words','-'),('name','names','--')]:
        a.plot(range(1,13),[int(z[k+'_bits']) for z in h],style,marker='o',ms=4,lw=2,c=c,label=title+' '+name)
a.set_xticks([1,2,4,6,8,10,12])
a.set_xlabel('Consecutive observations')
a.set_ylabel('Bits, rounded up')
legend(a)
f.text(.565,.72,'ALL-READY   /   TWO OBSERVATIONS',color=teal,weight='bold')
for i,(txt,co) in enumerate([
    ('Arrival denominator     11,341,040',steel),
    ('37,814,041,354,790,400 phases',ink),
    ('Names only     •     56 bits',steel),
    ('619,545,253,556,885,913,600 phases',ink),
    ('Complete words     •     70 bits',steel),
    ('Every extra word multiplies the minimum',teal),
    ('by 32 × 11,341,040² from here on.',teal)]):
    f.text(.565,.649-i*.071,txt,fontsize=12.6,color=co,weight='bold' if co==ink else 'normal')
done(f,'11-calendar','Each open process uses supplied fresh letters. These closed replay minima do not charge for fresh letters and cannot match every length at once.')
pdf.close()
