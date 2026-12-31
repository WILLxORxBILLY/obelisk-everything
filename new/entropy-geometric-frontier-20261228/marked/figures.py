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
 'svg.hashsalt':'Obelisk-marked','svg.fonttype':'none','axes.spines.top':False,'axes.spines.right':False})
stamp=datetime(2026,12,31,tzinfo=timezone.utc)
pdf=PdfPages('Plates.pdf',metadata={'CreationDate':stamp,'ModDate':stamp})
def start(n,title,subtitle):
    f=plt.figure(figsize=(14,8.4),facecolor=paper)
    f.text(.048,.936,'OBELISK    /    DECEMBER 21 FORK                                          MARKED RETURN            •     '+n,fontsize=12,color=teal,weight='bold')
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
f=start('01','One point before and after the fold','The original crossing has h = 1/7 and area 4π/147. The ink ring marks the return fault, with 114/121 of that area.')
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
    path(theta,((4/147)*(114/121)+(0 if i else d*d))**.5,z,ink,1.4,1)
    path(.22,np.array([0,v]),z,red,2,1)
    highlight(a,*point(.22,v,z),'√U' if i else 'r')
    if i:path(theta,2**-.5,0,gold,2,1)
    else:path(theta,d,z,blue,1.5,1)
    a.text(-1.21,1.28,['Apex at h = 1','Pole at d = 1'][i],color=blue,weight='bold')
done(f,'01-fold','Along a fixed depth the two areas agree by s ds = r dr. The gold circle is the limiting entropy equilibrium. No sampling rule is used.')

p=json.loads(Path('../data.json').read_text())
hz=json.loads(Path('../horizon.json').read_text())
def key(a,loc='best'):a.legend(frameon=False,loc=loc,fontsize=10)
def box(f,x,y,w,h,title,sub,c=teal):
    f.add_artist(FancyBboxPatch((x,y),w,h,boxstyle="round,pad=.006,rounding_size=.008",fc=c+'0F',ec=c,lw=1,transform=f.transFigure))
    f.text(x+.012,y+h*.62,title,color=c,weight='bold',fontsize=13)
    f.text(x+.012,y+h*.2,sub,fontsize=11)
def arr(f,x,y,u,v,c=steel):
    from matplotlib.patches import FancyArrowPatch
    f.add_artist(FancyArrowPatch((x,y),(u,v),arrowstyle='-|>',mutation_scale=15,color=c,lw=1.3,transform=f.transFigure))
f=start('02','One contact changes at every resident','X = 1 at phase 235. The E frame gives the same corrected output even though all six middle-hit flags flip.')
box(f,.05,.6,.235,.122,'Even taps · one source','0, 4, 2, 8, 6, 10    →    X')
box(f,.39,.6,.226,.122,'Calibrated input','Y = 63     •     Z = 51',blue)
box(f,.719,.6,.225,.122,'Corrected product','Q = X     •     reply = 1',red)
for x in [.295,.627]:arr(f,x,.661,x+.079,.661)
a=f.add_axes([.05,.138,.90,.397]);a.axis('off');a.set_xlim(0,12);a.set_ylim(0,4.5)
for j,(label,bits,color)in enumerate([('First · either','111111',steel),('Middle · Dwire','011111',blue),('Middle · lift','100000',red),('Difference','111111',teal)]):
    y=3.37-j*.91;a.text(0,y,label,weight='bold',color=color,va='center',fontsize=13)
    for k,t in enumerate(bits):
        x=2.7+k*1.12
        if not j:a.text(x,4.1,'v = '+str(1<<k),ha='center',fontsize=11)
        a.scatter(x,y,s=670,facecolor=color if int(t) else paper,edgecolor=color)
        a.text(x,y,t,ha='center',va='center',weight='bold',color=paper if int(t) else color)
    a.text(9.5,y,['v · u = 1','c₀ = 15 · X','c₁ = 60 · X','h = 51 · X'][j],va='center',fontsize=13,color=color)
done(f,'02-contact','The XOR is a pointwise comparison of two runs with aligned inputs. The native interface itself releases only a status and a gated scalar.')
f=start('03','Exactly two public linear readings can survive','Walsh sums for all 64 masks on the attained six-bit population. The only zero with both endpoint bits is mask 51.')
a=axis(f,0,'Signed sum by binary mask')
from matplotlib.colors import ListedColormap
v=np.array(p['M']).reshape(8,8)
a.grid(False);a.imshow(np.where(v==0,0,np.where(v>0,1,2)),cmap=ListedColormap(['#e5eeee','#9bdacc','#f7bfa7']),aspect='auto')
for i,m in enumerate(p['M']):
    a.text(i%8,i//8,str(m),ha='center',va='center',weight='bold'if m else 'normal',fontsize=11)
a.add_patch(Rectangle((2.5,5.5),1,1,fill=False,lw=2.5,ec=red));a.set_xticks(range(8));a.set_yticks(range(8),range(0,64,8));labels(a,'Add the column index','Mask at left edge')
a=axis(f,1,'240 maximal planes · overlap with the tag')
a.bar([0,1,2],[96,132,12],color=[teal,blue,red],width=.6)
for i,t in enumerate([96,132,12]):a.text(i,t+4,str(t),ha='center',weight='bold',fontsize=15)
a.set_ylim(0,160);a.set_xticks(range(3),['0 · recovers X','1 · one missing','2 · two missing']);labels(a,'Dimension shared with row F','Number of planes')
done(f,'03-recovery','A plane keeps the crossing precisely when its endpoint projection is invertible and it excludes mask 51. The tag supplies all four missing bits on 96 planes.')
f=start('04','A four-bit carrier with a nonuniform law','Each bar counts actual starts on one active name. The mounted X determines its tag. That tag determines only one of these two signs.')
for col,target in enumerate(['t','h']):
    a=axis(f,col,['Original comparison','Four-slide comparison'][col])
    e=np.array([p['tags'][x]for x in p['X']]);x=np.arange(16)
    n=np.bincount(e[np.array(p[target])==0],minlength=16)
    a.bar(x,n,color=teal,label='Positive');a.bar(x,np.array(p['nt'])-n,bottom=n,color=red,label='Negative')
    for j,k in enumerate(p['nt']):a.text(j,k+.7,str(k),ha='center',fontsize=9)
    a.set_xticks(x);a.set_ylim(0,47);a.legend(ncol=2,frameon=False,loc='upper center')
    labels(a,'Tag FX','Phase count')
done(f,'04-tag','Tag disclosure leaves 40027577/41425920 of the active variance for the isolated comparison and zero for the four-slide comparison.')
f=start('05','A held release loses its protection','One row per lag, one column per auxiliary tag. The 15 independent rows leave only constant randomized releases.')
a=axis(f,0,'Signed count by delay and tag')
mat=np.array([[sum(1-2*p['h'][(i+j)%512] for i,x in enumerate(p['X'])if p['tags'][x]==e) for e in range(16)]for j in range(15)])
a.grid(False);a.imshow(mat,cmap='BrBG',vmin=-36,vmax=36,aspect='auto')
for i,j in np.ndindex(mat.shape):a.text(j,i,str(mat[i,j]),ha='center',va='center',fontsize=7.8,color=ink if abs(mat[i,j])<20 else paper)
a.set_xticks(range(16));a.set_yticks(range(15));labels(a,'Tag FX','Tested delay')
a=axis(f,1,'Nonconstant deterministic splits remaining')
x=np.arange(1,6);a.plot(x,np.log2(1+np.array([528,38,1,1,0])),marker='o',c=teal,lw=2.5)
a.set_xticks(x);a.set_ylim(-.35,10.7);labels(a,'Consecutive tests starting at lag 0','log₂ (1 + number of splits)')
for i,n in enumerate([528,38,1,1,0]):a.text(i+1,np.log2(1+n)+.48,str(n),ha='center',weight='bold')
a.text(2.6,5.65,'Last split up to complement\n{0, 5, 11, 14}',color=red,weight='bold',fontsize=13)
done(f,'05-horizon','Teal counts favor the positive sign. Lag 4 has excess −12 on the last split. All 32,767 nonconstant tag cuts were tested once up to complement.')
f=start('06','The refusal itself changes the measured area','Reader Z = 0 throughout. Only the first input loses its four auxiliary coordinates before inversion in the damaged trial.')
a=axis(f,0,'Status law on the same 512 phases')
for j,(u,v)in enumerate([(256,256),(28,0),(228,256)]):
    a.barh(j,u,color=teal,height=.55);a.barh(j,v,left=u,color=red,height=.55)
    for k,z in enumerate([u,v]):
        if z:a.text((u if k else 0)+z/2,j,str(z),color=paper,ha='center',va='center',weight='bold',fontsize=9 if z<50 else 12)
a.set_yticks(range(3),['Clean','Pass','Refuse']);a.invert_yaxis();labels(a,'Positive starts in teal · negative in rust','')
a=axis(f,1,'Counted readings under refinement')
def g(x):
    end=(1+x)/2
    return -sum(a*np.log2(a) for a in [end,1-end]if a>0)
w=4/147
u=114/121;cc=121/128*g(7/121)
a.set_ylim(0,1.23)
for i,(name,vals,c) in enumerate([('Folded U / w',[1,u,0],teal),('Conditional C / w',[1,cc,0],blue),('Spectral S',[g((d*d+w*v)**.5)for v in [1,u,0]],gold)]):
    x=np.arange(3)+.25*(i-1);a.bar(x,vals,width=.22,color=c,label=name)
    for x0,v in zip(x,vals):a.text(x0,v+.03,format(v,'.3f'),fontsize=9,ha='center')
a.set_xticks([0,1,2],['Clean','Status only','Tag public']);a.legend(frameon=False,ncol=3,fontsize=9,loc='upper center')
done(f,'06-refusal','The failed cell has mean −7/121. Its induced signed rotation has infinite order. Only the status was exposed in this control.')

f=start('07','The price of an unchanged hit history','Left and right ingress roles are both calibrated. Each pair of slots is a symplectic plane. Orthogonal storage removes the cross-term.')
for i,e in enumerate([4,6,8]):
    y=.632-.2*i
    f.text(.05,y,str(e)+' extra',weight='bold',fontsize=16)
    f.text(.05,y-.043,['Shared','One pair shared','Separated'][i],color=steel,fontsize=12)
    for j in range(2):
        f.text(.25,y+.017-j*.068,'XY'[j],weight='bold',fontsize=13)
        for l in range(e//2):
            on=l in [0,1] if j==0 else l>=e//2-2
            color=[blue,teal][j] if on else '#dce7e6'
            f.add_artist(Rectangle((.283+.092*l,y-.068*j),.087,.054,color=color,transform=f.transFigure))
            if on:f.text(.326+.092*l,y+.017-j*.068,'pair '+str(l+1),color=paper,ha='center',weight='bold')
    f.text(.694,y+.012,['1,920 / 4,096','1,536 / 4,096','0 / 4,096'][i],color=red if i<2 else teal,weight='bold',fontsize=17)
    f.text(.694,y-.039,'minimum changed pairs',fontsize=11)
done(f,'07-histories','All three yield exactly the corrected scalar. If the same lift is compulsory on both roles, its original discrepancy Δ persists at every width.')
f=start('08','One total transport, forty-eight shortest words','Rank eight has no missing comparison dimension. Exact undo with an unknown actuator order still requires a history.')
a=axis(f,0,'Effective turns at X = 1')
a.set_xlim(-.55,3.55);a.set_ylim(-.5,1.7);a.set_xticks(range(4),range(1,5));a.set_yticks([0,1],['B','A']);a.grid(False)
for j,code in enumerate(['A','A2']):
    a.plot(range(4),[1-j]*4,lw=1,c=steel,zorder=0)
    for k,act in enumerate(p[code]):
        ok=k<(3 if j else 1)
        a.scatter(k,1-j,s=1650,ec=teal if ok else red,fc=teal if ok else paper)
        a.text(k,1-j,str(act),ha='center',va='center',weight='bold',color=paper if ok else red)
a.text(1.5,1.48,'Filled = hit     •     Open = silent',ha='center',color=steel);labels(a,'Actuator slot','')
a=axis(f,1,'129 prefix states if any cut may ask for undo')
a.bar(range(5),[1,8,24,48,48],color=[steel,blue,blue,teal,teal])
for i,k in enumerate([1,8,24,48,48]):a.text(i,k+1.5,str(k),ha='center',weight='bold')
a.set_xticks(range(5));a.set_ylim(0,56);labels(a,'Completed slots','Possible histories')
done(f,'08-order','At X = 1 the total result is 22. First-refusal positions are 2 and 4. At X = 15 every schedule hits throughout and ends at 240.')
f=start('09','Translating the sign against a fixed record','Color shows the fraction of the conditional variance removed at each lag. Darker rust means a larger loss. Zero is a quarter turn on every active cell.')
for k,(label,text)in enumerate([('15','Base comparison'),('60','Lift comparison'),('pair','Masks 1 and 40'),('book','Nonlinear code')]):
    a=f.add_axes([.214,.638-.151*k,.68,.103])
    data=[1-float(Q(v))for v in p['lag'][label]]
    a.imshow(np.array(data).reshape(8,64),aspect='auto',vmin=0,vmax=.05,cmap='OrRd')
    a.set_yticks([]);a.set_xticks([0,15,31,47,63]);a.tick_params(labelsize=9)
    f.text(.05,.694-.151*k,text,color=ink,weight='bold')
    f.text(.05,.663-.151*k,str(data.count(0))+' exact lags',color=teal)
    a.set_ylabel('0–7',rotation=0,labelpad=19,fontsize=9)
    for j,v in enumerate(data):
        if not v:a.scatter(j%64,j//64,s=5,color=teal)
done(f,'09-delay','Read in rows of 64 from top left. Teal dots mark exact lags. Color saturates at 5% loss. The two-reading code is exact only at 0 and 256.')
f=start('10','What each step of the December argument needs','Read downward. The middle column supplies the experiment that turns a comparison identity into a conditional signed loss.')
chains=[
 [('F00–04   •   Incidence','Attained cases and probes'),('F05–08   •   Original chart','Arms, area and fold'),('F09–10   •   Signed return','Loss, bias and quarter turn'),('F11   •   Hidden answers','Joint readings and cost')],
 [('Protected starting word','Paid taps on one phase'),('Calibrated transport','Shared lift and unit request'),('Same weights and sign','Name plus public transcript'),('Measured crossing','Every active cell is fair')],
 [('B06–10   •   Retained actor','Selection and attachment'),('B11–16   •   Legal future','Status, order and inverse'),('Closed service','Private carrier or new reply'),('Test after reuse','Delay and closure bounds')]]
for j,col in enumerate(chains):
    x=.052+.313*j;c=[blue,teal,red][j]
    for i,(a,b)in enumerate(col):
        y=.639-.17*i
        box(f,x,y,.261,.103,a,b,c)
        if i<3:arr(f,x+.13,y-.008,x+.13,y-.059,c)
for i in range(4):
    y=.69-.17*i
    arr(f,.322,y,.356,y)
    arr(f,.668,y,.635,y)
done(f,'10-dependencies','Arrows mark dependencies or checks. Incidence supplies no occurrence law. A product answer alone certifies neither the issuer nor the order of actual contacts.')
ds=json.loads(Path('../descent.json').read_text());z=ds['records'][9]
f=start('11','One conserved question, two kinds of record','Fresh projected ingress at each step. Every nonzero linear bank closed under D contains mask 51. A nonlinear record can stay fair.')
a=axis(f,0,'One chain under N = D + I')
a.set_xlim(-.9,6.2);a.set_ylim(-.8,6.3);a.axis('off')
for i,v in enumerate([1,33,8,60,3,51]):
    y=5.75-i
    a.text(-.85,y,str(v),va='center',color=red if i==5 else ink,weight='bold',fontsize=15)
    for k in range(6):
        a.scatter(k+.47,y,s=825,fc=(red if i==5 else teal)if v>>k&1 else '#e1eae9')
        a.text(k+.47,y,str(v>>k&1),va='center',ha='center',color=paper if v>>k&1 else steel)
    if i<5:a.annotate('',xy=(-.7,y-.76),xytext=(-.7,y-.16),arrowprops=dict(arrowstyle='->',color=steel))
a.text(-.8,-.43,'N⁵X = 51 (51 · X)    •    N⁶ = 0',color=red,weight='bold',fontsize=14)
a=axis(f,1,'A three-label record on the twelve D cycles')
a.set_xlim(-.7,7.55);a.set_ylim(-1.8,11.6);a.axis('off')
for i,cycle in enumerate(ds['orbits']):
    y=11-i
    a.plot(range(len(cycle)),[y]*len(cycle),lw=1,c=steel)
    for k,x in enumerate(cycle):
        a.scatter(k,y,fc=[teal,blue,red][z['labels'][x]],s=380,zorder=3)
        a.text(k,y,str(x),va='center',ha='center',color=paper,fontsize=10,zorder=4)
a.text(-.35,-1.5,'Label 0 stays fixed. Labels 1 and 2 exchange.',weight='bold',fontsize=12)
done(f,'11-conservation','Right, inputs in cycle order colored by public label. Each label is fair. The worst cell needs 25 X alternatives or 194 phase alternatives, both sharp.')
pdf.close()
