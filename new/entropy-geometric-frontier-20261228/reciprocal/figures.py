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
pdf.close()
