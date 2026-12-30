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
 'svg.hashsalt':'Obelisk-action','svg.fonttype':'none','axes.spines.top':False,'axes.spines.right':False})
stamp=datetime(2026,12,30,tzinfo=timezone.utc)
pdf=PdfPages('Plates.pdf',metadata={'CreationDate':stamp,'ModDate':stamp})
def start(n,title,subtitle):
    f=plt.figure(figsize=(14,8.4),facecolor=paper)
    f.text(.048,.936,'OBELISK    /    DECEMBER 21 FORK                                          ACTION AND MEMORY            •     '+n,fontsize=12,color=teal,weight='bold')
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

def ax(f,i,title):
    a=f.add_axes([.075+i*.48,.18,.39,.53],facecolor=paper)
    a.set_title(title,loc='left',pad=16,fontsize=14,color=ink,weight='bold')
    a.grid(True,axis='y',alpha=.18);a.set_axisbelow(True)
    return a
def load(k):return json.loads(Path('../'+k+'.json').read_text())
E=load('equilibrium')['views'];D=load('dynamics');M=load('menus')
from collections import Counter
def g(x):
    p=(1-np.clip(x,0,1))/2
    return -p*np.log2(p.clip(1e-100))-(1-p)*np.log2(1-p)
def bars(a,t,y,c):
    a.bar_label(a.bar(t,y,color=c,width=.68),weight='bold',padding=4)
    a.margins(y=.2)
def pt(a,x,y,t,c,pos=(8,6)):
    a.scatter(x,y,color=c,s=38,zorder=8,clip_on=False)
    a.annotate(t,(x,y),xytext=pos,textcoords='offset points',color=c,weight='bold',fontsize=10)
f=start('01','The December meridian and its fold','Coordinates are radius and height. The upper disk is a limit of the positive cell. Azimuth is fixed here.')
r=np.linspace(0,1,501);h=1-r;d=r*np.sqrt(1-3*r*r/64)
for i in [0,1]:
    a=ax(f,i,['Cone and unit cylinder','Folded hemisphere'][i])
    w=np.sqrt(1-r*r) if i else 1+0*r
    v=0*r if i else r
    a.fill_betweenx(h,v,w,color=teal,alpha=.07);a.plot(v,h,color=blue);a.plot(w,h,color=teal)
    a.plot(r*r*np.sqrt(3)/8 if i else r,1-d,c=red,lw=2)
    a.plot([0,1],[1,1],color=teal);a.set(xlabel='Transverse radius s' if i else 'Radius r',ylabel='Height  1 − d',xlim=(-.04,1.09),ylim=(-.04,1.09),aspect='equal')
    pt(a,2/np.sqrt(147) if i else 4/np.sqrt(21),1/7,'Counted',red,(10,5) if i else (-70,-16))
    pt(a,2**-.5,1,'Equilibrium',gold,(-56,-20))
    a.text(.25,.84,'Wall  r = 1' if i else 'r = d',color=teal if i else blue)
done(f,'01-meridian','Red curve   64U = 3r⁴     •     Counted   d = 6/7, h = 1/7, U = 4/147     •     Wall area   |dd| dθ on both surfaces.')
f=start('02','Five maxima on the upper disk','Axial entropy is one everywhere on this disk. At a fixed radius the conditional answer entropy fills the shaded band for freely chosen laws.')
a=ax(f,0,'Spectral and conditional readings')
a.fill_between(r,r*r,g(np.sqrt(1-r*r)),color=teal,alpha=.15);a.plot(r,g(r),color=blue,label='Spectral')
a.plot(r,g(np.sqrt(1-r*r)),color=teal,label='Conditional ceiling');a.plot(r,r*r,color=teal,ls=':',label='Conditional floor')
pt(a,2**-.5,g(2**-.5),'0.600876…',gold,(-92,1));a.legend(frameon=False,loc='upper right',bbox_to_anchor=(1.04,.48),fontsize=9);a.set(xlabel='Radius',ylabel='Bits')
a=ax(f,1,'A finite address near equilibrium')
def gap(x,y):
    return 1e6*(2*g(2**-.5)-(g(np.sqrt(1-x*x/(y*(512-y))))+(y*g(x/y)+(512-y)*g(x/(512-y)))/512))
e=np.arange(178,185)
for j,c in [(0,teal),(1,blue)]:
    z=e[e%2==j];a.plot(z,gap(z,256-j),'o-',color=c,label=['256 + 256','255 + 257'][j])
a.legend(frameon=False);pt(a,181,gap(181,255),'181   /   4.150 μbit',red,(-62,87))
a.set(xlabel='Imbalance of each orientation',ylabel='Shortfall in millionths of a bit')
done(f,'02-entropy','At the centre the sign is recoverable and spectral entropy peaks. On the rim the hidden sign and axial dephasing gain each reach one bit.')
f=start('03','The crossing and the literal plane','These observations on the same 4,382 words have identical d, U and r². The first signed defect moment separates them.')
for i,tag in enumerate(['old','repair']):
    a=ax(f,i,['294 names  /  original','264 names  /  H = 1 repair'][i])
    V=E[tag]
    y=list(map(lambda x:float(Q(x)),V['b']))
    bars(a,[f'b{j}' for j in range(5)],np.round(y,6),[blue,red,teal,teal,teal])
    a.set(ylim=(0,.036),ylabel='Signed residual moment')
    a.axhline(8/343,color=red,ls='--',lw=1)
    a.text(.95,.9,'b₁ / U = '+V['plane'],transform=a.transAxes,ha='right',weight='bold')
done(f,'03-return','Dashed target dU = 8/343. Repair mixes 25 formerly positive flat names into two labels. Every physical flat remains inactive.')
f=start('04','Maximum entropy leaves room for different actions','At the full packet optimum, each half-row contains 119 of its majority sign and nine of the other. Two exchanges preserve the signed matrices.')
for j,key in enumerate(['split','swap']):
    a=ax(f,j,['Each row spans eight raw dimensions','Each row spans nine raw dimensions'][j])
    a.grid(False)
    X=np.array(load('equilibrium')[key]).reshape(16,32)
    from matplotlib.colors import ListedColormap
    a.imshow(X,aspect='auto',cmap=ListedColormap([teal,'#8ccdb9',blue,'#adc2ed']),interpolation='nearest')
    for y in (0,8):
        a.add_patch(Rectangle((-.43,y-.43),1.9,.9,edgecolor=red,lw=2,fill=False))
    a.set(xlabel='Low five bits as an integer',ylabel='High four bits',yticks=range(0,16,2))
done(f,'04-fibres','Each colour marks one record cell. Red frames identify the changed words. Common hits in rank 534 fall from 2⁵²⁵ to 2⁵²⁴.')
f=start('05','How much can stay hidden at every delay?','Condition on one active address. No initial phase is supplied to the sign reader. Each test ends with one block of consecutive signs.')
a=ax(f,0,'Largest extra record preserving uniformity')
bars(a,list('123456789'),[int(np.log2(w['p']))for w in D['windows']],teal)
a.set(xlabel='Number of signs in the terminal block',ylabel='Retained bits',ylim=(0,6))
a=ax(f,1,'Preserving the scalar crossing')
x=np.arange(10);y=[float(Q(w['U']))for w in D['powers']]
a.plot(x,y,'o-',color=blue);a.axhline(4/147,ls='--',color=teal);pt(a,6,y[6],'64 labels',red,(-62,-24))
a.set(xlabel='Low phase bits retained',ylabel='U across all names',xticks=x,ylim=(-.001,.032))
done(f,'05-memory','With advance alone, arbitrary records can retain only phase modulo 32, 8, 2 or 1. At four signs the common kernel contains only constants.')
f=start('06','The actor alphabet depends on the carrier','At one address, both complete comparison spaces use rank 534. The prepared uniform cloud has the same 512 origins as the raw affine cloud.')
a=ax(f,0,'Full comparison menu  /  exponents')
bars(a,['Raw','Prepared'],[524,269],[teal,blue]);a.set_ylabel('log₂ of common effective choices')
a=ax(f,1,'Prepared probe histogram')
H=load('origin/spectrum')['multiplicities_by_weight_j']
if isinstance(H,dict):H=[H.get(str(i),0) for i in range(513)]
x=np.arange(513);y=np.array([int(v)/2**265 for v in H])
a.bar(x-256,y,color=blue,width=1.6);a.set(xlim=(-64,64),xlabel='Ones minus 256 in the 512 answers',ylabel='Fraction of all probes')
done(f,'06-actors','Average fourth return over probes   0 → 32,565 / 16,777,216. The centre alone remains balanced. The histogram is cropped to the central range.')
f=start('07','One original leaf separates the two charts','Apply the raw leaf-9 flip at the loaded boundary, advance ten times, then read the centre. Each row below is one starting parity.')
for i,key in enumerate(['lit','free']):
    a=ax(f,i,['Prescribed  /  511 required','Optimized  /  265 sufficient'][i])
    Q0=D[key];z=np.array([Q0[(Q0.index(q^1)+10)%512]&1 for q in Q0])
    for j,c in enumerate([teal,red]):
        a.step(np.arange(257),np.r_[0,np.cumsum(2*z[j::2]-1)],color=c,label=['Even','Odd'][j]+' starts    '+str(z[j::2].sum())+' negative')
    a.legend(frameon=False);a.axhline(0,c=steel,lw=.7);a.set(xlabel='Starting phases counted in each parity',ylabel='Negative count minus positive count')
done(f,'07-compiled','Odd multiplicity at both parities forces rank 511 on the left. On the right a fixed word of 387 turns lifts the original flip.')
f=start('08','Same sign histories, different reusable controls','Enumerate every odd address-preserving translation. The left panel counts pulses compatible with the existing prepared state.')
a=ax(f,0,'Fixed lifts at dimension 265')
bars(a,['Prescribed','Optimized'],[sum(w['lift']for w in M[k])for k in ['lit','free']],[red,teal])
a.set_ylabel('Pulses out of 256')
a=ax(f,1,'Invisible memory with the leaf-9 pulse')
for j,key in enumerate(['lit','free']):
    labels=M[key][0]['menu']
    a.bar(np.arange(4)+(j-.5)*.34,[np.log2(max(v for v in labels if v<=p))for p in [32,8,2,1]],.33,color=[red,teal][j],label=['Prescribed','Optimized'][j])
a.set(xticks=range(4),xticklabels=list('1234'),xlabel='Terminal window length',ylabel='Retained bits',ylim=(0,5))
a.legend(frameon=False);a.text(.47,.54,'Prescribed = 0 throughout',color=red,transform=a.transAxes)
done(f,'08-menus','All controls are optional. A lifted word may contain misses. Reusing expression arguments is a different execution contract.')
pdf.close()
