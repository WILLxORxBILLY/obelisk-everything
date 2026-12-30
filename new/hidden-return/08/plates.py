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
    'font.family':'DejaVu Sans','font.size':12,'svg.hashsalt':'return8','pdf.fonttype':42})

def rows(name):
    with Path("data",name+".csv").open() as f:
        return list(csv.DictReader(f))

def plate(num,title,subtitle):
    f=plt.figure(figsize=(13,8))
    f.text(.056,.926,'OBELISK    /    HIDDEN HISTORY                                      RESEARCH  08',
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
from matplotlib.colors import LinearSegmentedColormap
def simple(ax):
    ax.set(xlim=(0,1),ylim=(0,1));ax.axis('off')
def box(ax,x,y,text,color='#d6eae5',w=.24):
    ax.add_patch(FancyBboxPatch((x-w/2,y-.066),w,.132,boxstyle='round,pad=.009',fc=color,ec='none',zorder=3))
    ax.text(x,y,text,size=12,weight='bold',ha='center',va='center',zorder=4)
def edge(ax,x,y,u,v,c):
    ax.annotate('',xy=(u,v),xytext=(x,y),arrowprops=dict(arrowstyle='-|>',color=c,lw=2.4,mutation_scale=14))
from fractions import Fraction
def number(s):return float(Fraction(s))
def get(k):return json.loads(Path('data',k+'.json').read_text())
def start():
    d=get('sync')
    f=plate(1,'Every private row starts at entry','A single public wait returns to the same legal vertex. Only the conditional distribution selects an origin.')
    a=field(f,.109,'Elapsed coordinate by mark',.368,.41,.237)
    a.grid(False)
    a.imshow([[number(x) for x in r] for r in d['rows']],aspect='auto',
        cmap=LinearSegmentedColormap.from_list('green',[paper,'#8acbbe',teal]))
    a.set(xticks=range(4),yticks=range(4),xlabel='Date modulo four',ylabel='Marked date')
    for i,row in enumerate(d['rows']):
        for j,x in enumerate(row):
            a.text(j,i,x,color=paper if x=='1' else ink,ha='center',va='center',size=15)
    a.add_patch(plt.Rectangle((1.53,.54),.94,.92,fill=False,ec=rust,lw=2.6))
    a=field(f,.57,'Start at date one',.36,.41,.237)
    v=list(map(number,d['rows'][1]))
    a.plot(v*2,'o-',color=teal,lw=2.5)
    a.axhline(sum(v)/4,c=plum,lw=2,ls='--')
    a.scatter(2,v[2],s=54,color=rust,zorder=4)
    a.text(2.25,.61,'1/2',color=rust)
    a.text(3.05,.89,'Mean 15/32',color=plum,ha='center')
    a.set(xticks=range(8),ylim=(0,1.1),xlabel='Date',ylabel='Within the unit')
    return footer(f,'At date two the selected row has joint event mass 1/288. This includes the 1/4 mark and the 1/36 conditional unit.')
def charges():
    f=plate(2,'A false exit can survive three steps','Start with counter four. A proposed zero branch takes 1/1024 of the mass. The endpoint test fails only at the fourth transition.')
    d=get('drain')
    for i,(k,title,yl) in enumerate([('endpoint','Local endpoint test','y − 2x + c'),('credit','Score at the remaining depth','Doubled score F')]):
        a=field(f,.106+i*.469,title,.352)
        for word,color,ls in [('ok4',teal,'o-'),('bad4',rust,'s--')]:
            a.plot([number(z[k]) for z in d[word]],ls,color=color,lw=2.2,ms=7,mfc=paper if word=='bad4' else teal)
        a.set(xlabel='Transitions from the test',ylabel=yl,xticks=range(5),ylim=(-.3,.98) if not i else (-.55,.12))
        a.text(.05 if not i else .36,.1 if not i else .52,'First visible violation' if not i else 'Negative from the next date',transform=a.transAxes,color=rust)
    return footer(f,'Teal follows the honest branch. Orange proposes a split. At date four the endpoint is −225/1024. The proof charges the entire exit.')
def spectra():
    f=plate(3,'A private input must agree on every orbit','Both bits have mean 1/4. Removing either condition permits different orbit frequencies on the same preparation.')
    d=get('frequency')
    for i,key in enumerate(('4','apart','tied')):
        a=field(f,.091+.30*i,['Both tests','No balance','No cross test'][i],.241)
        R=d[key]
        vals=[number(R['q'])**2,number(R['product']),1/16 if not i else 1/4]
        a.set(ylim=(0,.31),xticks=range(3),xticklabels=['q²','Product','Mean r²'],yticks=[0,1/16,1/8,3/16,1/4],
            yticklabels=['0','1/16','1/8','3/16','1/4'])
        a.bar(range(3),vals,color=[teal,plum,teal if not i else rust],width=.6)
        for j,v in enumerate(vals):a.text(j,v+.012,str(F(v)),ha='center',size=11)
    return footer(f,'Here r is the first bit’s orbit frequency. Without balance the joint product need not equal its second moment. Without the cross test both can be too large.')
def returns():
    f=plate(4,'Elapsed mass distinguishes a halt from a wrap','Each ordinary transition halves the mass. A legal halt authorizes a reset. A finite permutation must return exactly.')
    for i,key in enumerate(('halt','long')):
        a=field(f,.104+i*.47,['Halt before return','No halt before return'][i],.35)
        R=get('age')[key]
        for k,ls,c in [('needed','o-',teal),('shown','s--',rust)]:
            vals=list(map(number,R[k]))
            a.plot(vals,ls,color=c,lw=2.4,mfc=paper if k=='shown' else c)
        a.set(xticks=range(len(vals)),xlabel='Physical date',ylabel='Elapsed coordinate',ylim=(-.05,1.13))
        a.text(.24,.67,['Both restore one','Need 1/512, get one'][i],color=teal if not i else rust,transform=a.transAxes)
    return footer(f,'The proposed cycle is orange. The required law is teal. Through first halt H the dyadic sizes alone require at least H + 2 seeds.')
def decision():
    f=plate(5,'The first exceptional positive delay matters','One initial vertex, two fair binary releases, one actual undo and no fresh randomness. The tail guard is constant.')
    for i,k in enumerate(['Periodic from delay one','Periodic from delay two']):
        a=field(f,.06+i*.454,k,.418,.5,.175);simple(a)
        a.text(.02,.87,'Post-undo delay',size=11,color=dim)
        for j in range(6):
            x=.093+j*.16
            a.text(x,.77,str(j) if j<5 else '5+',ha='center',size=11)
            box(a,x,.64,'local' if j==0 else 'step' if i and j==1 else 'tail',
                '#e3e3ef' if j==0 else '#f7d7c9' if i and j==1 else '#d4ebe4',.13)
        a.text(.02,.38,['Decidable','Undecidable'][i],weight='bold',size=20,color=[teal,rust][i])
        a.text(.02,.25,['Saturate positive delays.','One isolated comparison carries'][i],size=13)
        a.text(.02,.16,['Solve a finite table problem.','the successor equations.'][i],size=13)
    return footer(f,'The right-hand class has no computable flat-window cutoff. With fixed names the rational input probabilities can vary along one polynomial curve.')
if __name__=='__main__':
    with PdfPages(out/'Atlas-08.pdf',metadata={'CreationDate':None,'Title':'Synchronized computation • Hidden return 08'}) as pdf:
        for i,fn in enumerate((start,charges,spectra,returns,decision),1):
            fig=fn()
            fig.savefig(out/f'{i:02}.png',dpi=140)
            fig.savefig(out/f'{i:02}.svg',metadata={'Date':None})
            pth=out/f'{i:02}.svg'
            pth.write_text('\n'.join(line.rstrip() for line in pth.read_text().splitlines())+'\n')
            pdf.savefig(fig)
            plt.close(fig)
