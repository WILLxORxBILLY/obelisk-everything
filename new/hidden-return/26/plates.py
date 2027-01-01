"""Generate six research plates from exact replay data. No geometry inferred."""
import json
import os
os.environ['SOURCE_DATE_EPOCH']='1798588800'
from pathlib import Path
from fractions import Fraction
import matplotlib as mpl
mpl.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import FancyArrowPatch,Circle
from matplotlib.backends.backend_pdf import PdfPages
import numpy as np
from collections import Counter
D=json.load(open('data/results.json'))
base=Path('atlas')
ink='#132d46';sub='#456078';green='#006a67';red='#b54420';violet='#57418a';white='#fcfaf4';gray='#d0dfe4';blue='#245c8c'
mpl.rcParams.update({'figure.facecolor':white,'axes.facecolor':white,'text.color':ink,'font.size':13,
 'axes.edgecolor':gray,'axes.labelcolor':ink,'axes.spines.top':False,'axes.spines.right':False,
 'xtick.color':sub,'ytick.color':sub,'axes.titleweight':'bold','axes.titlelocation':'left',
 'svg.hashsalt':'HR26','pdf.fonttype':42,'axes.titlecolor':ink})
def start(i,title,subtitle):
    f=plt.figure(figsize=(14,8))
    f.text(.045,.943,'OBELISK     /     HIDDEN RETURN      +      26',weight='bold',size=11,color=green)
    f.text(.955,.943,f'PLATE     {i:02d}   /   06',ha='right',size=11,color=sub)
    f.text(.044,.842,title,fontsize=29,family='DejaVu Serif')
    f.text(.045,.785,subtitle,color=sub,fontsize=14)
    return f
def end(i,foot):
    f.text(.045,.045,foot,color=ink,fontsize=12)
    f.add_artist(plt.Line2D([.045,.955],[.095,.095],color=gray,transform=f.transFigure))
    book.savefig(f)
    f.savefig(base/f'{i:02d}.svg',metadata={'Date':None})
    f.savefig(base/f'{i:02d}.png',dpi=144)
    plt.close(f)
def plane(at):return f.add_axes(at)
def label(ax,t):ax.set_title(t,pad=18,size=16)
from matplotlib.patches import Rectangle,FancyBboxPatch
import csv
def axes():return plane([.103,.212,.359,.46]),plane([.588,.212,.354,.46])
def style(a,x,y):
    a.set_xlabel(x,labelpad=7);a.set_ylabel(y,labelpad=7)
    a.grid(color=gray,lw=.75);a.set_axisbelow(True)
def q(r):return float(Fraction(str(r)))
def nums(rows,k):return np.array([q(r[k])for r in rows])
def chip(ax,x,y,w,top,bottom,color=green):
    ax.add_patch(FancyBboxPatch((x,y),w,.245,boxstyle='round,pad=0.009,rounding_size=.015',ec=color,fc=white,lw=1.5))
    ax.text(x+.016,y+.149,top,weight='bold',color=color,fontsize=15)
    ax.text(x+.016,y+.053,bottom,color=ink,fontsize=12)
def arrow(a,x,y,u,v):
    a.add_patch(FancyArrowPatch((x,y),(u,v),arrowstyle='-|>',mutation_scale=18,lw=1.6,color=sub))
L=D['L'];m=q(D['values']['mid'][0]);ctrl=q(D['control'][0])
with PdfPages(base/'Atlas-26.pdf') as book:
    f=start(1,'A common test for two kinds of memory','All finite sizes  /  Rational preparation, wait maps and readout  /  Supremum over every word')
    a=plane([.043,.16,.915,.51]);a.set_axis_off()
    chip(a,.015,.669,.263,'Quantum device','CPTP waits  ·  optimal read')
    chip(a,.364,.669,.265,'Two ends of a loop','Retain the peripheral space')
    chip(a,.716,.669,.265,'One scalar equality','Does the series give m?',red)
    chip(a,.716,.103,.265,'Fibonacci score','Protect every wrong letter')
    chip(a,.364,.103,.265,'Contracting update','Rational affine recursion')
    chip(a,.015,.103,.263,'Classical device','Finite stochastic compiler')
    for x,u in [(.29,.354),(.64,.706)]:
        arrow(a,x,.79,u,.79);arrow(a,u,.226,x,.226)
    arrow(a,.85,.65,.85,.36);arrow(a,.144,.36,.144,.65)
    a.text(.50,.494,'Existence is equivalent. The dimension may change.',ha='center',weight='bold',color=violet)
    end(1,'Proved implications run clockwise. The orange equality is open. A classical model embeds diagonally in a quantum one.')
    f=start(2,'Every wrong letter costs signal','Reverse the word and compare it with L. The slope of the matched read selects the required next branch.')
    a,b=axes();t=D['slopes'][:32];n=nums(t,'n');sep=nums(t,'sep');colors=[red if r['expected']=='B' else green for r in t]
    a.vlines(n,0,nums(t,'t')-q(D['T'][0]),color=colors,lw=2)
    a.scatter(n,nums(t,'t')-q(D['T'][0]),color=colors,s=32,zorder=3);a.axhline(0,color=ink,lw=1)
    label(a,'Which side of T?');style(a,'Matched letters k','Signed slope difference')
    a.text(.04,.94,'B above',color=red,transform=a.transAxes,bbox=dict(facecolor=white,edgecolor='none',alpha=.9)) ;a.text(.04,.05,'A below',color=green,transform=a.transAxes,bbox=dict(facecolor=white,edgecolor='none',alpha=.9))
    b.semilogy(n,nums(t,'bound'),color=violet,label='Certified floor',lw=2)
    b.scatter(n,sep,c=colors,label='Actual distance',zorder=3)
    label(b,'Even a near tie has a price');style(b,'Matched letters k','Absolute difference  ·  log scale');b.legend(frameon=False)
    end(2,'T = σ(complement of z). The distance floor is 4⁻ᵏ / 50. The induced signal loss is at least 8⁻ᵏ / 65,536 for a mismatch.')
    f=start(3,'How to recognize one extreme address','Every row has a unique best count. The rational penalty compares two evaluations on the supplied history.')
    a,b=axes();rows=18
    def score(n,k):return sum(j*j-3*n*j+n*n for j in range(1,k+1))
    h=np.full((rows+1,rows+1),np.nan)
    for i in range(rows+1):
        v=[score(i,j)for j in range(i+1)];h[i,:i+1]=np.log10(1+np.max(v)-v)
    im=a.imshow(h,cmap='viridis_r',aspect='auto',origin='upper')
    a.plot([L[:i].count('B')for i in range(rows+1)],range(rows+1),'o-',ms=5,c=white,markeredgecolor=ink,lw=1.3)
    a.set_xlabel('B count j');a.set_ylabel('Prefix length n');a.set_xticks(range(0,19,3));a.set_yticks(range(0,19,3));label(a,'White path maximizes W')
    cb=f.colorbar(im,ax=a,pad=.04);cb.set_label('log₁₀(1 + loss)')
    k=np.arange(0,11)
    b.plot(k,-19-3*k,color=red,label='Available budget floor',lw=2.5)
    b.plot(k,np.log2(3)-29*(k+1),color=green,label='Required correction cap',lw=2.5)
    b.fill_between(k,np.log2(3)-29*(k+1),-19-3*k,color=green,alpha=.08)
    label(b,'Slack after the first mismatch');style(b,'Matched letters k','log₂ probability');b.legend(frameon=False)
    end(3,'δ = 2⁻³². A prefix with the wrong count loses at least one integer point. Substitution delays that loss in the second score.')
    f=start(4,'Separate the rotation from the decaying flag','A supplied qutrit control  /  Phase factor (3 + 4i) / 5  /  The flag halves on every step')
    a=f.add_axes([.044,.12,.42,.59],projection='3d',computed_zorder=False);b=axes()[1]
    f.delaxes([ax for ax in f.axes if ax not in (a,b)][0])
    r=D['phase'][:18];n=nums(r,'n');x=nums(r,'x');y=nums(r,'y');z=nums(r,'flag')
    for t in np.arange(0,1.01,.2):
        ang=np.linspace(0,2*np.pi,120);a.plot((1-t)*np.cos(ang),(1-t)*np.sin(ang),t,color=sub,alpha=.36,zorder=1)
    a.plot([.5,*x],[0,*y],[.5,*z],lw=2.2,c=green,zorder=3)
    a.scatter(x,y,z,c=n,cmap='viridis',s=32,zorder=4);a.scatter([.5],[0],[0],marker='*',color=red,s=150,zorder=6)
    a.set(xlabel='X',ylabel='Y',zlabel='Flag mass');a.view_init(23,-42)
    a.set_xticks([-1,0,1]);a.set_yticks([-1,0,1]);a.set_zticks([0,.5,1])
    b.semilogy(n,abs(x-.5),'o-',color=violet,label='Raw |X − ½|',ms=4)
    b.semilogy(n,nums(r,'err'),'o-',color=green,label='Polynomial residual',ms=4)
    b.semilogy(n,z,'--',color=red,label='Flag mass')
    label(b,'An oscillating coordinate can survive');style(b,'Number of A waits','Absolute error  ·  log scale');b.legend(frameon=False)
    end(4,'Gray rings show X² + Y² ≤ (1 − flag)² at Z = 0. The star is the algebraic projection. Polynomial outputs need not be states.')
    f=start(5,'How close can one rounded read get?','Only the spent read is denominator limited. The empty input remains exact at 5/8.')
    a,b=axes();r=D['records'];d=nums(r,'D');g=nums(r,'gap_lo')
    a.loglog([*d,4096],[*g,g[-1]],drawstyle='steps-post',c=green,lw=2.3)
    a.scatter(d,g,c=green,s=21);label(a,'Best constant tail');style(a,'Denominator cap D','Excess error in probability')
    a.annotate('1151 / 2090',xy=(2090,g[-1]),xytext=(50,1e-7),arrowprops={'arrowstyle':'->','color':ink})
    for val,txt,c in [(.5,'Low requirement',sub),(m,'Forced midpoint',green),(2*m-.5,'High requirement',sub),(ctrl,'Competing ceiling',red)]:
        b.axhline(val,color=c,lw=1.8);b.text(.03,val+.002,txt,color=c,fontsize=13)
    b.set_xlim(0,1);b.set_ylim(.488,.626);b.set_xticks([]);b.set_ylabel('Probability of shift one')
    b.fill_between([.65,.96],.5,m,color=green,alpha=.1);b.fill_between([.65,.96],m,2*m-.5,color=green,alpha=.1)
    label(b,'A different transcendental peak fails')
    end(5,'The competing series maximizes at L but misses m. The staircase uses exactly 8,394,752 numerator and denominator pairs.')
    f=start(6,'Conditioning leaves the hidden past in place','A rational two-state control  /  A and B update the high-state probability  /  Move reports shift one')
    a,b=axes();word='BAABABAABA';xs=[1.]
    for ch in word:xs.append(xs[-1]/2+(.25 if ch=='A' else .125))
    final=.5+xs[-1]/8;post=[x+x*(1-x)*(.5**(len(word)-i))/8/final for i,x in enumerate(xs)]
    k=np.arange(len(xs))
    a.plot(k,xs,'o-',c=green,label='Filtered')
    a.plot(k,post,'x--',c=red,label='Smoothed',ms=9)
    a.plot([10,11],[xs[-1],1],':s',c=violet,label='Repair',ms=6)
    a.set_ylim(.14,1.08);style(a,'Issued wait index, then repair','High-state mass');label(a,'Round history');a.legend(frameon=False)
    b.bar(k,100*(np.array(post)-xs),color=red,width=.65)
    label(b,'What the final answer changes');style(b,'Earlier cut index','Posterior shift  ·  percentage points')
    end(6,'A(x) = x/2 + 1/4. B(x) = x/2 + 1/8. Read with 1/2 + x/8. Reopening prepares x = 1. Only reopening starts a fresh round.')
print('Six vector, raster and print plates')
for file in base.glob('*.svg'):
    file.write_text('\n'.join(s.rstrip() for s in file.read_text().splitlines())+'\n')
