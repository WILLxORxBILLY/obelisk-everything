"""Offline paired test explorer and deterministic proof plate."""
from pathlib import Path
import os,json
os.environ['SOURCE_DATE_EPOCH']='1798848000'
import matplotlib
matplotlib.use('Agg')
from matplotlib import pyplot as plt
root=Path(__file__).resolve().parent
data=json.loads((root/'trace_pair_data.json').read_text())
html=(root/'trace_template.html').read_text().replace('TRACE_DATA',json.dumps(data))
(root/'trace.html').write_text(html)
navy='#122F46'
teal='#007466'
rust='#B54B1B'
gray='#EAF0F2'
plt.rcParams.update({'font.size':11,'text.color':navy,'pdf.fonttype':42})
fig=plt.figure(figsize=(12,6.8))
fig.text(.04,.913,'One collision, two fiber tests',fontsize=24,weight='bold')
fig.text(.04,.85,'Passive Cone3D    /    81 rings    /    order n    /    binary dual coordinates',fontsize=13)
def dot(a,w):
    return (a&w).bit_count()%2
for k,(key,title,shade) in enumerate([('unweighted','Ordinary sum',rust),('weighted','Reciprocal weighting',teal)]):
    u=data[key]
    w=data['weight']
    mat=[x^(1<<i) for i,x in enumerate(u)]
    y=sum(dot(r,w)<<j for j,r in enumerate(mat))
    left=.04+.48*k
    fig.text(left,.764,title,weight='bold',color=shade,fontsize=16)
    ax=fig.add_axes([left,.166,.424,.552])
    ax.set_aspect('equal')
    ax.set_xlim(-1,11)
    ax.set_ylim(9,-1.4)
    ax.axis('off')
    def cell(i,j,v,bg,fg='white'):
        ax.add_patch(plt.Rectangle((j+.04,i+.04),.92,.92,color=bg,lw=0))
        ax.text(j+.5,i+.5,str(v),ha='center',va='center',color=fg)
    ax.text(-.45,-.57,'w',ha='center',va='center',weight='bold')
    ax.text(10.5,-.57,'out',ha='center',va='center',fontsize=10)
    for j in range(9):
        cell(-1.1,j,(w>>j)&1,navy)
    for i,r in enumerate(mat):
        ax.text(-.48,i+.5,str(i),ha='center',va='center')
        for j in range(9):
            hit=r&w&(1<<j)
            cell(i,j,(r>>j)&1,shade if hit else gray,'white' if hit else navy)
        cell(i,10,(y>>i)&1,navy if not(y>>i&1) else shade)
    fig.text(left,.123,'Output '+str(y)+('    /    collision survives' if not y else '    /    collision excluded'),color=shade,weight='bold')
fig.text(.04,.045,'Input 46, low bit first. Colored entries contribute to row parity. This test concerns the prefix through n only.',fontsize=11)
for ext in ['pdf','png']:
    fig.savefig(root/('trace.'+ext),dpi=180)
