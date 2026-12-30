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
 'svg.hashsalt':'Obelisk-265','svg.fonttype':'none','axes.spines.top':False,'axes.spines.right':False})
stamp=datetime(2026,12,30,tzinfo=timezone.utc)
pdf=PdfPages('Plates.pdf',metadata={'CreationDate':stamp,'ModDate':stamp})
def start(n,title,subtitle):
    f=plt.figure(figsize=(14,8.4),facecolor=paper)
    f.text(.048,.936,'OBELISK    /    DECEMBER 21 FORK                                          FAIR ORBITS            •     '+n,fontsize=12,color=teal,weight='bold')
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
D=load('cycles');W=D[8];A=load('audit');M=load('memory')
opt=A['best'];old=A['prior'];s=np.array(list(map(int,opt['bits'])))
def pt(a,x,y,t,c,off=(8,8)):
    a.scatter(x,y,s=50,c=c,zorder=5)
    a.annotate(t,(x,y),xytext=off,textcoords='offset points',color=c,weight='bold')
f=start('01','The same packet supports different clocks','4,382 raw words    /    286 flats of mass 512    /    4,096 active words of unit mass    /    fixed address within a cycle')
a=ax(f,0,'Folded meridian    /    d = 6/7')
d=np.linspace(0,np.sqrt(61)/8,450);K=4/np.sqrt(3)
a.plot(K-np.sqrt(K*K-d*d),1-d,c=red,label='Crossing')
z=np.linspace(0,1,450)
a.plot(np.sqrt(1-z*z),1-z,c=teal,label='Sphere wall')
a.plot([0,0],[0,1],color=blue,lw=3,label='Folded cone')
a.axhline(1,c=ink,alpha=.4,ls=':')
pt(a,2/np.sqrt(147),1/7,'Counted  •  r² = 16/21',ink)
a.set(xlabel='Transverse radius  √U',ylabel='Height  1 − d',aspect='equal')
a.legend(frameon=False,loc='center right')
a=ax(f,1,'All nine-sign windows    /    512 phases')
a.plot(np.arange(512),W['states'],'.',ms=4,color=teal)
a.set(xlabel='Starting phase',ylabel='Window value, first bit most significant',xlim=(-6,518),ylim=(-7,520))
a.set_xticks([0,128,256,384,511]);a.set_yticks([0,128,256,384,511])
done(f,'01-packet','The weighted compression still has rank 4 on its cyclic span.  Along this particular phase cycle, the binary sign shifts span 265 dimensions.')
f=start('02','How the two halves fit together','Each row is 32 consecutive signs.   Teal = 1 (negative)    /    light = 0 (positive)    /    the last eight columns of each 16-bit block switch.')
for i,(t,bits) in enumerate([('First half',s[:256]),('Second half',s[256:]),('Binary sum',s[256:]^s[:256])]):
    a=f.add_axes([.105,.595-i*.21,.82,.172])
    a.pcolormesh(bits.reshape(8,32),cmap=mpl.colors.ListedColormap(['#dfebe7',teal if i<2 else red]),edgecolors=paper,lw=1)
    a.invert_yaxis();a.set_xticks([]);a.set_yticks([]);a.set_ylabel(t,labelpad=8,weight='bold')
    for j in range(8,32,8):a.axvline(j,c=ink,lw=1)
    for x in range(32):a.text(x+.5,8.92,str(x),ha='center',fontsize=9)
done(f,'02-halves','The opposite-phase difference repeats 0000000011111111.  Its eighth difference is constant one.  Its ninth vanishes, giving rank 256 + 9.')
f=start('03','One tree joins two synchronized sides','Circles label the initial windows as integers.   Edge labels give the shared phase of a last-bit flip.   Mirror each edge on the second side.')
a=f.add_axes([.04,.115,.92,.64]);a.axis('off')
xy={74:(7.5,3)}
for j,x in enumerate(W['A'][1:8]):xy[x]=(1.5+j*2,1.85)
# Spread the children under their own parents.
xy.update({330:(2.25,1.85),394:(7.55,1.85),426:(10.1,1.85),436:(11.3,1.85),181:(12.5,1.85),117:(13.7,1.85),85:(14.9,1.85)})
for j,x in enumerate(W['A'][8:]):xy[x]=(0.35+j*1.25+(j>=4)*.35,.48)
for x,y,j in W['tree']:
    u,v=xy[x];l,h=xy[y];a.plot([u,l],[v,h],c='#94adae',lw=1.5)
    a.text(u*.26+l*.74,v*.26+h*.74,str(j),ha='center',va='center',color=red,weight='bold',bbox=dict(fc=paper,ec='none',pad=1))
for x,(u,v) in xy.items():
    a.scatter(u,v,color=teal if x==74 else ink,s=1120,zorder=3)
    a.text(u,v,str(x),color=paper,ha='center',va='center',zorder=4,weight='bold')
a.text(11.05,.48,'16 pairs   •   15 mirrored joins\nFinal connection at 74 ↔ 75',size=13,color=teal,weight='bold')
a.set(xlim=(-.2,15.55),ylim=(0,3.5))
done(f,'03-tree','Every edge swaps incoming transitions at the same phase on both sides.  The root swap at phase zero closes a single fair 512-step cycle.')
f=start('04','Fairness and rank are separate tests','D is binary forward difference.    A cyclic trace of period 512 has rank r exactly when the first all-zero row is Dʳ.')
a=ax(f,0,'Weight of each successive difference')
for v,col,t in [(old,blue,'Report 22'),(opt,teal,'Optimum')]:
    a.plot(v['weights']+[0],lw=1.25,c=col,label=t);pt(a,v['rank'],0,str(v['rank']),col,(-34,4))
a.set(xlabel='Order of difference',ylabel='Number of ones',ylim=(-30,550));a.legend(frameon=True,loc='lower right',ncol=2,fontsize=9)
a=ax(f,1,'Exact cycle counts up to rotation    /    k = 5')
hist=A['small'][4]
a.bar(list(map(int,hist)),list(hist.values()),color=[teal]+[blue]*(len(hist)-1))
a.set_yscale('log',base=2);a.set_ylim(3,2100);a.set_xticks(range(21,32));a.set(xlabel='Binary rank',ylabel='Cycles');a.text(20.85,11,'8',weight='bold',color=teal)
done(f,'04-rank','At nine a two-bit change preserves rank 265 but leaves just 495 different windows.  The old and winning cycles both cover all 512.')
f=start('05','Lag counts certify the minimum','One orbit counted once per phase.   The parity of the number of joint negatives is a binary invariant of the measured return.')
a=ax(f,0,'Joint negatives among the 512 phases')
for v,col,t in [(old,blue,'Report 22'),(opt,teal,'Optimum')]:
    a.plot(range(1,33),v['counts'][1:33],'o-',ms=4,lw=1.35,c=col,label=t)
a.set(xlabel='Lag in full calls',ylabel='Joint count');a.legend(frameon=False,loc='upper right')
a=ax(f,1,'Parity over all lags    /    optimum')
a.grid(False)
a.pcolormesh(np.array(opt['counts']).reshape(16,32)%2,cmap=mpl.colors.ListedColormap(['#dce7e4',teal]),edgecolors=paper,lw=.6)
a.invert_yaxis();a.set_xticks([i+.5 for i in range(1,32,2)],list(range(1,32,2)));a.set_yticks([j+.5 for j in range(0,16,2)],list(range(0,512,64)))
a.set(xlabel='Lag modulo 32',ylabel='Starting lag of row')
done(f,'05-lags','Lags 1 through 8 give 128 in both traces.  Lag 9 gives 129 and 197.  At the optimum the only odd counts have odd residues from 9 to 23 modulo 32.')
f=start('06','The fastest word uses more private comparisons','Minimize F18 turns with F4 actors, dual access and supplied private preparation.    q is the comparison rank on the 265-dimensional orbit span.')
a=ax(f,0,'Sharp turn count')
q=np.arange(0,265,2)
a.plot(q,528-np.maximum(q-1,0),color=teal,lw=2.8)
for i,j,t,off in [(2,527,'527 at q = 2',(10,-4)),(256,273,'273 at 256',(-118,14)),(264,265,'265 at 264',(-85,-7))]:pt(a,i,j,t,ink,off)
a.set(xlabel='q',ylabel='F18 turns per call')
a=ax(f,1,'Minimum private dimension')
a.plot(q,np.where(q==0,257,np.maximum(256,q)),c=blue,lw=2.5)
pt(a,0,257,'257 at q = 0',ink);pt(a,256,256,'256',teal,(-36,7));pt(a,264,264,'264',ink,(-42,-2))
a.set(xlabel='q',ylabel='Dimension of boundary projections')
for a in f.axes:a.set_xticks([0,64,128,192,264])
done(f,'06-costs','The original one-pair menu admits q at most 2.  The high-rank implementations require extra live private comparisons.  Listener setup is separate.')
f=start('07','The exception at one live pair','The same binary rank 265 supports several private label counts.    Entropy below assumes a uniform phase in one active address.')
a=ax(f,0,'Private labels by fibre size')
names=['q = 0','q = 2\ncompact','q = 256','q = 264']
x=np.arange(4);s1=[256,252,256,512];s2=[128,130,128,0]
a.bar(x,s1,color=teal,label='Single phases');a.bar(x,s2,bottom=s1,color=blue,label='Pairs')
for i,v in enumerate(np.add(s1,s2)):a.text(i,v+9,str(v),ha='center',weight='bold')
a.set_xticks(x,names);a.set_ylim(0,650);a.legend(frameon=False,ncol=2,fontsize=10);a.set_ylabel('Distinct private labels')
a=ax(f,1,'Twin residues in the compact encoding')
a.axis('off')
labels=M['profiles'][-1]['labels']
for i in [8,9,264,265]:
    for j in [8,9,264,265]:
        if i<j and labels[i]==labels[j]:a.plot([i%256,j%256],[1-i//256,1-j//256],color=red,lw=3)
for i in [8,9,264,265]:
    l=i%256;v=1-i//256;a.scatter(l,v,s=1250,color=ink,zorder=3)
    a.text(l,v,str(i),ha='center',va='center',color=paper,zorder=4,weight='bold')
    a.text(l,v+.23*(2*v-1),'sign '+('−' if s[i] else '+'),ha='center',weight='bold',color=teal)
a.set(xlim=(7.65,9.35),ylim=(-.5,1.5))
a.text(8.5,-.45,'Each red edge shares one private label.',ha='center',color=red)
done(f,'07-labels','The compact solution has 252 singletons and 130 pairs.  Its private entropy is 8.4921875 bits.  At q = 264 every private state identifies its phase.')
f=start('08','A general law for k consecutive signs','The minimum is 2, 3, then 2ᵏ⁻¹ + k for k ≥ 3.    The curves compare linear incidence with an arbitrary phase lookup and the full space of phase labels.')
a=ax(f,0,'Orbit dimensions on a logarithmic scale')
k=np.arange(1,18);y=np.array([d['rank'] for d in D])
a.plot(k,2**k,c=ink,ls=':',label='Phase count')
a.plot(k,y,'o-',c=teal,ms=5,label='Fixed sign')
a.plot(k,2**(k-1)+1,c=red,ls='--',label='Free lookup')
a.set_yscale('log',base=2);a.set(xlabel='Order k',ylabel='Dimension or count');a.legend(frameon=False,loc='upper left')
a=ax(f,1,'Dimensions above half the period')
a.plot(k,y-2**(k-1),'o-',color=teal)
a.axhline(1,c=red,ls='--')
pt(a,9,9,'9 more than 256',ink)
a.set(xlabel='Order k',ylabel='Excess dimension')
for a in f.axes:a.set_xticks(range(1,18,2))
done(f,'08-orders','The parity argument excludes every smaller linear realization, even if exact frequencies are measured over a longer finite period.')
pdf.close()
