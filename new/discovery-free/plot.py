"""Deterministic figures. These render the stored measurements and structural certificates."""
import json,math,struct,functools
from pathlib import Path
import matplotlib as mpl
mpl.use('Agg')
from matplotlib import pyplot as plt
from matplotlib.patches import Rectangle
mpl.rcParams.update({'font.family':'DejaVu Sans','svg.hashsalt':'care','svg.fonttype':'path'})
def get(p):return json.loads(Path(p+'.json').read_text())
ink='#152C43';gray='#475E71';grid='#D0DCE4';green='#007A69';blue='#305DB7';orange='#B34312';pale='#F6F9FB'
def txt(x,y,s,size=11,c=ink,b=False,**opts):
    fig.text(x,y,s,fontsize=size,color=c,weight='bold' if b else 'normal',**opts)
def bar(x,y,w,h,c=grid):
    fig.add_artist(Rectangle((x,y),w,h,lw=0,color=c,transform=fig.transFigure,zorder=-1))
def axis(pos):
    a=fig.add_axes(pos,facecolor=pale)
    a.tick_params(colors=gray,length=0,pad=6,labelsize=10)
    for v in a.spines.values():v.set_visible(False)
    a.grid(axis='both',color=grid,linewidth=.7);a.set_axisbelow(True)
    return a
def page(tag,title,caption):
    global fig
    fig=plt.figure(figsize=(16,9.8),facecolor=pale)
    txt(.045,.944,'OBELISK    /    TEN-BIT CONTROLLER                                      '+tag,11,green,True)
    txt(.045,.878,title,26,ink,True)
    txt(.045,.834,caption,13,gray)
    bar(.045,.8,.91,.0015)
def save(name):
    fig.savefig(name+'.png',dpi=160);fig.savefig(name+'.svg',metadata={'Date':None})
import statistics
page('01     •     FULL RESPONSE','The cost of reopening the circuit','The product count prices a Boolean program. The processor times measure compiled implementations on one host.')
txt(.045,.75,'A    /    Products and binary XORs',15,ink,True)
txt(.533,.75,'B    /    Dependent execution',15,ink,True)
txt(.045,.706,'Lower and farther left use fewer gates',11,gray)
txt(.533,.706,'Time per request, ns     •     40 paired cells per stream',11,gray)
a=axis([.095,.33,.335,.33])
a.set_xticks(range(179,186));a.set_xlim(178.7,185.55);a.set_ylim(963,1135)
a.set_xlabel('Products',color=gray,labelpad=10)
runs=['low/small1/net','low/min3/net','re/net','next/t1/net','../discovery-care/finals/ext3/net']
for i,f in enumerate(runs):
    d=get(f);x=d['ands'];y=len(d['nodes'])-x
    c=[blue,blue,green,gray,gray][i]
    a.scatter([x],[y],s=95,color=c,zorder=3)
    a.annotate(f'{x} / {y:,}',(x,y),xytext=[(8,8),(8,8),(-14,-18),(-58,10),(-20,-19)][i],textcoords='offset points',weight='bold',color=c,fontsize=11)
a=axis([.646,.331,.292,.331])
d=get('race/results')
for i,(f,label) in enumerate([('prior185','185   Earlier'),('cut185','185   Cut'),('cut181','181   Cut'),('cut179','179   Cut'),('direct53','53   Direct'),('direct47','47   Direct')]):
    y=5-i
    a.text(13.68,y,label,ha='right',va='center',color=ink,fontsize=11,weight='bold')
    for t,k,c in [(.13,'returns',green),(-.13,'mixed',blue)]:
        vals=sorted(r[k]['median'][f] for r in d['trials'])
        mid=statistics.median(vals)
        a.plot([vals[3],vals[-4]],[y+t]*2,lw=1.7,color=c)
        a.scatter([mid],[y+t],s=31,color=c,zorder=3)
        a.text(max(vals[-4]+.2,mid+.4),y+t,f'{mid:.2f}',color=c,fontsize=9,va='center')
a.set_xlim(14,29);a.set_ylim(-.6,5.6);a.set_yticks([])
txt(.66,.255,'Returns',11,green,True);txt(.75,.255,'Mixed',11,blue,True)
txt(.045,.188,'Six products change their truth values',14,ink,True)
txt(.045,.135,'The 181 / 989 program has no product operand that',11,gray)
txt(.045,.095,'covers all live calls. It preserves all 64 reply bits.',11,gray)
txt(.533,.188,'The speedup survives recompiling the older programs',13,ink,True)
txt(.533,.135,'Dots show medians. Lines span sorted observations 4–37.',11,gray)
txt(.533,.095,'Eight builds × five pinned CPUs. AMD EPYC 9V45   /   GCC 14.2.',11,gray)
save('execution')
page('02     •     LINEAR RECOVERY','Four states expose a missing bit','XOR the responses from keys 67, 76, 115 and 124. Their pins and idle answers cancel. Eight bits survive one command.')
D=get('witness/ranks')
raw=struct.unpack('<8192Q',Path('../discovery-marker/machine/raw.bin').read_bytes())
a=axis([.096,.475,.836,.233])
a.grid(False)
from matplotlib.colors import ListedColormap
field=[[(functools.reduce(int.__xor__,(raw[8*x+i] for x in D['witness']))>>j)&1 for j in range(64)] for i in range(8)]
assert [[i,j] for i,row in enumerate(field) for j,t in enumerate(row) if t]==D['choices']
a.imshow(field,cmap=ListedColormap(['#e0e8ee',orange]),aspect='auto')
a.set_xticks([0,8,16,24,32,40,48,51,58,61,63]);a.set_yticks(range(8))
a.set_ylabel('Command',color=gray,labelpad=10)
a.set_xticks([i-.5 for i in range(65)],minor=True);a.set_yticks([i-.5 for i in range(9)],minor=True)
a.grid(which='minor',color=pale,lw=.75)
txt(.096,.744,'Output bit    /    zero is least significant',12,ink,True)
txt(.679,.744,'Parity 1 at 48–51 and 58–61',12,orange,True)
for i,(title,value,note) in enumerate([('Idle plus pins','57','47 idle directions plus raw inputs'),('All commands plus pins','58','One more independent direction'),('Free pin space','11','Ten pins and the constant'),('Extra features','47','Minimum for linear readout')]):
    x=.045+.236*i;txt(x,.342,title,12,ink,True);txt(x,.244,value,25,green,True);txt(x,.192,note,9.7,gray)
bar(.045,.152,.908,.0015)
txt(.045,.102,'A single one of the eight marked bits closes the rank gap. All 512 command and bit choices were tested.',12,ink,True)
txt(.045,.056,'The 47 coordinates are transient. The original ten-bit state remains the feedback register.',11,gray)
save('witness_map')
