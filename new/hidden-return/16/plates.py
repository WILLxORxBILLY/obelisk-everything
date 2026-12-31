"""Deterministic vector, print, and web versions of the five plates."""
import csv
import json
from fractions import Fraction as F
from pathlib import Path
import matplotlib as mpl
mpl.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import FancyBboxPatch
from matplotlib.backends.backend_pdf import PdfPages
import numpy as np

out=Path("atlas")
paper="#fcfaf5"
ink="#182e43"
teal="#006d67"
rust="#b84625"
shade="#dae5e9"
dim="#496076"
plum="#684893"
mono="DejaVu Sans Mono"
mpl.rcParams.update({'figure.facecolor':paper,'axes.facecolor':paper,'text.color':ink,
    'axes.labelcolor':ink,'xtick.color':dim,'ytick.color':dim,'axes.edgecolor':shade,
    'axes.spines.top':False,'axes.spines.right':False,'axes.spines.left':False,
    'font.family':'DejaVu Sans','font.size':12,'svg.hashsalt':'return16','pdf.fonttype':42})

def rows(name):
    with Path("data",name+".csv").open() as f:
        return list(csv.DictReader(f))

def plate(num,title,subtitle):
    f=plt.figure(figsize=(13,8))
    f.text(.056,.926,'OBELISK    /    HIDDEN HISTORY                                      RESEARCH  16',
           family=mono,weight='bold',color=teal,fontsize=11)
    f.text(.945,.926,f'{num:02d}   /   05',ha='right',family=mono,color=dim,fontsize=11)
    f.text(.055,.838,title,fontsize=26,weight='bold')
    f.text(.056,.783,subtitle,fontsize=13,color=dim)
    return f

def footer(f,s):
    f.add_artist(plt.Line2D([.056,.944],[.099,.099],color=shade,transform=f.transFigure))
    f.text(.056,.046,s,fontsize=11,color=dim)
    return f

def field(f,x,title,width=.39,h=.43,y=.214):
    ax=f.add_axes([x,y,width,h])
    ax.set_title(title,loc='left',pad=18,size=14,color=ink,weight='bold')
    ax.grid(axis='y',lw=.8,color=shade)
    ax.tick_params(length=0,pad=6)
    return ax
def load(n):return json.loads(Path('data',n+'.json').read_text())
def arr(x):return np.vectorize(lambda v:float(F(v)))(x)

def prime():
    f=plate(1,'Three pair checks can all pass','Keep the other seven moments fixed. At p = 5 the only change is the request for the next C reading.')
    r=load('residual')['samples'][0]
    a=field(f,.072,'The same preparation must fit all three',.402)
    a.axis('off')
    for i,(l,row) in enumerate([('Valid',r['x']),('Broken',r['no'])]):
        a.text(.33+.41*i,.98,l,weight='bold',color=[teal,rust][i],ha='center')
        for j,key in enumerate(['g, c','c, i','g, i','g, c, i']):
            good=i==0 or j<3
            y=.57-j*.154
            if not i:a.text(-.01,y,key,va='center')
            a.add_patch(FancyBboxPatch((.18+i*.41,y-.044),.3,.088,boxstyle='round,pad=.01',lw=0,fc=teal if good else rust))
            a.text(.33+.41*i,y,'Possible' if good else 'Impossible',color='white',ha='center',va='center')
        a.text(.33+.41*i,.824,'   '.join(row[j] for j in [7,2,9]),ha='center',size=11,family=mono)
    a.text(-.01,.824,'g c i',size=11)
    a=field(f,.55,'Least costs on the valid family',.374)
    p=np.array([r['p'] for r in load('residual')['samples']])
    a.plot(p,2*p,'o-',color=rust,label='Wait order  2p')
    a.plot(p,2*p-1,'s--',color=teal,label='C rank  2p − 1',ms=4)
    a.plot(p,p*0+2,color=plum,label='One BC test  ≤ 2 modes')
    a.set(xlabel='Prime p',xticks=p,ylim=(0,65))
    a.legend(frameon=False,loc='upper left',fontsize=11)
    return footer(f,'Each teal cell allows its own cyclic mixture. Requiring the same mixture adds a constraint that no pair sees.')
def modes():
    f=plate(2,'Losing a mode changes a tested lag','The paired law at p = 7 has 13 C frequencies on 14 dates. An even projection keeps the modes whose order divides q.')
    r=load('residual')['samples'][1]
    N=r['order'];energy=np.zeros(N)
    for w,A,C,B in r['plan']:
        energy+=float(F(w))*np.abs(np.fft.fft([1 if v=='+' else -1 for v in C])/N)**2
    a=field(f,.078,'C amplitudes   /   projection at q = 6')
    a.bar(range(N),np.sqrt(energy),color=[teal if i*6%N==0 else rust for i in range(N)])
    a.set(xticks=range(N),xlabel='Frequency index',ylabel='Root mean square')
    a.annotate('Missing alternating mode',xy=(7,0),xytext=(3,.51),arrowprops=dict(color=dim,arrowstyle='->'),size=11)
    a=field(f,.556,'Residuals before replacing C',.378)
    q,_,R=zip(*r['errors'])
    for v,name,c,m in zip(arr(R).T,['g','c','i'],[rust,teal,plum],['s','o','x']):
        a.plot(q,v,color=c,label=name,marker=m,ms=10 if name=='c' else 6,linestyle='--' if name=='i' else '-')
    a.set(xlabel='Even modulus q',xticks=q,ylabel='Required minus projected')
    a.legend(frameon=False,ncol=3,loc='center left')
    return footer(f,'Teal frequencies survive at q = 6. On the right c and i coincide. The proof excludes every cheaper replacement, including other spectra.')
def pump():
    f=plate(3,'Why the start flag cannot return','Compare two verdicts on the same repeated a. The legal alphabet has no inverse key and the decoder sees no date.')
    a=field(f,.057,'A four-point physical orbit',.391,h=.5,y=.175)
    a.axis('off');a.set(xlim=(-1.45,1.45),ylim=(-1.48,1.5))
    pt=[(0,1),(1,0),(0,-1),(-1,0)]
    for i,(x,y) in enumerate(pt):
        a.annotate('',xy=pt[(i+1)%4],xytext=(x,y),arrowprops=dict(color=dim,arrowstyle='->',lw=2,shrinkA=23,shrinkB=23))
        a.scatter(x,y,s=1450,color=teal if not i else ink,zorder=2)
        a.text(x,y,str(i),color='white',size=15,ha='center',va='center')
    a=field(f,.507,'One point, two incompatible verdicts',.424)
    a.grid(False)
    for j,(name,row) in enumerate([('Genuine start',[0]),('Orbit at blank',[0,4,8]),('Even phase',list(range(0,9,2)))]):
        for i in range(9):
            a.scatter(i,2-j,s=470,color=shade if i not in row else rust if j==1 and i else teal)
            a.text(i,2-j,'1' if i in row else '0',color='white' if i in row else ink,va='center',ha='center',size=11)
        a.text(-.19,2-j+.36,name,size=11,weight='bold')
    a.set(xticks=range(9),xlabel='Deliveries received',xlim=(-.49,8.49),ylim=(-.5,2.75),yticks=[])
    return footer(f,'An irreversible flag needs two points. Any finite permutation eventually returns to blank. Parity survives on a two-point reversible orbit.')
def ages():
    f=plate(4,'What it costs to stop without a clock','The rim query needs three of ten taps. Each missed receipt sends a common failure symbol. Remaining calls are still due.')
    for k in range(2):
        a=field(f,.076+.472*k,['Four folds and ten reads','Four folds and three reads'][k])
        r=load('aperture')['rim']
        if k:r=r['select']
        labels=['·']+['F' if j<0 else str(j) for j in r['jobs']]
        d=np.array(r['levels']);b=np.cumsum(d)-d;x=np.arange(len(d))
        a.bar(x,d,color=teal,label='Clean')
        a.bar(x,b,bottom=d,color=plum,label='Failed')
        for i,j in enumerate(b+d):a.text(i,j+.56,str(j),color=dim,ha='center',size=10)
        a.set(xticks=x,xticklabels=labels,ylim=(0,(b+d)[-1]*1.16),xlabel='Fold or zero-based tap index',ylabel='Points needed here')
        a.text(.01,.88,f"Driven  {r['total']}     Issuer  {r['autonomous']}",weight='bold',transform=a.transAxes)
        a.legend(frameon=False,ncol=2,loc='upper left',bbox_to_anchor=(-.02,.84),fontsize=11)
    return footer(f,'Sum teal counts for the driven register. Sum whole columns for the issuer. A fault preserves the pre-failure point and advances age.')
def ref():
    f=plate(5,'The price of a record left outside','Uniform launch over 1,024 tables. The same acquisition can support very different signed periods and purification losses.')
    d=load('aperture');keys=['blind','first','rim','last','cut','menu','complete']
    a=field(f,.076,'Signed period by terminal partition',.403)
    a.axis('off')
    for j,k in enumerate(keys):
        z=d[k];y=.845-.135*j
        a.text(0,y,k.title(),size=12);a.text(.32,y,'  '.join(z['bias']),family=mono,size=11)
        a.text(.9,y,str(z['period'] or '∞'),size=15,color=rust if not z['period'] else teal,ha='center',weight='bold')
    for x,s in [(0,'Query'),(.32,'Cell means'),(.82,'Order')]:a.text(x,.98,s,size=11,weight='bold',color=dim)
    a=field(f,.546,'Maximum squared reference overlap',.385)
    x=np.arange(len(keys));v=arr([d[k]['score'] for k in keys])
    a.barh(x,v,color=teal)
    for i,k in enumerate(keys):a.text(v[i]+.025,i,d[k]['score'],va='center',color=ink,size=11)
    a.set(yticks=x,yticklabels=[k.title() for k in keys],xlim=(0,1.15),ylim=(6.64,-.66),xlabel='Entanglement fidelity')
    return footer(f,'Signed recurrence tests a rotation of functions. The reference tests coherence across labels. Neither runs the physical folds backward.')
if __name__=='__main__':
    with PdfPages(out/'Atlas-16.pdf',metadata={'CreationDate':None,'Title':'Can a prediction return? • Hidden return 16'}) as pdf:
        for i,fn in enumerate((prime,modes,pump,ages,ref),1):
            fig=fn()
            fig.savefig(out/f'{i:02}.png',dpi=140)
            fig.savefig(out/f'{i:02}.svg',metadata={'Date':None})
            pth=out/f'{i:02}.svg'
            pth.write_text('\n'.join(line.rstrip() for line in pth.read_text().splitlines())+'\n')
            pdf.savefig(fig)
            plt.close(fig)
