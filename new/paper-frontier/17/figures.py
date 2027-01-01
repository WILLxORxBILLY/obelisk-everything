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

start('The two six-root charts','CONNECTED   /   NONSINGULAR',368)
for row,(name,num,m) in enumerate([('Path',21,6),('Fork',36,5)]):
    y=104+row*113
    text(20,y-5,name,ink,22,700);text(20,y+24,str(num)+' roots',grey,18)
    for j in range(m-1):line(222+104*j,y,326+104*j,y,grey,3)
    if row:line(430,y,430,y+66,grey,3);dot(430,y+66,5,o)
    for j in range(m):dot(222+104*j,y,j,t if row else b)
    text(800,y-8,'Seven-token tree' if not row else 'Quadratic routing',ink,20,700)
    text(800,y+20,'11 tables' if not row else '32 tables',grey,18)
text(18,344,'Edges record alternating pairings equal to one. Root counts include the six initial directions.',ink,18)
save('core')
start('A three-against-three cut creates the fork','TOKEN RESTRICTION',339)
for j in range(6):
    if j<5:line(170+151*j,122,321+151*j,122,ink,3)
    dot(170+151*j,122,chr(65+j),t if j<3 else b)
    if j<5:text(245+151*j,97,'swap '+str(j),o if j==2 else ink,17,700,'middle')
line(548,111,548,217,o,3);dot(548,222,'u',o)
text(588,228,'Pairs only with swap 2',o,20,700)
text(15,303,'The two colors are the sides of the cut. Consecutive swaps meet one another along the path.',ink,18)
save('cut')
start('Seven factors and one missing corner','BINARY OUTER PRODUCTS',391)
for k in range(8):
    x=29+135*k
    v=[k&1,k>>1&1,k>>2&1,1^(k.bit_count()&1)]
    text(x+48,114,['r','x','y','x+y+r','z','x+z+r','y+z+r','x+y+z'][k],o if not k else ink,18,700,'middle')
    for i in range(4):
        for j in range(4):box(x+j*25,139+i*25,23,23,(t if k else o)if v[i]*v[j] else pale)
line(152,70,152,260,o,2)
text(18,307,'Read the rows and columns in order x, y, z, r. Add the seven green matrices by XOR.',ink,20,700)
text(18,350,'Only the lower-right cell remains. It equals the orange square, even if these were formal coordinates.',grey,18)
save('flat')
start('One firing sequence opens the core','REMOVING A DARK PREFIX',339)
for i,x in enumerate([82,216,350,484,618]):
    if i:line(x-113,152,x-21,152,ink,3)
    dot(x,152,['i','1','2','3','p'][i],o if i==0 else b)
text(84,99,'Only lit guard',o,19,700)
line(639,150,762,140,grey);line(639,156,898,211,grey)
for i in range(4):line(762+i*68,140,830+i*68,140,t,3)
line(898,140,898,211,t,3)
for i in range(5):dot(762+i*68,140,i,t)
dot(898,211,5,t)
text(756,94,'Example contact  a',t,18,700)
text(18,267,'Fire toward the core. Leave a nonzero internal increment z with a · z = 0. Reverse the approach.',ink,20,700)
text(18,308,'Earlier path vertices have no direct contact. The prefix keeps a live guard after deletion.',grey,18)
save('repair')
start('Factoring a chord call','THREE TOKENS   /   ONE CHORD',362)
for j in range(3):
    x=158+j*379
    a,c,d=(x-87,206),(x,104),(x+87,206)
    line(*a,*c,grey,3);line(*c,*d,grey,3);line(*a,*d,o,3)
    for pos,val in zip([a,c,d],[[0,0,0],[1,0,1],[1,0,1]][j]):dot(*pos,val,t if val else b)
    text(x,260,['Initial P','Active chord hits','After tree swap'][j],ink,19,700,'middle')
    text(x,292,'Chord bit  '+str(int(j>0)),o,17,700,'middle')
text(18,341,'With offset one, the corrected call flips both endpoint tokens. The tree correction leaves the chord bit fixed.',grey,17)
save('chord')
