"""Vector proofs for the patch and dependency structure. No layout engine required."""
from pathlib import Path
from xml.sax.saxutils import escape
ink='#162c3d';t='#006c69';o='#ad4323';b='#3d5898';grey='#637486';pale='#d9e4e7'
def start(title,stamp,h):
    s.clear()
    s.append(f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1120 {h}" font-family="Liberation Sans,Arial,sans-serif"><rect width="1120" height="{h}" fill="white"/>')
    text(16,32,title,ink,24,700)
    text(1090,32,stamp,t,16,700,'end')
    line(16,52,1090,52,pale)
def text(x,y,label,c=ink,f=17,w=400,a='start'):
    s.append(f'<text x="{x}" y="{y}" fill="{c}" text-anchor="{a}" font-size="{f}" font-weight="{w}">{escape(str(label))}</text>')
def line(x,y,a,z,c,w=2):
    s.append(f'<path d="M{x} {y}L{a} {z}" stroke="{c}" stroke-width="{w}"/>')
def box(x,y,w,h,c):
    s.append(f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="6" fill="{c}"/>')
def dot(x,y,a,c):
    s.append(f'<circle cx="{x}" cy="{y}" r="21" fill="{c}"/>')
    text(x,y+6,a,'white',17,700,'middle')
def save(name):Path(name+'.svg').write_text(''.join(s)+'</svg>\n')
s=[]
import json
data=json.load(open('tail.json'))[4]
start('Why the virtual input costs real calls','PATH LENGTH 16    /    DIMENSION 24',620)
G=data['g'];mask=0;rows=[];phi=[]
for i in [-1]+data['w']:
    if i>=0 and ((i==3)^((G[i]&mask).bit_count()%2)):mask^=1<<i
    bits=[(mask>>j)&1 for j in [3]+list(range(7,len(G)))]+[0]
    u=[a^d for a,d in zip(bits,bits[1:])]
    rows.append(u);phi.append(sum((i+1)*x for i,x in enumerate(u)))
assert max(phi)==153 and phi[-1]==153 and all(abs(y-x)<=1 for x,y in zip(phi,phi[1:]))
text(18,86,'A    /    Each strip is one bit. Green intervals carry one.',ink,20,700)
text(1087,86,'Anchor input only',o,18,700,'end')
def xx(k):return 91+983*k/len(rows)
for j in range(17):
    y=104+j*14
    if j in [0,4,8,12,16]:text(76,y+10,j+1,grey,15,600,'end')
    line(91,y+6,1074,y+6,pale,12)
    left=None
    for k,row in enumerate(rows+[[0]*17]):
        if row[j] and left is None:left=k
        if not row[j] and left is not None:
            line(xx(left),y+6,xx(k),y+6,t,12);left=None
text(18,384,'B    /    Weighted occupancy',ink,20,700)
text(1087,384,'Required rise   153     •     Constructed word   1,153',o,18,700,'end')
for n in [0,51,102,153]:
    line(91,551-n*.93,1074,551-n*.93,pale)
    text(76,556-n*.93,n,grey,15,600,'end')
s.append('<polyline fill="none" stroke="#ad4323" stroke-width="2.5" points="'+' '.join(f'{xx(i):.2f},{551-.93*v:.2f}'for i,v in enumerate(phi))+'"/>')
for i in [0,200,400,600,800,1000,1153]:text(xx(i),577,i,ink,16,400,'middle')
text(91,606,'Paid prefix   /   Every increment is −1, 0 or +1. The terminal requirement alone gives the lower bound.',ink,17)
save('traffic')
start('How the two certificates fit together','DEPENDENCIES    /    CHECKPOINT 17',568)
for i,(name,items)in enumerate([
('GENERAL ARGUMENT',[('Residual tensor','Diagonal constraint  •  trace test'),('Six roots or token pairs','Rank-six finite lemma  +  enlargement'),('Quadratic upper bound','Root routing or chord presentation'),('Quadratic lower bound','Rank one  →  compulsory path filling')]),
('DIMENSION TEN',[('Graph census','Connected tables  •  rank budget'),('Universal polynomial span','Cycle seeds  +  blind guard checks'),('Residual witnesses','Squares, mixed terms or exclusions'),('Two exact odd girths','Depth 37 disjoint  •  depth 38 meet')]),
('REPLAY',[('Direct hit rules','512 starts per word  •  binary masks'),('Lean kernel','Residuals, panels and arithmetic'),('Native signed charts','Five slots  •  two sets of nine signs'),('Observation boundary','Source, schedule and read still owed')])]):
    x=15+i*365
    text(x,98,name,[t,o,b][i],19,700)
    for j,(a,u)in enumerate(items):
        y=120+j*109
        if j:line(x+168,y-33,x+168,y,[t,o,b][i])
        box(x,y,340,81,'#eef4f5')
        box(x,y,6,81,[t,o,b][i])
        text(x+15,y+30,a,ink,19,700);text(x+15,y+59,u,ink,16)
save('map')
start('Reading a 75-call word','NINE PROBES    /    CASE A',500)
c=json.load(open('data.json'))[0]
text(18,86,'A    /    The current sign along each paid prefix',ink,20,700)
for n,h in enumerate(c['p']):
    x=sign=0;y=112+n*31
    text(77,y+15,h,ink,17,700,'end')
    for k,i in enumerate(map(int,c['w'])):
        if (h>>i&1)^((x&c['g'][i]).bit_count()%2):
            sign^=((x&c['g'][i])>>(i+1)).bit_count()%2;x^=1<<i
        line(90+k*12.6,y+9,90+k*12.6+11.7,y+9,o if sign else pale,23)
    assert x==0 and sign==c['ans'][n]
    text(1064,y+16,'−'if sign else '+',o if sign else t,23,700,'middle')
for j in range(5,76,5):text(84+j*12.6,411,j,grey,15,500,'middle')
text(17,452,'Every mask returns to zero. Three negative outcomes give trace one.',ink,20,700)
text(17,484,'Intermediate signs depend on the ordered representatives. Only the terminal panel tests the loop.',grey,18)
save('probes')
