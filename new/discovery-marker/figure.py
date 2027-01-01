"""Draw the actual forward and reverse trajectory, costs, and measured distributions."""
from pathlib import Path
import json
import matplotlib as mpl
mpl.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.patches import Rectangle
mpl.rcParams.update({'svg.hashsalt':'marker','svg.fonttype':'path','font.family':'DejaVu Sans'})
def read(f):return json.loads(Path(f+'.json').read_text())
d=read('symmetric')['5'];q=set(map(tuple,d['read']))
w='ABCAEBDDC'
p=();lamp=0;rows=[]
for i,a in enumerate(w+w[::-1]):
    j='ABCDE'.index(a);u=j in d['roles']
    new=p+(j,) if i<9 else p[:-1]
    if i>=9:assert p[-1]==j
    t=p in q;hit=t and u;lamp^=hit
    rows.append([t,u,hit,lamp]);p=new
assert not p and not lamp and rows[8][-1]
fig=plt.figure(figsize=(15.5,9.4),facecolor='#F8FAFC')
ink='#142E43';gray='#456076';muted='#D9E4EC';teal='#007868';blue='#275DC0';red='#BA4917'
def text(x,y,t,s=11,col=ink,b=False,**kw):
    fig.text(x,y,t,fontsize=s,color=col,weight='bold' if b else 'normal',**kw)
def bar(x,y,w,h,c=muted):
    fig.add_artist(Rectangle((x,y),w,h,transform=fig.transFigure,color=c,lw=0,zorder=-2))
text(.05,.941,'OBELISK     /     THE SILENT MARKER',12,teal,True)
text(.05,.88,'One product carries the sign in both directions',26,ink,True)
text(.05,.834,'The marker E changes the history while holding the sign. A pop uses the same update as a push.',14,gray)
x0=.23;dx=.0403
text(x0,.774,'FORWARD   /   committed letter',10,blue,True)
text(x0+9*dx,.774,'UNDO   /   letter removed',10,teal,True)
for j,(a,r) in enumerate(zip(w+w[::-1],rows)):
    x=x0+j*dx
    if a=='E':bar(x-.001,.517,dx-.001,.243,'#F8DEC9')
    text(x+dx*.46,.731,a,12,red if a=='E' else ink,True,ha='center')
    for k,(bit,col) in enumerate(zip(r,[blue,blue,red,teal])):
        y=.67-.048*k
        bar(x,y,dx-.003,.040,col if bit else ('#F6D6B6' if a=='E' else '#E7EEF4'))
        text(x+dx*.46,y+.012,str(int(bit)),10,'white' if bit else gray,bit,ha='center')
bar(x0+9*dx-.0027,.517,.0016,.245,ink)
for k,t in enumerate(['History predicate Q','Outside pair B or D','Product · toggle','Sign after step']):
    text(.05,.681-.048*k,t,12,[ink,ink,red,teal][k],True)
text(.05,.469,'Q is read before the step. The committed letter comes from the controller. A denial emits no letter and holds the sign.',11,gray)
bar(.05,.435,.90,.0018)
text(.05,.381,'A   /   Paid products per evaluation',15,ink,True)
text(.05,.34,'Prior implementation in gray. Each pair has the same interface.',10,gray)
P=read('route/price')['checks'];F=read('flow/summary')
for j,(label,a,b) in enumerate([('47 answers',254,P['rank0']['parts'][0]),('Raw request',P['split0']['change'],P['rank0']['change']),('Wide record',F['separate']['change'],F['cross']['change'])]):
    y=.254-.082*j
    text(.05,y+.016,label,11,ink,True)
    for k,v,col in [(1,a,gray),(0,b,teal)]:
        bar(.174,y+.031*k,v*.00055,.026,col)
        text(.181+v*.00055,y+.003+.031*k,str(v),10,col,True)
text(.05,.046,'The wide record stores 230 bits. The raw circuit retains ten.',10,gray)
bar(.49,.04,.001,.357)
text(.518,.381,'B   /   Measured time per request',15,ink,True)
text(.518,.34,'Nanoseconds, log scale. Dots show run medians. Lines mark their median.',10,gray)
ax=fig.add_axes([.653,.101,.296,.204],facecolor='none')
ax.set_xscale('log');ax.set_xlim(.9,4000);ax.set_ylim(-.55,4.55)
ax.set_xticks([1,10,100,1000],['1','10','100','1,000']);ax.minorticks_off()
ax.set_yticks(range(5),['Dense table','Raw table','Slice rank','Previous split','Wide record'])
ax.tick_params(length=0,pad=9,labelsize=10,colors=gray)
ax.grid(axis='x',color=muted,lw=1)
for s in ax.spines.values():s.set_visible(False)
import statistics
data=[read('bench'),read('repeat'),read('verification/bench')]+read('stability')['measurements']
for j,m in enumerate(['packed','raw','small','split','wide']):
    for i,(k,col) in enumerate([('returns',blue),('mixed',red)]):
        t=[run[k]['median'][m] for run in data];y=j+.14-.28*i
        ax.scatter(t,[y]*len(t),s=22,alpha=.38,c=col,lw=0)
        ax.vlines(statistics.median(t),y-.12,y+.12,color=col,lw=2)
text(.518,.041,'Returns and pops',10,blue,True)
text(.674,.041,'Mixed requests',10,red,True)
text(.95,.041,'18 runs per stream',9,gray,ha='right')
fig.savefig('marker.png',dpi=160)
fig.savefig('marker.svg',metadata={'Date':None})
