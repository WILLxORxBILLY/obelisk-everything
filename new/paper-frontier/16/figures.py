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
start('Inflating a twice-visited label','CONSTRUCTION    /    1 → 5',508)
for i in range(5):
    x=411+i*146
    s.append(f'<path d="M{x} 215 L{411+(4-i)*146} 339" fill="none" stroke="#9aabbb" stroke-dasharray="5 6" stroke-width="1.3"/>')
for j,(before,after,colors) in enumerate([(['2','4','3'],['2','x₁','3','x₂','2','x₃','3','x₄','2','x₅','3'],b),
        (['1','4','0'],['1','x₅','0','x₄','1','x₃','0','x₂','1','x₁','0'],t)]):
    y=150+j*171
    text(18,y-54,'First visit' if j==0 else 'Second visit',colors,19,700)
    text(330,y-54,'Forward copy order' if j==0 else 'Reversed copy order',colors,19,700)
    line(40,y,200,y,grey)
    for i,a in enumerate(before):dot(40+i*80,y,a,o if i==1 else colors)
    text(259,y+7,'→',grey,27,700,'middle')
    for i in range(10):
        line(338+i*73,y+(i%2)*40,338+(i+1)*73,y+((i+1)%2)*40,colors,2.4)
    for i,a in enumerate(after):dot(338+i*73,y+(i%2)*40,a,o if i%2 else colors)
box(16,414,1072,78,'#f0f5f6')
text(37,445,'Each copy meets each of the four external names exactly once.',ink,19,700)
text(37,475,'The reverse order restores all extra registers. Dashed guides identify the same copy across visits.',grey,18)
save('patch')
start('Which result closes which question?','OBELISK    /    16',442)
for j,row in enumerate([
 [('Star layer','Joint cycle-space test'),('Euler tours','Register inflation'),('Exact uniform price','Every size and layer')],
 [('General incidence','Affine mask matrix'),('Trace identity','Cycle span and residual'),('Finite sharp bound','12, 28 and 55 calls')],
 [('Grade projection','Irreducible quotient'),('Radical correction','Two central layers'),('Polynomial bound','Sharp growth still open')]]):
    for i,(a,z) in enumerate(row):
        x=16+370*i;y=77+111*j;c=[t,b,o][j]
        box(x,y,328,91,'#f1f5f6')
        line(x+3,y+4,x+3,y+87,c,5)
        text(x+18,y+35,a,c,21,700);text(x+18,y+65,z,ink,18)
        if i!=2:text(x+347,y+53,'→',grey,24,700,'middle')
text(16,428,'Matched sign access remains a separate experimental premise.',grey,18)
save('map')
