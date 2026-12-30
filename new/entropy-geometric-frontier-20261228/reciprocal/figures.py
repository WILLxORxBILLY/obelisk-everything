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
    f.text(.048,.936,'OBELISK    /    DECEMBER 21 FORK                                          RECIPROCAL SERVICE     •     '+n,fontsize=12,color=teal,weight='bold')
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
f=start('02','How often does a receiver get served?','Per-record probabilities, grouped where the weights coincide. The reference line is the proved unrestricted guarantee.')
a=f.add_axes([.165,.20,.43,.51])
grid(a,'Name masses  /  units of 1/294')
a.axvline(1,color=teal,lw=1.5,ls='--')
for j,v in enumerate(rows):
    for k,(col,marker) in enumerate(zip([blue,gold,teal],['o','s','D'])):
        a.scatter(num(v['p'][k])*294,6-j+.18*(1-k),marker=marker,s=49,color=col,
            label=['269 aligned','17 mixed','8 active'][k] if j==0 else None,zorder=4)
    a.scatter(num(v['minimum'])*294,6-j,marker='|',color=red,s=300,lw=2.2,
              label='Worst service' if j==0 else None,zorder=6)
a.set_ylim(-.5,6.5);a.set_xlim(0,2.06)
a.set_yticks(range(7),[r['label'] for r in rows[::-1]])
a.legend(loc='upper left',bbox_to_anchor=(-.23,-.138),ncol=4,frameon=False,fontsize=10,handletextpad=.2)
f.text(.634,.73,'Worst success',weight='bold');f.text(.799,.73,'Active name mass',weight='bold')
for j,v in enumerate(rows):
    f.text(.64,.666-.073*j,v['minimum'],color=colors[j],fontsize=12,weight='bold')
    f.text(.805,.666-.073*j,v['p'][2],fontsize=12)
f.text(.635,.118,'Fixed menu shortfall  17/12,696,684',color=red,weight='bold')
done(f,'02-weights','An active raw word has 1/512 of its name mass. With the idle actuator a matched active request succeeds only half the time.')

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
f=start('04','One bit distinguishes two sources of failure','Keep the same receiver for two independent arrivals. Let A indicate the first address hit. Measure K after the second arrival.')
a=f.add_axes([.055,.27,.44,.426]);a.axis('off')
for j,t in enumerate(['Miss','Blocked','Served']):
    a.text(.373+.231*j,1.01,t,ha='center',weight='bold')
for i in range(2):
    y=.56-.414*i
    a.text(.01,y+.18,'A = '+str(i),va='center',fontsize=14)
    for j in range(3):
        v=int(j==2 or (i and j==1))
        a.add_patch(Rectangle((.264+.231*j,y),.218,.36,color=teal if v else '#e6efef'))
        a.text(.373+.231*j,y+.18,str(v),ha='center',va='center',fontsize=18,color=paper if v else steel)
a.text(.62,.003,'K by second outcome',ha='center',color=steel)
f.text(.57,.706,'DIRECTIONAL TEST',color=teal,weight='bold')
f.text(.57,.63,'Pr(K = 1 | A = 1) ≤ Pr(K = 1 | A = 0)',fontsize=13,weight='bold')
f.text(.57,.55,'After a hit, count the next address hit.\nAfter a miss, count the next successful reply.',linespacing=1.6)
f.text(.57,.432,'Δ = Pr(AK) − Pr(A) Pr(K)',fontsize=14,weight='bold')
f.text(.57,.355,'   = Var(pᵢ)  +  α ∑ pᵢ (1 − pᵢ) ℓᵢ',fontsize=14,color=teal)
f.text(.57,.24,'α = ∑ pᵢ²    •    i has law p\nℓᵢ = average blocked probability at name i',linespacing=1.6)
f.text(.055,.135,'Δ = 0 exactly when every name is equally likely and every active word pivots.',fontsize=14,weight='bold')
done(f,'04-feedback','Assume positive support, a name-preserving action and a hold on first address miss. This test reads the trace without changing it.')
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
f=start('06','The clock determines the limit','Start at the all-ready packet law. Record mass changes only in these conditional ensembles. No new transition is executed.')
p0=np.repeat([num(x) for x in rows[2]['p']],D['groups'])
a=f.add_axes([.087,.25,.415,.45]);grid(a,'Active share over generations')
b=f.add_axes([.585,.25,.353,.45]);grid(b,'Relative spread after a mismatch')
t=np.arange(1601)
for idle in (False,True):
    p=p0.copy()
    if idle:p=np.r_[p[:286],np.repeat(p[286:]/2,2)]
    z=[];rat=[]
    for _ in t:
        z.append(sum(p[286:]))
        rat.append(p.max()/p.min()-1)
        p=p*(1-p);p/=sum(p)
    a.plot(t,z,c=blue if idle else teal,lw=2.5,label='Failed service, idle' if idle else 'Address mismatch')
    if not idle:
        b.semilogy(t,rat,c=teal,lw=2.5,label='Actual spread')
        b.semilogy(t,rat[0]*(292/293)**t,color=ink,lw=1.8,ls='--',label='Sharp upper bound')
a.set_yticks([4/147,6/155,8/151],['4/147','6/155','8/151'])
a.axhline(6/155,color=red,ls='--',label='Physical name law')
for u in [a,b]:
    u.legend(loc='upper center',bbox_to_anchor=(.5,-.245),fontsize=10,ncol=2,frameon=False)
    u.set_xlabel('Generation');u.set_xlim(0,1600)
b.set_ylabel('max / min − 1')
done(f,'06-clocks','Each generation requires two independent copies of the prior conditional law. Contraction factors are 292/293 and 300/301 respectively.')
f=start('07','How close can a competing law come?','Shortfall below 1/294 on a log scale. The optimum is zero and has no log coordinate.')
a=f.add_axes([.227,.232,.411,.48])
grid(a,'Gap to unrestricted service')
K=2**23*(2**24-1);degree=2**23*(2**23-1)
def gap(n):return Q(1,294)-Q(n//294,n)
gaps=[(v['label'],Q(1,294)-Q(v['minimum']),colors[j]) for j,v in enumerate(rows) if j]
gaps+=[('Nine-tick disguise',Q(1,294)-Q(2,890),gold),('One kind *',gap(K),ink),('Ordered pair *',gap(K*degree),ink)]
a.set_xscale('log');a.set_xlim(1e-30,1e-2);a.set_ylim(-.55,len(gaps)-.45)
a.set_xticks([10.**i for i in range(-30,0,4)])
a.set_yticks(range(len(gaps)),[v[0] for v in gaps[::-1]])
for j,(_,x,c) in enumerate(gaps):
    y=len(gaps)-j-1
    a.plot([1.e-30,float(x)],[y,y],c=c,lw=2)
    a.scatter(float(x),y,c=c,s=55,zorder=3)
    a.text(1.05,y,str(x),transform=a.get_yaxis_transform(),va='center',fontsize=10,color=c,weight='bold')
f.text(.66,.748,'Exact shortfall',weight='bold',fontsize=12)
f.text(.05,.115,'Four slots + full pivot     0',color=teal,weight='bold',fontsize=13)
f.text(.348,.115,'* Sharp partition bounds, even granting perfect service at a match.',color=steel)
done(f,'07-gaps','The last two assume uniform sampling over generated kinds or positive ordered pairs with an unrestricted deterministic partition, no extra bits.')
w=json.loads(Path('occupation.json').read_text())
f=start('08','A common address starts more waits but leaves sooner','One independent arrival stream. Count each guest tick once, including the closing hit. The next block starts with a fresh word.')
a=f.add_axes([.092,.232,.41,.47]);grid(a,'Active share of the waiting receivers')
for m,col,title in [('hit',teal,'Through first hit'),('idleReply',blue,'Through idle reply')]:
    a.plot(t,w['curves'][m]['activeFloat'],color=col,lw=2.5,label=title)
a.axhline(6/155,color=red,ls='--',label='Incoming law')
a.set_yticks([4/147,6/155,8/151],['4/147','6/155','8/151'])
a.set_xlim(0,1600);a.set_xlabel('Attempted guest number from zero')
a.legend(loc='upper center',bbox_to_anchor=(.5,-.205),ncol=2,frameon=False,fontsize=10)
f.text(.557,.735,'THE RETURN CLOCK',color=teal,weight='bold')
for i,line in enumerate(['At starts       mass pᵢ','Mean wait     1 / pᵢ attempts','At ticks         mass 1 / 294','Raw ratio     512 to 1','All-ready contraction   132977/133424',
                         'Idle reply waits average 302 attempts.','Idle clock contraction   1237/1240']):
    f.text(.557,.67-i*.057,line,fontsize=12,color=teal if i in (2,3,4) else blue if i>=5 else ink)
f.text(.557,.19,'Added test on reply blocks',weight='bold',fontsize=12)
f.text(.557,.135,'Replies per attempt ≥ first address hit rate',fontsize=11)
done(f,'08-occupation','This is a clock on the original independent stream. The waiting population becomes uniform over the matching cells. The arriving population is unchanged.')
pdf.close()
