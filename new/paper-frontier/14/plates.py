from pathlib import Path
"""Two vector plates, each drawn from checked fixture records."""
import json,os
os.environ['SOURCE_DATE_EPOCH']='1798761600'
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.patches import Circle,Rectangle
import numpy as np
plt.rcParams.update({'font.family':'DejaVu Sans','svg.hashsalt':'atlas','svg.fonttype':'none','pdf.fonttype':42})
D=json.load(open('results.json'));A=json.load(open('audit.json'))
C=D['chart'][1];M=json.load(open('model.json'))
ink='#112f40';teal='#007b73';rust='#b34625';gray='#546c7a';light='#dbe6e7';gold='#de9222'
def start(number,name,desc):
    global fig,ax
    fig=plt.figure(figsize=(12,7.6))
    ax=fig.add_axes([0,0,1,1],xlim=(0,1200),ylim=(760,0));ax.axis('off')
    write(42,36,'OBELISK    /    14      +      PLATE '+number,11,teal,1)
    write(42,82,name,24,ink,1)
    write(42,116,desc,12,gray)
    line(42,141,1158,141,light,1.2)
def write(x,y,t,size=11,c=ink,b=0,a='left'):
    ax.text(x,y,t,fontsize=size,color=c,fontweight='bold' if b else 'normal',ha=a,va='center',zorder=8)
def line(x,y,X,Y,c=light,l=1,z=1):ax.plot([x,X],[y,Y],color=c,lw=l,solid_capstyle='round',zorder=z)
def circle(x,y,r,c,z=4):ax.add_patch(Circle((x,y),r,color=c,zorder=z))
def save(n):
    for ext in ['svg','pdf','png']:plt.savefig(n+'.'+ext,dpi=172)
    plt.close()
    file=Path(n+'.svg')
    file.write_bytes(b'\n'.join(t.rstrip() for t in file.read_bytes().split(b'\n')))
start('01','One square is local. The obstruction is global.','Reversed rank-eight pool   /   Amber follows the actual return. Each of the 30 transitions serves two actor pairs.')
write(42,177,'A    /    THE TEN GRADES',12,teal,1)
pts=np.array(M['pts'],float)
n=np.array([1,.27,.36]);n=n/np.linalg.norm(n)
u=np.cross([0,1,0],n);u/=np.linalg.norm(u);v=np.cross(u,n)
xy=pts@np.array([u,v]).T*1.88+[307,430]
f=C['F'][12]
for j,(a,b)in enumerate(C['E']):
    h=j in f['sides']
    line(*xy[a],*xy[b],gold if h else '#aec1c9',5 if h else 1.4,3 if h else 1)
for i,(x,y) in enumerate(xy):
    circle(x,y,21,'white');circle(x,y,19,teal if i in f['actors'] else '#ae580c'if i in f['ring']else ink,5)
    write(x,y,C['G'][i],10,'white',1,'center')
write(42,681,'7   →   39   →   103   →   71   →   7',14,ink,1)
write(42,715,'Teal actors 32 and 64 commute on grades.',11,gray)
write(624,177,'B    /    FIFTEEN COMMUTATORS',12,teal,1)
for k,f in enumerate(C['F']):
    i,j=divmod(k,5);x,y=678+106*j,273+114*i
    labels=[C['G'][a]for a in f['actors']]
    color=teal if k else rust
    if k==12:ax.add_patch(Rectangle((x-49,y-63),98,107,fc='#fdf0d6',ec='none'))
    write(x,y-48,' · '.join(map(str,labels)),9,ink,1,'center')
    q=[(x-24,y-23),(x+24,y-23),(x+24,y+25),(x-24,y+25)]
    for r,e in enumerate(f['sides']):
        line(*q[r],*q[(r+1)%4],rust if C['sign'][e]else '#98adb6',2,2)
        circle(*q[r],3,ink)
    write(x,y,'−'if k else '+',20,color,1,'center')
write(624,577,'Red sides reverse sign. A face multiplies its four sides.',10.8,gray)
for j,(lab,g)in enumerate([('Scalar per transition',14),('Two indices per transition',15),('Four indices per actor',15)]):
    y=616+42*j
    write(624,y,lab,10.5,ink,1)
    for i in range(15):ax.add_patch(Rectangle((855+i*16,y-9),12,18,fc=teal if i<g else rust,ec='none'))
    write(1110,y,str(g)+'/15',11,ink,1)
save('Orders')
start('02','How long until the symmetry breaks?','U8   /   A legal profile must pair to one with 142. The grid scans starts in chronological order, left to right.')
colors=['#d4e2e6','#98c3c3','#67a8ac','#3d818c','#275369','#132e4a','#c86a36','#ac3d24','#611335']
for i,z in enumerate(D['tap']['age']):
    r,c=divmod(i,64)
    ax.add_patch(Rectangle((85+16.7*c,170+r*16.7),14.9,14.9,fc=colors[z],ec=ink if z==8 else 'none',lw=1.4))
    if not c:write(67,178+r*16.7,str(i),9,gray,0,'right')
for z,count in D['tap']['hist']:
    x=54+123*z
    ax.add_patch(Rectangle((x,329),16,16,fc=colors[z],ec='none'))
    write(x+22,337,'+'+str(z)+' × '+str(count),10,ink,1)
write(45,387,'Start 221 alone first hits at lag 8. Its profiles are 16, 58, 130, 158, 228, 87, 201, 7 and 208.',12,rust,1)
line(42,419,1158,419)
write(42,450,'SHARP DEADLINES    /    FIXED VISITS UNTIL THE FIRST PASS',12,teal,1)
for j in range(25):
    x=175+j*36
    line(x,493,x,674,'#e6eeee')
    write(x,481,j,9,gray,0,'center')
for i,h in enumerate(A['schedules']):
    y=513+47*i;w=h['path']
    write(44,y,str(len(w))+' calls',12,ink,1)
    line(175,y,175+36*w[-1],y,ink,1.6)
    for t in w:circle(175+t*36,y,8,teal if t!=w[-1] else rust)
    write(1147,y,'+'+str(w[-1]),12,rust,1,'right')
write(42,720,'Teal marks an issued probe and red the final one. Three calls cannot cover the cycle at any delay.',11,gray)
save('Schedules')
