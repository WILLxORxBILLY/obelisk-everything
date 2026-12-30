"""Regenerate the figure and the independent offline pair inspector from the ledger."""
import base64,csv,io,sys,json,struct
from pathlib import Path
import numpy as np,matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.colors import ListedColormap
import zstandard as zs
p=Path(sys.argv[1] if len(sys.argv)>1 else '../proof/ledger')
s=zs.ZstdDecompressor().decompress((p/'summary.csv.zst').read_bytes())
boxes=np.loadtxt(p/'boxes1024.csv',dtype=int,delimiter=',',skiprows=1)[:,1:]
raw=bytearray(269745*14)
D=np.full((734,734),np.nan)
S=np.zeros((734,734),int)
rows=[]
for r in csv.DictReader(io.StringIO(s.decode())):
    i,x,y,m,n,d,k=[int(r[a]) for a in ['id','left','right','mode','certified','depth','local']]
    z=float.fromhex(r['margin'])
    assert z>=2**-35 and x<=y
    struct.pack_into('<dIBB',raw,i*14,z,n,d,1+m+4*bool(k))
    D[x,y]=D[y,x]=-np.log2(z) if n else np.nan
    S[x,y]=S[y,x]=m+1
    rows.append((i,x,y,m,n,d,k,z))
n=len(rows);first=sum(r[3]==0 for r in rows)
lo=min(rows,key=lambda t:t[7])
print('closed',n,'open',269745-n,'first',first,'minimum',lo)
bg='#f8f9f6';ink='#142d42';green='#057e75';orange='#d46024';blue='#3a57ae'
plt.rcParams.update({'font.family':'DejaVu Sans','text.color':ink,'axes.labelcolor':ink,'xtick.color':ink,'ytick.color':ink,'axes.spines.top':False,'axes.spines.right':False,'axes.spines.bottom':False,'axes.spines.left':False})
fig=plt.figure(figsize=(13.6,10.4),facecolor=bg)
fig.text(.061,.958,'FINSTER    /    04     •     CERTIFICATE COVERAGE',size=10,weight='bold',color=green)
fig.text(.06,.904,f'{n:,} of 269,745 spectral pairs verified',size=25,weight='bold')
fig.text(.06,.867,f'Each matrix entry represents two closed shape boxes. Exchange symmetry fills the mirror image. The weights span their entire allowed interval.',size=11)
fig.text(.061,.811,'A    First pass and retries',size=14,weight='bold')
fig.text(.531,.811,'B    Weakest computed bound in each pair',size=14,weight='bold')
colors=[orange,'#cce7e0',green,blue]
for i,x in enumerate([.06,.53]):
    ax=fig.add_axes([x,.334,.386,.445],facecolor='white')
    ax.set_xlabel('Shape index',fontsize=10)
    ax.set_ylabel('Partner index',fontsize=10)
    ax.tick_params(length=0,labelsize=9)
    ax.set_xticks([0,150,300,450,600,733])
    ax.set_yticks([0,150,300,450,600,733])
    if not i:
        ax.imshow(S,origin='lower',interpolation='nearest',cmap=ListedColormap(colors),vmin=0,vmax=3)
        a,b=np.where(S>=2)
        ax.scatter(a,b,c=np.where(S[a,b]==3,blue,green),s=1.4,lw=0)
        if np.any(S==0):
            a,b=np.where(S==0);ax.scatter(a,b,c=orange,s=5,lw=0)
    else:
        im=ax.imshow(D,origin='lower',interpolation='nearest',cmap='viridis_r',vmin=0,vmax=35)
        ax.scatter([lo[1]],[lo[2]],s=75,facecolors='none',edgecolors=orange,lw=1.6)
        cb=fig.colorbar(im,cax=fig.add_axes([.92,.338,.012,.433]))
        cb.ax.tick_params(length=0,labelsize=9);cb.outline.set_visible(False)
        cb.set_label('−log₂ of certified slack lower bound',size=10)
fig.text(.07,.266,f'{first:,} first pass',color=ink,weight='bold')
fig.text(.215,.266,f'{n-first:,} after retry',color=green,weight='bold')
fig.text(.37,.266,f'{269745-n:,} open',color=orange,weight='bold')
fig.text(.541,.266,f'Ring    •    pair {lo[0]}     /     lower bound {lo[7]:.5g}',size=10.5,color=orange,weight='bold')
ax=fig.add_axes([.062,.094,.865,.115],facecolor=bg)
bins=np.arange(0,37)
values=np.array([-np.log2(r[7]) for r in rows if r[4]])
counts,_=np.histogram(values,bins)
ax.bar(bins[:-1]+.5,counts,width=.86,color=[green if k<30 else blue for k in bins[:-1]])
ax.set_yscale('log');ax.set_yticks([1,100,10000],['1','100','10,000']);ax.set_xlim(0,36);ax.set_ylim(.7,2e5)
ax.set_ylabel('Pair count',fontsize=10);ax.tick_params(labelsize=9,length=0)
ax.set_xlabel('−log₂ of the weakest computed lower bound per unordered pair',fontsize=10)
ax.grid(axis='y',color=ink,alpha=.1);ax.set_axisbelow(True)
fig.text(.061,.016,'Bounds describe accepted boxes. They depend on the subdivision. The exact contact has zero slack and is handled separately.',size=10)
fig.savefig('coverage.png',dpi=145,facecolor=bg)
with open('histogram.csv','w') as f:
    print('left,right,unordered_pairs',file=f)
    for k,t in enumerate(counts):print(k,k+1,t,sep=',',file=f)
data={'n':n,'first':first,'boxes':boxes.tolist(),'lo':lo[1:3],'bytes':base64.b64encode(raw).decode()}
Path('coverage.html').write_text(Path('coverage.in').read_text().replace('__DATA__',json.dumps(data,separators=(',',':'))))
if n!=269745:raise SystemExit(1)
