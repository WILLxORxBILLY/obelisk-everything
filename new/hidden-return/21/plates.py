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
D=json.load(open('data/experiment.json'))
base=Path('atlas')
ink='#132d46';sub='#456078';green='#006a67';red='#b54420';violet='#57418a';white='#fcfaf4';gray='#d0dfe4';blue='#245c8c'
mpl.rcParams.update({'figure.facecolor':white,'axes.facecolor':white,'text.color':ink,'font.size':13,
 'axes.edgecolor':gray,'axes.labelcolor':ink,'axes.spines.top':False,'axes.spines.right':False,
 'xtick.color':sub,'ytick.color':sub,'axes.titleweight':'bold','axes.titlelocation':'left',
 'svg.hashsalt':'HR21','pdf.fonttype':42,'axes.titlecolor':ink})
def start(i,title,subtitle):
    f=plt.figure(figsize=(14,8))
    f.text(.045,.943,'OBELISK     /     HIDDEN RETURN      +      21',weight='bold',size=11,color=green)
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
from resident import setup,resident,check,hit,run
from PIL import Image
M=D['labels']
sand='#f0bd8a';aqua='#dfebe9'
def canvas(at):
    a=plane(at);a.set(xlim=(0,1),ylim=(0,1));a.axis('off');return a
def note(a,x,y,t,c=ink,n=14,**kw):a.text(x,y,t,color=c,size=n,va='center',**kw)
def cell(a,x,y,w,h,t,c=ink,n=14,tc='white'):
    a.add_patch(FancyBboxPatch((x-w/2,y-h/2),w,h,boxstyle='round,pad=0.0,rounding_size=.011',facecolor=c,edgecolor='none'))
    note(a,x,y,t,tc,n,ha='center')
with PdfPages(base/'Atlas-21.pdf')as book:
    f=start(1,'The exchange graph on positive stock','Each hub is an available shift. A rod joins a pair whose aligned exchange gives a minus sign.')
    a=plane([.035,.115,.49,.613]);a.imshow(Image.open(base/'assembly.png'));a.axis('off')
    a=plane([.542,.178,.424,.52])
    a.imshow(D['cross'],cmap=mpl.colors.ListedColormap([aqua,green]))
    a.set_xticks(range(10),M);a.set_yticks(range(10),M);a.tick_params(length=0,labelsize=11,pad=6)
    for i,row in enumerate(D['cross']):
        for j,b in enumerate(row):
            if {i,j}=={0,1}:a.add_patch(Rectangle((i-.5,j-.5),1,1,color=sand))
            note(a,i,j,'·'if i==j else '−'if b else '+',white if b and {i,j}!={0,1}else ink,15,ha='center')
    end(1,'63 and 94 share axis 9. The 30 edges of Δ(2,5) preserve exchange incidence. Millimetres measure only the drawing.')
    f=start(2,'From ten labels to forty solids','Outer hubs lie on a tetrahedron. Six inner hubs lie on the three coordinate axes of its Schlegel diagram.')
    a=plane([.024,.12,.48,.61]);a.imshow(Image.open(base/'orthographic.png'));a.axis('off')
    a=canvas([.53,.15,.43,.545])
    for j,t in enumerate(['Shift','Axes','X','Y','Z']):
        note(a,.04+j*.207,.98,t,green,13,ha='center',weight='bold')
    for i,(v,p,xyz)in enumerate(zip(M,D['incidence'],json.load(open('cad/frame.json'))['centers'])):
        for j,t in enumerate([v,' ⊕ '.join(str(D['axes'][b])for b in p),*xyz]):
            cell(a,.04+j*.207,.874-.09*i,.148 if j!=1 else .25,.078,t,red if i==0 else green if i==1 else aqua,12,white if i<2 else ink)
    end(2,'Dimensions in mm   /   hubs Ø22   ·   rods Ø2.2   ·   sockets Ø2.6   ·   minimum checked gap 0.20   ·   780 pairs after STEP transfer')
    f=start(3,'One selector, one fixed service','The three-turn selector brings 122 and 58 into the slots that held 27 and 91. V stores their intermediate operand.')
    a=canvas([.039,.133,.922,.575])
    k='E';q=setup[k]['order'];idx=q+[i for i in range(8)if i not in q]+[8]
    h=resident(k,63)+resident(k,94);V=check(k,[63,94],[63,94])['snaps'][0].copy()
    for j,(t,e,l)in enumerate([(0,3,'Serve 63'),(3,9,'Scan'),(9,12,'Select'),(12,15,'Serve 94'),(15,21,'Scan'),(21,24,'Undo select')]):
        cell(a,.06+.038*(t+e+1)/2,.956,.038*(e-t)-.003,.08,l,[ink,green,violet][j%3],12)
    for j,m in enumerate([None]+h):
        x=.06+.038*j;note(a,x,.858,j,sub,10,ha='center')
        if m:
            ok=hit(V[m[0]],V[m[1]]);run(V,[m])
        for i,t in enumerate('PUVXRTJKY'):
            y=.773-.089*i
            if not j:note(a,.015,y,t,ink,13,weight='bold')
            z,r=V[idx[i]];w=m and m[1]==idx[i]
            cell(a,x,y,.036,.078,('−'if r else '+')+str(z),(violet if not ok else red if t=='Y' else green)if w else aqua if i%2 else '#e7edf1',9,white if w else ink)
    end(3,'E roster, canonical root signs. Green writes change a working role, orange writes change Y, violet offers miss. Reverse all 24 to return.')
    f=start(4,'The order sign has a location','A common service actor acts twice on X. The extra role Y encounters the selected right parent in each call.')
    a=canvas([.04,.14,.92,.57])
    for j,(u,x) in enumerate(zip(['Entry','First service and scan','Second service and scan','Closed read'],[.075,.35,.64,.921])):
        note(a,x,.95,u,sub,14,ha='center')
    for i,z in enumerate([63,94]):
        c=[green,red][i];v=D['runs']['E'][str(z)]['snaps'];ids=setup['E']['order']
        def lab(pt):
            x,s=pt;return ('−' if s else '+')+str(x)
        y=.735-.44*i
        for x1,x2,t in [(.15,.25,z),(.45,.54,157-z),(.74,.85,'read')]:
            a.add_patch(FancyArrowPatch((x1,y),(x2,y),arrowstyle='-|>',mutation_scale=17,color=c,lw=2))
            note(a,(x1+x2)/2,y+.065,t,c,14,ha='center')
        for x,row in zip([.075,.35,.64],v):
            cell(a,x,y,.15,.25,'X    '+lab(row[ids[3]])+'\nY    '+lab(row[8]),c,17)
        cell(a,.92,y,.13,.25,'−1' if not i else '+1',ink,25)
    note(a,.5,.02,'A split service can follow one row on X and the other on Y. The five-operand scalar follows Y.',sub,14,ha='center')
    end(4,'Raw scalar (PVRT)⁻¹Y. Signs of the displayed slots use E roots. The scalar is independent of all eight root signs.')
    f=start(5,'Twenty-eight worlds, five binary reads','Each row checks a grade-zero product. A single terminal sign fault toggles one column of this matrix.')
    for l,(k,o)in enumerate(json.load(open('data/repair.json')).items()):
        a=canvas([.048+.472*l,.126,.438,.58]);note(a,0,.97,'Stock '+k+'    /    raw offset '+format(o['offset'],'05b'),ink,15,weight='bold')
        for j in range(13):
            x=.115+.071*j;note(a,x,.88,str(j),sub,11,ha='center')
            for i,r in enumerate(o['rows']):
                b=((r|256<<i)>>j)&1
                cell(a,x,.811-i*.069,.066,.062,b,green if b else aqua,11,white if b else sub)
                if not j:note(a,.02,.811-i*.069,'r'+str(i),ink,11)
        note(a,.007,.416,'Normalized code → fault slot     /     • clean',sub,12)
        c={x:(d,j)for d,j,x in o['cases']}
        for i in range(32):
            y=.329-.087*(i//8);x=.073+.122*(i%8)
            if i in c:
                d,j=c[i];cell(a,x,y,.116,.08,f'{i:02d}   '+('•' if j<0 else str(j)),violet if d else green,10.5)
            else:cell(a,x,y,.116,.08,f'{i:02d}   –',aqua,10.5,sub)
    end(5,'Teal starts with 63. Violet starts with 94. Four words per roster are unused. Correction needs an actual returned hit partner.')
    f=start(6,'A finite effect still loses chronology','Every common entrance admits the two orders with the same numerical A path. The joint counts allow arbitrary G, 63 and 94.')
    J=json.load(open('data/joint.json'));d=np.array(J['starts'])
    for i in range(3):
        a=plane([.05,.544-.183*i,.385,.139]);a.imshow(d[:,i,0].reshape(16,32),aspect='auto',vmin=0,vmax=1023,cmap='viridis',interpolation='nearest')
        a.axis('off');a.set_title(['Entry','One A','Two A'][i]+'   /   z',size=11)
    a=plane([.05,.137,.385,.018]);plt.colorbar(a.figure.axes[0].images[0],cax=a,orientation='horizontal',ticks=[0,256,512,768,1023]);a.tick_params(labelsize=10)
    a=canvas([.495,.154,.45,.54]);note(a,.002,.99,'Reachable joint values',ink,17,weight='bold')
    for i,(v,u) in enumerate(zip(J['counts'],['Base including parities','Add Y grade','Keep signed Y','Also keep X sign'])):
        y=.845-i*.223
        note(a,.002,y,u,sub,13);note(a,.993,y,f'{v:,}',ink,16,ha='right')
        cell(a,.5,y-.083,.99,.063,'',aqua)
        cell(a,.005+.495*v/max(J['counts']),y-.083,.99*v/max(J['counts']),.063,'',red if i==3 else green)
    end(6,'Packet order, 512 rows. Colour is the ten-bit integer code. For exact start and length-h chronology the count is 512 × 3ʰ.')
for p in sorted(base.glob('0?.svg')):
    p.write_text('\n'.join(line.rstrip()for line in p.read_text().splitlines())+'\n')
