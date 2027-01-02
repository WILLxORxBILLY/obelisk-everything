"""Offline atlas and print plate for the three-turn orbit."""
from pathlib import Path
import os,json,base64
os.environ['SOURCE_DATE_EPOCH']='1798761600'
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
import numpy as np
get=lambda n:json.loads(Path(n+'.json').read_text())
ring=get('ring');motion=get('motion');traces=get('trace')
navy,teal,red,ochre,gray,paper='#173546','#007c70','#be482e','#af6b0c','#546675','#faf9f4'
plt.rcParams.update({'text.color':navy,'axes.labelcolor':gray,'xtick.color':gray,'ytick.color':gray,'font.size':10,'font.family':'DejaVu Sans','axes.spines.top':False,'axes.spines.right':False,'axes.edgecolor':'#cad2d6','pdf.fonttype':42})
fig,axes=plt.subplots(2,2,figsize=(13,9),facecolor=paper)
fig.subplots_adjust(left=.088,right=.957,top=.786,bottom=.132,hspace=.72,wspace=.34)
def title(a,t):
    a.set_facecolor(paper)
    a.set_title(t,loc='left',pad=13,fontweight='bold',fontsize=12.8)
    a.grid(axis='y',color='#e2e5e4');a.set_axisbelow(True)
fig.text(.065,.938,'OBELISK     /     MULTISCALE GEOMETRY AND LEARNING                                             X     •     NATIVE FEEDBACK',size=11,color=teal,weight='bold')
fig.text(.065,.875,'Three turns. Four visible phases. Sixteen states.',size=25,family='DejaVu Serif')
a,b,c,d=axes.flat
title(a,'01    One closed word, two return times')
for j,row in enumerate(ring['rows']):
    for i,v in enumerate([*row['grade'],*row['internal'],row['probe'][0]]):
        col=([navy,teal,red][i] if i<3 else ochre if i<6 else teal)
        a.add_patch(plt.Rectangle((j-.46,i-.42),.92,.84,color=col,alpha=1 if v or i<3 else .12,lw=0))
        a.text(j,i,str(v),ha='center',va='center',color='white' if v or i<3 else navy,size=9)
a.set(xticks=range(16),yticks=range(7),yticklabels=['A','B','C','AB','AC','BC','p4 · A'],xlim=(-.5,15.5),ylim=(6.55,-.55),xlabel='Completed laps')
a.grid(False)
title(b,'02    Ambiguity under fixed observation')
x=np.arange(1,10)
for name,y,color in [('p4 on A',ring['delay'][:9],teal),('Internal triple',[4]*9,ochre),('Counter high bit',np.maximum(1,9-x),navy)]:
    b.plot(x,y,'o-',ms=5,lw=2,color=color,label=name)
b.legend(frameon=False)
b.set(xlabel='Consecutive samples',ylabel='Largest compatible phase set',xticks=x,yticks=range(1,9))
title(c,'03    A carry crosses two shafts')
t=np.asarray(traces['normal'])[:301]
xx=np.arange(len(t))/60
for j,name,color in [(0,'Low · CW',teal),(1,'High · CCW',navy)]:
    c.plot(xx,t[:,j]/90,lw=2.5,color=color,label=name)
c.axvspan(3,4,color=ochre,alpha=.13)
c.set(xlabel='Driver contacts   /   3 per revolution',ylabel='Quarter turns',xticks=range(6))
c.legend(frameon=False,loc='upper left')
title(d,'04    Error invisible to internal comparisons')
for n,color,name,style in [('absent',red,'Pin removed','o-'),('early',ochre,'Pin early','s--'),('normal',teal,'Registered','.-')]:
    err=(11*np.array(motion[n]['laps'])-np.arange(17))%16
    d.plot(range(17),err,style,lw=1.8,ms=5,color=color,label=name)
d.set(xlabel='Completed laps',ylabel='Phase residual mod 16',xticks=range(0,17,2),yticks=[0,4,8,12],ylim=(-.7,16))
d.legend(frameon=False,ncol=3,loc='upper left',fontsize=9,handlelength=1.6,columnspacing=1.4)
fig.text(.065,.041,'A–B    Exact finite orbit and noiseless histories.      C–D    Quasistatic model with 5 mm pins. No physical measurements.',color=gray,size=10)
fig.savefig('Plate.pdf')
fig.savefig('Plate.png',dpi=185)
data=json.dumps(dict(rows=ring['rows'],motion=motion,traces=traces),separators=(',',':'))
Path('atlas.html').write_text(Path('atlas.in').read_text().replace('__DATA__',data))
