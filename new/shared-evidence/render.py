from pathlib import Path
import json,math
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.patches import Rectangle
D={p.stem:json.loads(p.read_bytes()) for p in sorted(Path('data').glob('*.json'))}
Path('index.html').write_text(Path('template.html').read_text().replace('__DATA__',json.dumps(D,separators=(',',':'))))
ink='#14383e';sea='#138479';rust='#bd5030';sand='#f8f7f1';pale='#d3e4dc'
plt.rcParams.update({'font.size':11,'axes.edgecolor':pale,'text.color':ink,'axes.labelcolor':ink,
 'axes.titleweight':'bold','axes.titlesize':14,'axes.titlepad':15,'xtick.color':ink,'ytick.color':ink,
 'axes.spines.top':False,'axes.spines.right':False,'axes.facecolor':sand,'figure.facecolor':sand})
def page(num,name,sub):
    f=plt.figure(figsize=(13.5,8.1))
    f.text(.055,.925,'OBELISK     /     SHARED EVIDENCE      +      '+num,fontsize=11,weight='bold',color=sea)
    f.text(.055,.843,name,fontsize=28,fontfamily='serif')
    f.text(.055,.79,sub,fontsize=13)
    return f
def save(f,name,note):
    f.text(.055,.055,note,fontsize=11)
    f.savefig('plates/'+name+'.png',dpi=155)
    plt.close(f)
f=page('01','The square conceals its bank','3, 35, 4 and 68 generate ten positive grades. A change of comparison tap reveals the E/U difference.')
a=f.add_axes([.045,.18,.40,.53]);a.axis('off');a.set_aspect('equal')
V=[36,67,96,99,100]
P=[(math.sin(i*math.tau/5),math.cos(i*math.tau/5))for i in range(5)]
for i,(x,y) in enumerate(P):
    for j,(v,w) in enumerate(P[:i]):
        t=V[i]^V[j];c=rust if t in (3,4) else sea
        a.plot([x,v],[y,w],lw=2,color=c,zorder=0)
        p=.5 if i-j in (1,4) else .26
        a.text(x*p+v*(1-p),y*p+w*(1-p),str(t),ha='center',va='center',color='white',fontsize=10,
               bbox=dict(boxstyle='circle,pad=.32',fc=c,ec=sand))
    a.text(x,y,str(V[i]),ha='center',va='center',color='white',weight='bold',bbox=dict(boxstyle='circle,pad=.45',fc=ink,ec=sand))
a.set_xlim(-1.16,1.16);a.set_ylim(-1,1.2)
a=f.add_axes([.59,.26,.35,.39]);a.set_title('Distinguishable rank-eight classes',loc='left')
M=[1,9,3,6,7,15]
Z=[D['square']['modes'][m-1]['classes'] for m in M]
a.barh(range(6),Z,color=[rust,sea,sea,sea,sea,ink])
a.set_yticks(range(6),['0','0 + 3','0 + 1','1 + 2','0 + 1 + 2','All four'])
a.set_ylabel('Available numbers of B legs');a.set_xlim(0,5400)
for i,x in enumerate(Z):a.text(x+60,i,f'{x:,}',va='center',fontsize=11)
a.invert_yaxis()
f.text(.074,.135,'Dark vertices are missing. Edges are their XORs.',fontsize=11)
f.text(.59,.135,'C(3, 4, 4) agrees.  C(3, 4, 73) separates.',weight='bold',color=rust)
save(f,'square','Each menu uses the same ten grades. The three legs are independently typed only when the corresponding operation is supplied.')
f=page('02','What one scalar can exclude','A four-site switch is detected exactly when the four query colors form an affine basis.')
for i,m in enumerate([8,16]):
    a=f.add_axes([.08+.46*i,.31,.38,.37])
    L=[v for v in D['bounds']['panels'] if v['m']==m]
    a.bar([v['w'] for v in L],[v['touched']/v['sets'] for v in L],color=[rust]+[sea]*(len(L)-1))
    a.set_ylim(0,1);a.set_title(f'{m} coordinates   /   {L[0]["sets"]:,} switches',loc='left')
    a.set_xticks(range(1,len(L)+1));a.set_xlabel('Maximum width of the smallest leg')
    if not i:a.set_ylabel('Largest fraction detected')
    for x in L:a.text(x['w'],x['touched']/x['sets']+.025,str(x['touched']),ha='center',fontsize=10)
f.text(.08,.17,r'$q_{\rm adaptive}\ \geq\ \lceil (T+1)/p\rceil+T$',fontsize=21)
f.text(.54,.17,r'$q_{\rm fixed}\ \geq\ \lceil (2T+1)/p\rceil$',fontsize=21)
save(f,'switches','Numbers above bars are counts. The fractional coverage p is exact. Neither inequality requires independent recertification.')
f=page('03','Shared evidence and the cost of a switch','Rank eight   /   two substitutions   /   U installed at setup   /   every post-prefix command moved to E')
a=f.add_axes([.08,.275,.39,.41])
for q,c in zip(D['profiles'][3:],[ink,sea,rust]):
    a.plot([math.log2(x) for x in q['states']],'-o',color=c,lw=2,ms=4,label='T = '+str(q['t']))
a.set_title('Evidence at a known depth',loc='left');a.set_xlabel('Number of receipts');a.set_ylabel('log₂ residual classes');a.set_xticks(range(0,21,4));a.legend(frameon=False)
a=f.add_axes([.53,.27,.425,.4]);a.set_title('What the test harness sees',loc='left')
r=D['service']['runs'][12];assert r['moved'] and r['n']==8 and r['u']==1
for i,q in enumerate(r['data']):
    for y,c in enumerate([ink if q['source']=='U' else rust,sea if q['packet'][1] else pale,sea if q['visible'] else pale]):
        a.add_patch(Rectangle((i,2-y),.85,.76,color=c,lw=0))
a.set_xlim(0,57);a.set_ylim(-.1,3.18);a.set_yticks([.38,1.38,2.38],['Seen','True','Bank']);a.set_xticks([0,11,22,33,44,56]);a.set_xlabel('Physical scalar slot (zero based)')
a.axvline(10.93,color=ink,ls='--');a.text(2,2.24,'U',color='white',weight='bold');a.text(13,2.24,'E   /   46 calls',color='white',weight='bold')
f.text(.08,.14,'Peak at T = 2     234,280 residuals   /   18 bits',weight='bold')
f.text(.53,.14,'Same delivered transcript as the fixed U run',weight='bold',color=rust)
save(f,'evidence','Teal is a one. Substitutions occur at slots 0 and 2. Source labels and restored profiles are excluded from the learner’s observations.')
print('three static plates and offline atlas')
