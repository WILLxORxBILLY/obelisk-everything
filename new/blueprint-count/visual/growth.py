"""Static scaling plate with exact integer labels and base-two axes."""
from pathlib import Path
from math import log2
import json,html
s=Path(__file__).resolve().parents[1]
a=[json.loads(z) for z in (s/'evidence/cross.log').read_text().splitlines() if z.startswith('{')]
a=a[6:13]
assert [r['paid'] for r in a]==[2,6,12,20,30,42,56]
out=['<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1100 685" role="img" aria-label="Growth of two-partition exact counts and charged work"><title>Growth across both starting classes</title>']
ink='#142e3b';green='#006c61';red='#a44224';grey='#486474';pale='#eaf1ee'
def box(x,y,w,h,c):
    out.append(f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="7" fill="{c}"/>')
def text(x,y,t,n=16,c=ink,b=400,al='start'):
    out.append(f'<text x="{x}" y="{y}" font-size="{n}" font-weight="{b}" font-family="DejaVu Sans,sans-serif" fill="{c}" text-anchor="{al}">{html.escape(str(t))}</text>')
def line(x,y,x2,y2,c,w=1):
    out.append(f'<path d="M{x} {y} L{x2} {y2}" stroke="{c}" stroke-width="{w}"/>')
box(0,0,1100,685,pale);box(15,15,1070,110,ink)
text(41,46,'BLUEPRINT   /   27      •      COMPLETE CROSS-HIT',15,'#90dfc9',700)
text(41,91,'One actor of each quota 1 through m in each class',32,'white',600)
box(15,140,535,436,'white');box(565,140,520,436,'white')
text(37,178,'Size of the count problem',22,ink,700)
text(38,208,'Bit scale    /    log₂ of the number of records',16,grey)
def X(i):return 84+i*69
def Y(v):return 480-7.0*v
for y in [0,8,16,24,32]:
    line(81,Y(y),507,Y(y),'#dae5df')
    text(68,Y(y)+5,y,14,grey,400,'end')
for i in range(7):text(X(i),502,i+1,15,grey,500,'middle')
text(518,502,'m',16,green,700)
for field,c,x,l in [('grid',red,40,'Labelled box'),('states',green,219,'Visited'),('arcs',ink,367,'Edges')]:
    for i,row in enumerate(a):
        y=Y(log2(row[field]))
        if i:line(X(i-1),old,X(i),y,c,2.8)
        out.append(f'<circle cx="{X(i)}" cy="{y}" r="4.6" fill="{c}" stroke="white" stroke-width="1.3"/>')
        old=y
    line(x,544,x+21,544,c,4)
    text(x+29,550,l,16,c,600)
text(589,178,'Exact measured work',22,ink,700)
text(589,207,'Live keys exclude failed children of the recurrence.',16,grey)
for x,t in zip([615,714,846,968,1060],['m','Live','Visited','Edges','Bits¹']):
    text(x,253,t,15,grey,700,'end')
for i,row in enumerate(a):
    y=291+38*i
    if i%2==0:box(583,y-24,484,34,'#f0f7f4')
    for j,(x,t) in enumerate(zip([615,714,846,968,1060],[i+1,row['live'],row['states'],row['arcs'],int(row['total']).bit_length()])):
        text(x,y,f'{t:,}',16,green if j==2 else ink,700 if j==2 else 400,'end')
text(590,552,'¹ Binary digits of the complete unsigned answer',15,grey)
box(15,590,1070,80,green)
text(40,622,'At m = 7, the labelled grid has 1,625,702,400 entries. The counter visits 652,235 keys.',19,'white',600)
text(40,651,'The preflight prices 652,181 live keys before a single history count is computed.',17,'white')
print(''.join(out)+'</svg>')
