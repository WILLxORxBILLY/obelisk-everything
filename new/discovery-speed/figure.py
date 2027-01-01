"""Reproduce the development and held-out timing panels from archived trials."""
import json,statistics
from pathlib import Path
import matplotlib as mpl
mpl.use('Agg')
from matplotlib import pyplot as plt
from matplotlib.patches import Rectangle
mpl.rcParams.update({'font.family':'DejaVu Sans','svg.hashsalt':'price','svg.fonttype':'path','axes.unicode_minus':True})
def val(f):return json.loads(Path(f+'.json').read_text())
ink='#172F46';gray='#4D6276';grid='#D4E0E8';teal='#007967';blue='#275BBC';orange='#AE4214';pale='#F6F9FB'
fig=plt.figure(figsize=(15.8,9.8),facecolor=pale)
def txt(x,y,s,size=11,c=ink,b=False,**kw):
    fig.text(x,y,s,fontsize=size,color=c,weight='bold' if b else 'normal',**kw)
def bar(x,y,w,h,c=grid):
    fig.add_artist(Rectangle((x,y),w,h,lw=0,color=c,transform=fig.transFigure,zorder=-1))
def axis(pos):
    a=fig.add_axes(pos,facecolor=pale)
    a.tick_params(colors=gray,length=0,pad=6,labelsize=10)
    for v in a.spines.values():v.set_visible(False)
    a.grid(axis='both',color=grid,linewidth=.7);a.set_axisbelow(True)
    return a
txt(.048,.948,'OBELISK    /    TEN-BIT CONTROLLER                                      EXPERIMENT  •  8,192 INPUTS   ×   64 OUTPUTS',11,teal,True)
txt(.048,.885,'One more product changes the price of the wiring',26,ink,True)
txt(.048,.84,'Every program returns the complete logical response, including rejection, silent transitions and undo.',14,gray)
bar(.048,.797,.91,.0018)
txt(.048,.747,'A    /    Binary XORs at 185 products',14,ink,True)
txt(.533,.747,'B    /    All 65 ways to spend product 185',14,ink,True)
txt(.048,.705,'Shorter bars mean fewer binary XOR gates.',11,gray)
txt(.533,.705,'XOR count after deletion',11,gray)
def count(f):
    g=val(f);return len(g['nodes'])-g['ands']
d=val('audit/choices')['costs']
for i,(label,f) in enumerate([('Original','../discovery-compact/anonymous/net'),('Partial bank','initial/pulse3'),('Joint directions','sparse/equal'),('Retain sums','boundary/equal'),('Delete wires','derive/equal'),('First selection','spend/net'),('Full repricing','audit/net')]):
    y=.656-i*.037;num=count(f);w=.259*num/2235
    txt(.048,y,label,10,ink,i==6);bar(.154,y-.003,w,.019,teal if i==6 else blue)
    txt(.16+w,y,f'{num:,}',10,ink,True)
bar(.154+.259*1060/2235,.414,.001,.273,orange)
txt(.048,.388,'Orange line marks the 238-product baseline at 1,060 XORs.',10,orange)
a=axis([.567,.455,.373,.228]);a.set_xlim(1239.8,1256);a.set_ylim(1191,1225)
a.set_xticks([1241,1244,1247,1250,1253,1255]);a.set_yticks([1194,1200,1206,1212,1218,1224])
for v in d:
    z=v['index'];sel=z in [38,59]
    a.scatter(v['raw'],v['after'],s=68 if sel else 37,c=teal if z==59 else orange if sel else blue,alpha=1 if sel else .47,zorder=4 if sel else 2)
a.text(1240.15,1215.2,'First choice',color=orange,fontsize=10,weight='bold')
a.text(1246.6,1193.3,'Final choice',color=teal,fontsize=10,weight='bold')
a.set_xlabel('XOR count before deletion   •   coincident points overlap',color=gray,labelpad=6,fontsize=10)
bar(.048,.359,.91,.0018)
txt(.048,.308,'C    /    Savings per dependent request versus the fastest packed 238-product baseline',14,ink,True)
q=val('benchmark/results')
a=axis([.15,.127,.531,.137]);a.set_xlim(-1.6,4.6);a.set_ylim(-.6,1.6);a.set_yticks([0,1],['Mixed','Returns + pops'])
a.axvline(0,color=ink,lw=1.2)
for i,k in enumerate(['mixed','returns']):
    diff=[v[k]['median']['direct_ref']-v[k]['median']['slim_new'] for v in q['trials']]
    assert min(diff)>-1.6 and max(diff)<4.6
    for j,v in enumerate(diff):a.scatter(v,i+.105*((j%5)-2),s=27,color=teal if v>0 else orange,alpha=.63)
    m=statistics.median(diff);a.plot([m]*2,[i-.37,i+.37],lw=2.4,color=blue)
    txt(.715,.158+.062*i,f'{m:.2f} ns median    •    {sum(x>0 for x in diff)}/25 faster',11,teal,True)
txt(.048,.041,'Each point compares two medians of ten trials on one build and CPU. Blue ticks show paired medians. Positive values favor 185. AMD EPYC 9V45.',10,gray)
fig.savefig('result.png',dpi=165);fig.savefig('result.svg',metadata={'Date':None})
