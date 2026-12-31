"""Offline plates and the self-contained research instrument."""
import json,math
from pathlib import Path
import matplotlib
matplotlib.use('Agg')
from matplotlib import pyplot as p
from matplotlib.patches import Rectangle,Circle
from matplotlib.colors import ListedColormap,BoundaryNorm
import numpy as np
p.rcParams.update({'svg.hashsalt':'q-901','font.family':'DejaVu Sans','mathtext.fontset':'dejavusans'})
D={s:json.load(open('data/'+s+'.json')) for s in ('drift','excess','native','decoder','active')}
navy='#142e46';blue='#215aae';red='#ae422a';green='#026b60';gold='#e6a844';paper='#f6f6f0';muted='#506574';light='#dbe2e5'
def canvas(i,title,sub):
    global f
    f=p.figure(figsize=(12,7),facecolor=paper)
    txt(.055,.935,f'OBELISK    /    SCALAR ACQUISITION                                      {i:02d}     /     05',10,green,'bold','monospace')
    txt(.055,.84,title,23,navy,'normal','serif')
    txt(.055,.78,sub,11,muted)
def txt(x,y,s,sz=11,col=navy,weight='normal',family='sans-serif'):
    f.text(x,y,s,fontsize=sz,color=col,weight=weight,family=family)
def end(name,note):
    txt(.055,.05,note,10,muted)
    for fmt in ('png','svg'):
        f.savefig('plates/'+name+'.'+fmt,dpi=155,metadata=({'Date':None} if fmt=='svg' else {}))
    p.close(f)
def plot(box):
    a=f.add_axes(box,facecolor=paper)
    a.spines[:].set_visible(False);a.tick_params(colors=muted,length=0,pad=6);return a
canvas(1,'Two child vectors from each pivot','Expected scalar queries on a fixed promised frame. The thick curve uses both complementary images.')
a=plot([.085,.18,.56,.51])
V=D['decoder']['points']
for k,c,s,ls in [('peer',muted,'Pinned expectation','--'),('a2',gold,'OBL deterministic cap',':'),('fast',blue,'Two-image expectation','-'),('floor',green,'Information floor','-')]:
    a.plot([v['r'] for v in V],[v[k] for v in V],label=s,color=c,ls=ls,lw=3.5 if k=='fast' else 2)
a.legend(frameon=False,loc='upper left',labelcolor=navy);a.set_xlabel('Unresolved rank',color=navy);a.grid(axis='y',color=light)
txt(.705,.63,'RANK 64',11,muted,'bold')
for i,(k,c,title) in enumerate([('peer',muted,'Pinned expectation'),('a2',navy,'OBL upper bound'),('fast',blue,'Two-image expectation'),('floor',green,'Information floor')]):
    txt(.705,.525-.113*i,f'{V[-1][k]:,.2f}',18,c,'bold')
    txt(.705,.487-.113*i,title,10,muted)
end('cost','The two-image policy has a cubic worst-case cap. The OBL bound holds on every path. Both have leading coefficient ½.')
canvas(2,'A whole valid word can be wrong','Six-site twin  •  41 changed reads  •  the local decoder accepts an incorrect first split, then the partition test detects it.')
A=D['native'][0];H=set(A['batches'][1]['flips'])
a=plot([.045,.17,.35,.50]);a.imshow([[int(i*12+j in H) for j in range(12)] for i in range(12)],cmap=ListedColormap([light,red]))
a.set_xticks([]);a.set_yticks([]);a.set_xticks(np.arange(12)-.5,minor=True);a.set_yticks(np.arange(12)-.5,minor=True);a.grid(which='minor',color=paper,lw=2);a.tick_params(which='minor',length=0)
txt(.087,.122,'40 flips in the 12 × 12 product code',10,red,'bold')
for i,t in enumerate(A['trace']):
    y=.64-.071*i;c=[red,red,blue,blue,blue,muted,green][i]
    txt(.45,y,'%02d'%(i+1),11,c,'bold','monospace');txt(.507,y,' + '.join(map(str,t['cells'])),12,navy)
    txt(.737,y,['False split','Pop and retry','Fresh split','Refine','Refine','Check again','Accept'][i],12,c,'bold')
txt(.45,.12,'Recovered     7    11    13    14    16    32',12,green,'bold')
end('backtrack','The first damaged bit was in the receipt. Clean reads came from the native interpreter. The host applied the errors.')
canvas(3,'One layout admits a false rectangle','The proposed axes are cells. A true atom must occupy a rectangle with odd sides in both layouts to pass.')
for i,(title,arr) in enumerate([('First layout',[(0,0),(0,1),(0,2)]),('After the linear change',[(0,0),(1,2),(2,3)])]):
    a=plot([.04+.325*i,.19,.28,.44]);M=np.zeros((4,4))
    for x,y in arr:M[x,y]=1
    a.imshow(M,cmap=ListedColormap([light,green if i==0 else red]));a.set_xticks([]);a.set_yticks([])
    for j in range(1,4):a.axhline(j-.5,color=paper,lw=3);a.axvline(j-.5,color=paper,lw=3)
    a.set_title(title,pad=10,color=navy)
    for j,(x,y) in enumerate(arr):a.text(y,x,str(j+1),color='white',ha='center',va='center',weight='bold',size=14)
txt(.692,.59,'ODD SUPPORTS',11,muted,'bold')
for i,(n,t) in enumerate([('32,768','4 × 4 arrays'),('64','pass one layout'),('16','pass both, all singletons')]):
    txt(.692,.494-.13*i,n,20,green,'bold');txt(.692,.45-.13*i,t,11,navy)
end('grid','The grid guard compares an orthonormal proposal to a promised frame. Arbitrary calibrated tensors need separate validation.')
canvas(4,'Every pair has a rival','Each pixel counts other positive frames that give the full reference product. The display removes the unit direction.')
a=plot([.05,.15,.34,.54]);M=np.zeros((128,128));np.fill_diagonal(M,175)
M[np.tril_indices(128,-1)]=D['drift']['counts'];M+=np.tril(M,-1).T
a.imshow(M,cmap=ListedColormap([red,gold,'#bad8ce','#498c87',navy]),norm=BoundaryNorm([1,2,4,10,25,176],5),interpolation='nearest')
a.set_xticks([0,32,64,96,127]);a.set_yticks([0,32,64,96,127])
for i,(c,t) in enumerate(zip([red,gold,'#bad8ce','#498c87',navy],['1','2–3','4–9','10–24','25+'])):
    txt(.07+i*.064,.115,'■',13,c);txt(.085+i*.064,.115,t,8)
for i,(n,t,note) in enumerate([('37','forced alternatives','Some pairs have exactly one legal rival.'),('+ 3','to cover 54 remaining pairs','No other single frame covers more than 18.'),('40','frames in the smallest menu','The reference is never needed.')]):
    y=.60-.17*i;txt(.46,y,n,25,red if i==0 else green,'bold');txt(.57,y+.01,t,14,navy,'bold');txt(.57,y-.042,note,10,muted)
end('moving','A fresh choice after both operands is essential. Committing before the second excludes all rivals on 102 of 256 selectors.')
canvas(5,'Extra channels change what a single bit proves','Exact minima on the 36-profile positive bank, with odd tied channels and no supplied basis results.')
a=plot([.06,.215,.50,.455])
C=D['excess']['cost'];x=np.arange(5)
for i,(k,col,label) in enumerate([('valid',blue,'Decide validity'),('identify',green,'Frame or refuse'),('know',gold,'Identify the tensor')]):
    a.bar(x+(i-1)*.245,[v['trees'][k][0] for v in C],width=.216,label=label,color=col)
a.set_xticks(x,['0','2','4','6','8+']);a.set_yticks(range(6));a.set_xlabel('Allowed excess channels',color=navy);a.legend(frameon=False,ncol=3,loc='upper left',bbox_to_anchor=(-.03,1.17),fontsize=9)
txt(.62,.633,'EXCESS TWO',11,muted,'bold');txt(.62,.537,'(1, 2, 52)',20,green,'bold')
txt(.62,.477,'Physical launch, input and reader',11,muted)
for i,t in enumerate(['Two true frames','Eight invalid lists']):
    txt(.62,.386-.113*i,t,11,navy)
    txt(.83,.386-.113*i,'0  0' if not i else '1  1  1  1  1  1  1  1',10,green if not i else red,'bold')
txt(.62,.164,'Under arbitrary T flips, repeat 2T + 1 times.',10,muted)
end('excess','All eight false lists attain 27/64 vector rejection. Only two survive the basis tests. Prices are scalar reads, excluding delivery.')
Path('index.html').write_text(Path('template.html').read_text().replace('@@DATA@@',json.dumps(D,separators=(',',':'))))
# Keep SVG path whitespace normalized for source-control checks.
for path in Path('plates').glob('*.svg'):
    path.write_text('\n'.join(line.rstrip() for line in path.read_text().splitlines())+'\n')
