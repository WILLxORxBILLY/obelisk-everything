"""Three engineering plates in vector A3, with projection from the passed solids."""
import sys,json,math
from pathlib import Path
from collections import Counter
from reportlab.pdfgen.canvas import Canvas
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont
from reportlab.lib.units import mm
from reportlab.lib.colors import HexColor
from pypdf import PdfReader
D=Path(sys.argv[1])
scene=json.loads((D/'draw.json').read_text())
plan=json.loads((D/'schedule.json').read_text())
fonts=dict(plain='open-sans/OpenSans-Regular.ttf',bold='open-sans/OpenSans-Bold.ttf',
           mono='dejavu/DejaVuSansMono.ttf',title='dejavu/DejaVuSerif.ttf')
for k,v in fonts.items():pdfmetrics.registerFont(TTFont(k,'/usr/share/fonts/truetype/'+v))
colors=scene['colors']|dict(sheet='f9f9f5',rule='b5c5c2',wash='d5eee8',faint='f6ece5',muted='445963')
def color(k):return HexColor('#'+colors[k])
pdf=D/'Guide.pdf'
c=Canvas(str(pdf),pagesize=(420*mm,297*mm),invariant=True,pageCompression=1)
c.setTitle('Obelisk 45   /   The missing combiner   /   CAD study')
c.setAuthor('Observer composition')
def fill(k):c.setFillColor(color(k))
def stroke(k,w=.18):
    c.setLineWidth(w)
    c.setStrokeColor(color(k))
def box(x,y,w,h,col):
    fill(col);c.rect(x,y,w,h,stroke=0,fill=1)
def line(x,y,u,v,col='rule',lw=.25):
    stroke(col,lw);c.line(x,y,u,v)
def txt(x,y,s,size=4,f='plain',k='ink',align='L',limit=410):
    w=pdfmetrics.stringWidth(s,f,size)
    left={'L':x,'R':x-w,'C':x-.5*w}[align]
    assert (not x or left>=.1 and left+w<=419.9) and w<=limit,(s,x,left,w,limit)
    fill(k);c.setFont(f,size);c.drawString(left,y,s)
def para(x,y,s,w=106,size=4.25,gap=6.35,k='muted'):
    cut=''
    for word in s.split():
        t=(cut+' '+word).strip()
        if pdfmetrics.stringWidth(t,'plain',size)>w:
            txt(x,y,cut,size,'plain',k,limit=w)
            cut=word;y-=gap
        else:cut=t
    txt(x,y,cut,size,'plain',k,limit=w)
    return y-gap
def start(n,section):
    c.scale(mm,mm)
    box(0,0,420,297,'sheet')
    line(12,278,408,278,'ink',.48)
    txt(12,283,'OBELISK     /     OBSERVER  45',3.5,'bold')
    txt(211,283,section,3.55,'mono','teal','C')
    txt(408,283,'A3    ·    0%d / 03'%n,3.5,'mono','ink','R')
    line(12,14,408,14,'ink',.35)
    txt(12,7,'APERTURE    /    COMPUTATIONAL MODEL',3.2,'mono','ink')
    txt(408,7,'REPORTS 44–45    /    SYMBOLIC TEACHING ASSEMBLY',3.2,'mono','ink','R')
def datum(x,y,code,name):
    txt(x,y,code,3.65,'mono','ochre')
    txt(x+14,y,name,4.7,'bold')
def draw_image(name,x,y,w,h):
    # The print layout embeds the studio image directly from its source file.
    c.drawImage(str(D/(name+'.jpg')),x,y,width=w,height=h,preserveAspectRatio=True,anchor='c')
start(1,'01    /    READ THE MODEL')
txt(12,253,'Who acts when the marker moves?',13.25,'title')
txt(13,238,'One opening. Two possible sources. Identical returned grades.',5.35,'plain','muted')
draw_image('studio',12,22,277,208)
x=299
datum(x,221,'01','The original eight')
z=para(x,210,'The top rail lists the E installation. Its numbers identify comparison grades. The central rows show five moments in the lives of only two slots.',107)
assert z>161
line(x,168,407,168)
datum(x,155,'02','The reversible detour')
z=para(x,144,'Opening 100 by 64 gives 36. Two positive writes move that value to slot 2. Act on 128 there to obtain 164, then undo the two writes. Direct use from slot 1 gives the same answer.',107)
assert z>94
line(x,96,407,96)
datum(x,83,'03','The missing operation')
z=para(x,72,'The two lower rows are alternative programs. The gold E keys denote a required miss. Both routes return grade 128. Their tags remain distinct, so a silent output cannot be inferred from that return.',107)
assert z>21
c.showPage()
# Drawing contours come directly from the tessellation of each convex envelope.
def hull(coords):
    X=sorted(set((round(x,6),round(y,6))for x,y in coords))
    def half(pts):
        stack=[]
        for x,y in pts:
            while len(stack)>=2:
                u,v=stack[-1];p,q=stack[-2]
                if (u-p)*(y-q)-(v-q)*(x-p)>1e-7:break
                stack.pop()
            stack.append((x,y))
        return stack
    return half(X)[:-1]+half(X[::-1])[:-1]
def poly(coords,shade,edge='ink',lw=.15):
    p=c.beginPath()
    p.moveTo(*coords[0])
    for v in coords[1:]:p.lineTo(*v)
    p.close()
    stroke(edge,lw);fill(shade);c.drawPath(p,stroke=1,fill=1)
def project(origin,axis):
    ox,oy=origin
    def far(p):
        return p['origin'][2] if axis==1 else -p['origin'][1]
    for p in sorted(scene['components'],key=far):
        o=p['origin']
        v=scene['geometry'][p['model']][0]
        X,Y=ox+o[0],oy+o[axis]
        coords=hull((X+a[0],Y+a[axis])for a in v)
        if axis==1 and p['id'].endswith('_next'):
            U=max(x-X for x,y in coords)
            coords=[(X+u,Y+v)for u,v in ((-U,-.55),(U-2.9,-.55),(U-2.9,-2.1),(U,0),(U-2.9,2.1),(U-2.9,.55),(-U,.55))]
        poly(coords,p['finish'])
        if axis==1 and p['id']=='Open_reference':
            fill('body');stroke('ink',.15);c.circle(X,Y,plan['params']['access_radius'],fill=1,stroke=1)
    if axis==1:
        for lab in scene['labels']:
            x,y,z=lab['origin']
            size=lab['height']*(1.17 if len(lab['body'])>1 else 1.32)
            if lab['body']=='ORIGINAL  E':size*=.89
            txt(ox+x,oy+y-size*.346,lab['body'],size,'mono' if '→' in lab['body']else lab['font'],lab['finish'],lab['align'][0])
def dim(x,y,X,Y,caption,offset=0):
    col='muted'
    line(x,y,X,Y,col,.19)
    for u,v in [(x,y),(X,Y)]:line(u-1.1,v-1.1,u+1.1,v+1.1,col,.39)
    c.saveState();c.translate((x+X)/2,(y+Y)/2)
    if X==x:c.rotate(90)
    txt(0,1.6+offset,caption,3.18,'mono','muted','C')
    c.restoreState()

start(2,'02    /    DIMENSIONAL KEY')
cx,cy=170,151
project((cx,cy),1)
project((cx,20),2)
for x in (18,322):line(x,254,x,273,'muted',.18)
for y in (49,253):line(8,y,17,y,'muted',.18)
dim(18,269,322,269,'304')
dim(10,49,10,253,'204')
for y in (20,38.85):line(323,y,332,y,'muted',.18)
dim(330,20,330,38.85,'18.85')
for x in (92,120.5):line(x,245,x,261,'muted',.18)
dim(92,259,120.5,259,'28.5')
for y in (145,173):line(313,y,335,y,'muted',.18)
dim(332,145,332,173,'28')
for x in (102,148):line(x,197,x,204,'muted',.17)
dim(102,202,148,202,'46')
# Calibrated paper scale, with millimetre-length marks.
x=342
txt(x,263,'E   /   01',5.7,'bold')
txt(x,254,'PLAN + ELEVATION',3.2,'mono','teal')
txt(x,243,'1 : 1    /    mm',4.3,'bold')
z=para(x,234,'Print A3 at actual size. Visible contours are simplified. The STEP solids govern dimensions.',65,3.4,5.1)
line(x,203,408,203)
for i,(title,v)in enumerate([('E grade pitch','28.5'),('Frame pitch','46'),('Slot pitch','28'),('Cap diameter','19'),('Letter pitch','12.5'),('Ring bore','16')]):
    y=193-i*10
    txt(x,y,title,3.38,'plain','muted')
    txt(408,y,v,3.38,'mono','ink','R')
line(x,134,408,134)
txt(x,123,'REGISTRATION',3.5,'bold')
z=para(x,113,'Dimensions are illustrative. All figures are millimetres on the model. The algebra is unchanged under rescaling.',65,3.52,5.3)
assert z>68
txt(x,62,'CHECK SCALE',3.25,'mono','muted')
for t in range(5):
    fill('ink'if t%2==0 else 'sheet')
    stroke('ink',.24)
    c.rect(x+t*10,50,10,3.5,stroke=1,fill=1)
txt(x,44,'0',3.35,'mono')
txt(x+50,44,'50 mm',3.35,'mono','ink','R')
txt(x,25,'97 BODIES',4.5,'bold','teal')
c.showPage()
start(3,'03    /    EXPLODED VIEW')
txt(12,254,'What the route tags preserve',12.5,'title')
draw_image('exploded',12,20,232,225.55)
x=254
txt(x,234,'DISPLAY LAYERS   /   ILLUSTRATIVE OFFSET',3.65,'mono','teal')
line(x,227,408,227)
layers=Counter(p['level']for p in scene['components'])
for i,name in reversed(list(enumerate(['Base, feet and trim','Top deck','Panels, arrows, heads','Bezels and frames','Grade and letter caps','Separate route tags']))):
    y=163+i*10.6
    txt(x,y,'%02d'%i,3.65,'mono','ochre')
    txt(x+12,y,name,4,'plain')
    txt(372,y,'%d pcs'%layers[i],3.45,'mono','muted','R')
    txt(408,y,'+%d mm'%[0,26,51,74,98,125][i],3.45,'mono','ink','R')
line(x,155,408,155)
txt(x,142,'One signed comparison',6.05,'bold')
txt(x,131,'U   ABCDEBCDA     V   CBADEBADC',4.3,'mono','muted')
para(x,120,'Assume the fixed lifts and balanced readout of Report 44. Both scripts have a negative return sign at the target. The products are opposite for Γ = 0 and equal for Γ = 1.',151,4,5.75)
box(x,69,154,24,'wash')
txt(x+5,84,'Same returned tag',4.3,'bold')
txt(x+5,74,'Γ = 0    U + V = 0       Γ = 1    U − V = 0',4.1,'mono','ink')
z=para(x,58,'Keeping t0 and t1 as independently readable tags separates the terms into distinct output spaces. Neither sum can vanish for nonzero returns. Bringing the complete records together by a lawful operation is a separate demand. The gold ring marks this open question.',152,4,5.85)
assert z>16
c.showPage();c.save()
p=PdfReader(pdf)
assert len(p.pages)==3
assert all('OBELISK' in t.extract_text()for t in p.pages)
print('Three A3 plates. Readback passed.')
