from pathlib import Path
import json,os,base64
os.environ['SOURCE_DATE_EPOCH']='1798761600'
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
import numpy as np
load=lambda s:json.loads(Path(s+'.json').read_text())
d=load('closure')
diag=load('diagnose')
e=load('load')
w=load('circuit')['cold']['windows'][:4]
ink,teal,rust,gray,paper='#152f44','#007468','#bd4930','#526979','#faf9f4'
plt.rcParams.update({'text.color':ink,'axes.labelcolor':gray,'xtick.color':gray,'ytick.color':gray,'font.size':10,'font.family':'DejaVu Sans','axes.spines.top':False,'axes.spines.right':False,'axes.edgecolor':'#cad2d6','pdf.fonttype':42})
fig,ax=plt.subplots(2,2,figsize=(13,8.7),facecolor=paper)
fig.subplots_adjust(left=.09,right=.95,top=.78,bottom=.14,hspace=.73,wspace=.32)
def title(axis,name):
    axis.set_facecolor(paper)
    axis.set_title(name,loc='left',pad=14,fontweight='bold',fontsize=13)
    axis.grid(axis='y',color='#e2e5e4');axis.set_axisbelow(True)
fig.text(.06,.937,'OBELISK    /    MULTISCALE GEOMETRY AND LEARNING                                      VIII     •     HARDWIRED AUTONOMY',size=11,color=teal,weight='bold')
fig.text(.06,.874,'Three transitions identify. Four test both directions.',size=26,family='DejaVu Serif')
a,b,c,f=ax.flat
title(a,'01    Information left in the windings')
v=[k.bit_length()-1 for _,k in diag['orientation_fibers']]
a.plot(range(5),v,'o-',lw=2.4,color=teal)
for i,(_,count) in enumerate(diag['orientation_fibers']):a.text(i+(.12 if i in (1,2) else 0),v[i]+.6,str(count)+' maps' if i<3 else '1 map',ha='center')
a.set(xlim=(-.45,4.45),ylim=(-.3,8.4),xticks=range(5),ylabel='Unresolved bits',xlabel='Observed transitions from P₀')
title(b,'02    Cost of deleting an incident check')
b.bar(range(4),d['local_radius'],width=.58,color=rust)
b.scatter(3,0,color=teal,s=55,zorder=3,clip_on=False)
b.text(3,.05,'exact',ha='center',color=teal)
b.set(xlim=(-.55,3.55),xticks=range(4),ylim=(0,.61),ylabel='Minimax absolute error',xlabel='Available line checks at one cell')
title(c,'03    First stop with one silent winding')
v=[diag['first_failed_transition'][str(i)] for i in range(1,5)]
c.bar(range(1,5),v,width=.6,color=[teal,teal,ink,ink])
for i,y in enumerate(v):c.text(i+1,y+15,str(y),ha='center')
c.set(xticks=range(1,5),ylim=(0,610),ylabel='Fault and orientation pairs',xlabel='Transition of first detection')
title(f,'04    Winding drop during the test interval')
for i,path in enumerate([.55,.7,7]):
    rows=[z for z in e['runs'] if z['string'] and z['path']==path]
    for j,r in enumerate(rows[:12]):
        x=i+(j-5.5)/32
        f.plot([x,x],[r['coil_floor'],r['coil_max']],lw=3,color=ink)
        f.scatter(x,r['coil_floor'],s=12,color=teal if i<2 else rust)
f.axhspan(*e['trip_volts'],color='#d6dfdf')
f.text(1,5.055,'Comparator trip interval',ha='center')
f.set(xlim=(-.5,2.5),xticks=[0,1,2],xticklabels=['0.55 Ω  /  5.22 V','0.70 Ω  /  5.18 V','7 Ω  /  5.18 V'],ylabel='Winding voltage (V)',xlabel='Modeled path and supply   ·   trapezoidal solver')
fig.text(.06,.048,'01–02    Exact finite results             03    Pin-level simulation             04    Coupled-inductor simulation             No bench observations',size=10,color=gray)
for ext in ['png','pdf']:fig.savefig('Plate.'+ext,dpi=185)
atlas=Path('atlas.in').read_text().replace('MODEL_DATA',json.dumps(dict(**d,windows=w,trip=e['trip_volts']),separators=(',',':')))
for file,key in [('Plate.png','GRAPH_IMG'),('Cell/board.png','CELL_IMG'),('Mesh/board.png','MESH_IMG')]:
    atlas=atlas.replace(key,base64.b64encode(Path(file).read_bytes()).decode())
Path('atlas.html').write_text(atlas)
