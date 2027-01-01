"""Generate seven vector plates from exact replay data. No geometry inferred."""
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
D={s:json.load(open(f'data/{s}.json'))for s in ['packet','bridge','live','fixed']}
base=Path('atlas')
ink='#132d46';sub='#456078';green='#006a67';red='#b54420';violet='#57418a';white='#fcfaf4';gray='#d0dfe4';blue='#245c8c'
mpl.rcParams.update({'figure.facecolor':white,'axes.facecolor':white,'text.color':ink,'font.size':13,
 'axes.edgecolor':gray,'axes.labelcolor':ink,'axes.spines.top':False,'axes.spines.right':False,
 'xtick.color':sub,'ytick.color':sub,'axes.titleweight':'bold','axes.titlelocation':'left',
 'svg.hashsalt':'HR20','pdf.fonttype':42,'axes.titlecolor':ink})
def start(i,title,subtitle):
    f=plt.figure(figsize=(14,8))
    f.text(.045,.943,'OBELISK     /     HIDDEN RETURN      +      20',weight='bold',size=11,color=green)
    f.text(.955,.943,f'PLATE     {i:02d}   /   07',ha='right',size=11,color=sub)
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
def circuit(ax,pts,order,values,color,arc=False):
    ax.set_xlim(-.7,4.75);ax.set_ylim(-.5,3.65);ax.axis('off');ax.set_aspect('equal')
    for j,k in zip(order,order[1:]):
        ax.add_patch(FancyArrowPatch(pts[j],pts[k],arrowstyle='-|>',mutation_scale=18,lw=2.7,
                   shrinkA=22,shrinkB=23,color=color))
    for i,(x,y) in enumerate(pts):
        ax.add_patch(Circle((x,y),.31,color=ink if i in [0,order[-1]] else color,zorder=5))
        ax.text(x,y,str(values[i]),ha='center',va='center',color=white,size=13,weight='bold',zorder=6)
book=PdfPages(base/'Atlas-20.pdf',metadata={'Title':'What comes back after a lap? • Hidden return 20'})
f=start(1,'Same grade. A signed change survives.','Each arrow is an effective turn from the mounted cuts. The masks below require a signed spectator.')
for i,n in enumerate(['6','8']):
    row=D['live'][n];ax=plane([.045+i*.487,.15,.415,.53])
    circuit(ax,[(.1,3),(3.9,3),(3.9,.2),(.1,.2)],[0,1,2,3,0],row['square'],green)
    ax.text(2,3.2,'32',ha='center',color=green,weight='bold')
    ax.text(2,.42,'32',ha='center',color=green,weight='bold')
    for u in [-.28,4.28]:ax.text(u,1.57,str(16 if n=='6'else 64),ha='center',color=green,weight='bold')
    ax.text(2,2.08,'Rank '+n,ha='center',size=20,weight='bold')
    ax.text(2,1.53,'Lap grade '+str(row['lap'][1][0][0]),ha='center',size=15,color=violet)
    ax.text(2,1,'Flips axes '+', '.join(str(a) for a,e in row['signed'] if e),color=red,ha='center')
end(1,'At both ranks a second lap cancels the first. A pure scalar minus is impossible on this live square with fixed vertex signs.')
f=start(2,'Where the extra sign first appears','One choice per step, three independent silent actors. Signed parent signs at vertices 0 and 1 are reversed.')
ax=plane([.036,.14,.43,.54])
r=D['live']['8'];pts=[(0,2.8),(1.6,3.2),(2.1,1.55),(3.48,2.75),(0,.35),(1.6,.05),(3.48,.45),(4.25,1.6)]
circuit(ax,pts,r['walks'][0],r['points'],green)
for j,k in zip(r['walks'][1],r['walks'][1][1:]):
    ax.add_patch(FancyArrowPatch(pts[j],pts[k],arrowstyle='-|>',mutation_scale=18,lw=2.7,shrinkA=21,shrinkB=22,color=red))
for j in r['walks'][1][1:-1]:
    ax.add_patch(Circle(pts[j],.31,color=red,zorder=5.2))
ax.text(1.82,2.33,'1213',color=green,weight='bold',ha='center')
ax.text(2.7,.45,'3121',color=red,weight='bold',ha='center')
label(ax,'Two words from grade 7 at rank eight')
ax=plane([.56,.2,.38,.454]);label(ax,'All 256 three-direction charts')
freq=Counter((z['signed'],z['literal'])for z in r['cube'])
z=sorted(freq);a=ax.barh(range(4),[freq[p]for p in z],color=[green]*3+[red],height=.55)
ax.set_yticks(range(4),[f'{i}  →  {j}'for i,j in z]);ax.set_xlabel('Number of charts');ax.set_xlim(0,168)
ax.bar_label(a,padding=4);ax.set_ylabel('Signed → literal fiber')
end(2,'The coordinates show path order only. In every chart with a scalar obstruction the shortest negative loop takes eight steps.')
f=start(3,'The same actors can hide a different comparison','Read each cross matrix in row order. Terminal action on all grades, full signed action and anchored sign have different costs.')
ax=plane([.04,.13,.44,.57]);ax.axis('off');ax.set_xlim(0,10);ax.set_ylim(0,10)
for i,(k,col) in enumerate([(15,violet),(0,green)]):
    v=D['fixed'][k]['8']['parents'];x=i*5+.95
    ax.text(x+1.6,9,['Shared','Silent'][i],color=col,ha='center',size=17,weight='bold')
    for j in range(2):
        ax.text(x-.45,6.11-j*1.8,str(v[j]),ha='right',va='center',size=16)
        ax.text(x+.8+1.8*j,7.65,str(v[2+j]),ha='center',size=16)
        for l in range(2):
            ax.add_patch(plt.Rectangle((x+j*1.8,5.3-l*1.8),1.63,1.63,color=col))
            ax.text(x+.81+j*1.8,6.11-l*1.8,str(1-i),ha='center',va='center',color=white,size=18)
    ax.text(x+1.62,2.48,['UV = − VU','UV = VU'][i],ha='center',color=col,weight='bold',size=15)
    ax.text(x+1.62,1.3,'7  →  103',ha='center',size=15)
ax=plane([.59,.203,.35,.46]);label(ax,'Closed controller states')
for i,(k,c) in enumerate(zip(['Grade','Signed','Anchored'],[blue,green,violet])):
    ax.barh(np.arange(6)+(i-1)*.235,[D['fixed'][j]['sizes'][i]for j in (0,15,1,3,9,7)],height=.225,color=c,label=k)
ax.set_yticks(range(6),['0000','1111','1000','1100','1001','1110']);ax.invert_yaxis()
ax.set_xticks(range(0,25,4));ax.legend(loc='lower center',bbox_to_anchor=(.5,-.25),ncol=3,fontsize=11,frameon=False)
end(3,'Each row represents a pattern up to symmetry. The last four rows are mixed and do not admit a matching action after two calls.')
f=start(4,'The cost of a visible refusal','Aperture means the packet grade supplies the missing distinction when only the selected square is retained.')
p=D['packet'];rows=p['phase']
ax=plane([.064,.21,.46,.45]);label(ax,'Phase order   /   32 starts per row')
from matplotlib.colors import ListedColormap
ax.imshow(np.reshape([2*int(bool(x['6']))+int(bool(x['8']))for x in rows],(16,32)),aspect='auto',cmap=ListedColormap([gray,blue,green,violet]),interpolation='nearest')
ax.set_yticks([0,4,8,12,15],[0,128,256,384,480]);ax.set_xticks([0,8,16,24,31]);ax.set_xlabel('Offset within row')
for i,(c,t) in enumerate(zip([gray,blue,green,violet],['Neither','8 only','6 only','Both'])):
    f.text(.067+i*.115,.118,'▰  '+t,color=c if i else sub,size=12)
ax=plane([.61,.205,.34,.45]);label(ax,'Worst cell imbalance')
for j,c in enumerate([green,blue]):
    ax.plot(range(1,18),[max(map(abs,u[j])) for u in p['excess'][:-1]],'o-',color=c,label='Mask '+['6','8'][j],lw=2)
ax.set_xticks([1,5,9,13,17]);ax.set_xlabel('Public record');ax.set_ylim(bottom=0);ax.set_ylabel('Absolute signed excess in starts')
ax.legend(frameon=False,ncol=2,fontsize=11)
end(4,'Each availability pair occurs 128 times. No nonconstant descending record remains balanced when refined by the rank-six result.')
f=start(5,'Closing the same joint service','All quantities count exact states. The horizontal axes differ to keep the clock effect visible.')
xlabels=['Six alone','Both ranks','+ grade','+ signed','Separate acts']
for i,j in enumerate([0,2]):
    ax=plane([.15+.468*i,.2,.327,.45]);label(ax,['Current signals','Also original phase'][i])
    values=[p[k][j]['total']for k in ('baseline','joint','four','eight','free')]
    bars=ax.barh(range(5),values,height=.58,color=[blue,blue,green,green,violet])
    ax.set_yticks(range(5),xlabels);ax.invert_yaxis();ax.set_xlim(0,max(values)*1.28)
    ax.bar_label(bars,labels=[f'{v:,}'for v in values],padding=4)
    ax.set_xlabel('Reachable states')
end(5,'The third and fourth rows require a real handoff at both ranks on each commit. The fifth lets the joint handoff advance separately.')
f=start(6,'Return of the signal, loss of the order','The six-bin PairFold writer receives the same two committed bank bits. One column per writer input.')
W=D['bridge']['walk'][0]['values']
for j in range(2):
    ax=plane([.105+j*.465,.21,.366,.45]);t=2+j
    label(ax,'At tick '+str(t)+'   /   cut 3')
    values=[x[t][2]for x in W]
    bars=ax.bar(range(4),[float(Fraction(v))for v in values],color=[green if x==values[0]else violet for x in values],width=.62)
    ax.bar_label(bars,labels=values,padding=5)
    ax.set_xticks(range(4),['EE','EU','UE','UU']);ax.set_ylim(0,.066);ax.set_xlabel('Ordered vote pair')
    ax.set_ylabel('Normalized count')
end(6,'The two readings identify all four commits. Replacing an actual route by another with those commits changes neither column.')
z8=json.load(open('data/shift.json'))['8']
stock=json.load(open('data/stock.json'))
z8['cases'][2]=dict(zip(['grade','signed','literal'],stock['effect']))
f=start(7,'Local silence and changing parents','Rank eight. Every bank produces 64 and has four zero cross entries against the same first pair.')
ax=plane([.05,.18,.44,.48]);label(ax,'Effect of two successive A calls')
ax.axis('off');ax.set_xlim(-.4,3.8);ax.set_ylim(-.1,3.9)
for j,row in enumerate(z8['cross'][:4]):
    for i,v in enumerate(row[:4]):
        ax.add_patch(plt.Rectangle((i,j),.92,.92,color=red if v else gray))
        ax.text(i+.46,j+.46,'−' if v else '+',size=23,color=white if v else ink,ha='center',va='center')
    ax.text(-.16,j+.46,z8['shifts'][j],ha='right',va='center')
    ax.text(j+.46,-.15,z8['shifts'][j],ha='center',va='top')
ax.text(1.97,-.55,'Compare the two orders for the indicated shifts',color=sub,ha='center')
ax=plane([.56,.22,.355,.44]);label(ax,'Minimum size of the controller')
r=np.arange(4)
for j,(k,c) in enumerate(zip(['grade','signed','literal'],[blue,green,violet])):
    y=[int(x[k]).bit_length()-1 for x in z8['cases']]
    bars=ax.bar(r+(j-1)*.24,y,width=.225,color=c,label=k.capitalize())
    ax.bar_label(bars,padding=3,fontsize=11)
ax.set_xticks(r,['Original','Add 9','Stock 10','All 16'])
ax.set_ylabel('Bits for exact effects');ax.set_ylim(0,9);ax.legend(ncol=3,loc='upper center',bbox_to_anchor=(.42,-.13),frameon=False,fontsize=12)
end(7,'Stock 10 uses only positively generated profiles. The final bar assumes a reference resolving all fourth roots of unity.')
book.close()
for file in base.glob('*.svg'):
    file.write_text(''.join(s.rstrip()+'\n' for s in file.read_text().splitlines()))
