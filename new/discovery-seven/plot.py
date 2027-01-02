"""Plot exact differences only after rational subtraction. No simulation."""
from fractions import Fraction as Q
from pathlib import Path
import json,os
import matplotlib as mpl
mpl.use("Agg")
import matplotlib.pyplot as plt
mpl.rcParams.update({'font.family':'DejaVu Sans','font.size':11,'svg.hashsalt':'seven','axes.unicode_minus':True})
D=Path(os.environ['OUT'])
z=json.loads(Path('evidence/frontier.json').read_text())
w=json.loads(Path('evidence/penalty.json').read_text())
A,M,B=[tuple(map(Q,p)) for p in z['points']]
q1,q2=[float(Q(p[0])) for p in z['prices']]
def ppm(x):return float(x*1000000)
x=[ppm(y) for _,y in (B,M,A)]
y=[ppm(t-A[0]) for t,_ in (B,M,A)]
c=ppm(Q(w['oldMass']['direct']));d=ppm(Q(w['oldMass']['future']))
ink='#112C42';grey='#405D70';rule='#D8E3E9';blue='#2552A7';aqua='#007A71';rust='#B54C25'
f=plt.figure(figsize=(14,7.4),facecolor='white')
def label(x,y,s,size=11,col=ink,bold=False):
    f.text(x,y,s,color=col,fontsize=size,weight='bold' if bold else 'normal')
label(.055,.928,'The price of eliminating eighth turns',23,ink,True)
label(.055,.873,'24 operations per warm trial    /    4,320 equiprobable signed inputs    /    The final frame carries into the next trial',12,grey)
label(.055,.77,'A    Minimum mean penalty',15,ink,True)
label(.615,.77,'B    Where the penalty comes from',15,ink,True)
label(.055,.724,'Extra turns per million trials, relative to the unrestricted optimum',10.8,grey)
label(.615,.724,'Extra turns per million at the original frame frequencies',10.8,grey)
ax=f.add_axes([.078,.218,.473,.458]);bx=f.add_axes([.65,.218,.298,.458])
for p in [ax,bx]:
    p.spines[:].set_visible(False);p.grid(axis='y',color=rule,lw=.85);p.set_axisbelow(True)
    p.tick_params(length=0,pad=8,colors=grey,labelsize=10.5)
    p.axhline(0,color=grey,lw=.85)
ax.set(xlim=(-.2,8.18),ylim=(-.25,4.7),xticks=range(9),yticks=range(5))
for i,col in enumerate([blue,aqua]):
    xx=x[i:i+2];yy=y[i:i+2]
    ax.plot(xx,yy,lw=3.5,color=col)
    ax.fill_between(xx,0,yy,color=col,alpha=.07)
ax.scatter(x,y,s=86,facecolor=ink,edgecolor='white',lw=1.4,zorder=5)
def point(i,off,s):
    ax.annotate(s,(x[i],y[i]),xytext=off,textcoords='offset points',weight='bold',color=ink,fontsize=10)
point(0,(10,-2),f'Zero events   +{y[0]:.6f}')
point(1,(-35,-29),f'{x[1]:.4f}   +{y[1]:.6f}')
point(2,(-80,16),f'{x[2]:.4f}   +0')
ax.text(2.16,2.82,f'{q2:.6f} turns per event',color=blue,weight='bold')
ax.text(4.0,1.18,f'{q1:.6f} turns per event',color=aqua,weight='bold')
ax.set_xlabel('Allowed trials reaching turn eight per million',color=grey,labelpad=12)
bx.set(xlim=(-.55,2.55),ylim=(-3,5.4),xticks=[0,1,2],xticklabels=['Immediate','Handoff','Total'],yticks=[-2,0,2,4])
for i,h,b,col in [(0,c,0,aqua),(1,d,c,rust),(2,y[0],0,ink)]:
    bx.bar(i,h,bottom=b,width=.64,color=col)
    bx.text(i,b+h/2,f'{h:+.6f}',va='center',ha='center',color='white',fontsize=10,weight='bold')
for i,h in [(0,c),(1,y[0])]:bx.plot([i+.32,i+.68],[h,h],ls='--',lw=1,color=grey)
bx.set_xlabel('Change from the unrestricted to the seven-turn policy',color=grey,labelpad=12,fontsize=10)
label(.055,.046,'Exact stationary balances and two supporting inequalities. Labels are rounded. The event includes any trial continuing past turn eight.',10,grey)
for e in ['png','svg']:f.savefig(D/('plate.'+e),dpi=175,metadata={'Date':None} if e=='svg' else {})
