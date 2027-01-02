"""Deterministic vector plate and self-contained toggle matrix."""
from pathlib import Path
import json,os
os.environ['SOURCE_DATE_EPOCH']='1798848000'
import matplotlib as mpl
mpl.use('Agg')
from matplotlib import pyplot as plt
import numpy as np
base=Path(__file__).resolve().parent
d=json.loads((base/'fold_data.json').read_text())
def matrix(key):
    return np.column_stack([d['last_test'],np.array(d[key])[:,6::-1]])
A=matrix('residual')
B=matrix('without_wall')
navy='#132F46'
teal='#006F62'
orange='#B44912'
bg='#F3F5F6'
mpl.rcParams.update({'font.size':11,'text.color':navy,'pdf.fonttype':42})
fig=plt.figure(figsize=(11,6),facecolor='white')
fig.text(.055,.9,'How reflection breaks at sixteen rings',fontsize=22,weight='bold')
fig.text(.055,.84,'Passive Cone3D   /   g = 0   /   orders 2–17   /   exact binary quotient',fontsize=12)
ax=fig.add_axes([.06,.1,.43,.68])
ax.set_xlim(-1,8)
ax.set_ylim(8,-1)
ax.set_aspect('equal')
ax.axis('off')
names=['E']+['c'+str(i) for i in range(12,-1,-2)]
for i in range(8):
    ax.text(i+.5,-.45,names[i],ha='center',va='center',color=orange if not i else navy)
    ax.text(-.4,i+.5,'X'+str(i+1),ha='center',va='center')
    for j in range(8):
        col=(orange if j==0 else teal if i==j else navy) if A[i,j] else bg
        ax.add_patch(plt.Rectangle((j+.03,i+.03),.94,.94,fc=col))
        if A[i,j]:
            ax.text(j+.5,i+.5,'1',ha='center',va='center',color='white')
for y,title,copy,color in [
    (.705,'232  ordinary pivots','Unit elimination leaves eight rows.\nThe fast map is silent through four bits.',navy),
    (.505,'7  fast pivots','Divide the corrected columns by 32.\nThe wall cancels the entire first row.',teal),
    (.305,'1  exterior pivot','Divide the slow column by 64.\nIts curvature supplies the missing bit.',orange)]:
    fig.text(.535,y,title,color=color,fontsize=16,weight='bold')
    fig.text(.535,y-.095,copy,linespacing=1.5)
fig.text(.535,.106,'240 independent high rows   /   v₂(det) = 41',weight='bold')
fig.text(.535,.06,'The full value and slope test remains open.',fontsize=10)
for ext in ['pdf','png']:
    fig.savefig(base/('fold.'+ext),dpi=190)
template=(base/'fold_template.html').read_text()
def extra(M,key):
    return np.column_stack((M,np.array(d[key])[:,-1])).tolist()
data=dict(A=extra(A,'residual'),B=extra(B,'without_wall'),labels=names+['c14'])
(base/'fold.html').write_text(template.replace('DATA_HERE',json.dumps(data)))
