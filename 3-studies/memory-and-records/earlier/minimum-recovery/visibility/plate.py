"""Project the three actual probe readings and their two parity classes."""
from pathlib import Path
from itertools import combinations
from html import escape
from verify import R,recipe,parity,histogram

F=recipe(4,39)
A,B,C=recipe(1,4,6),recipe(1,4,38),recipe(4,12,16)
corners=[F^x^y^z for x in (0,A) for y in (0,B) for z in (0,C)]
worlds=[R+[v for i,v in enumerate(corners) if parity(i)==p] for p in [0,1]]
ink='#eff6ff'
bg='#081728'
sub='#abc0d7'
line='#4c6681'
gold='#ffca75'
colors=['#60ead1','#c0acff']
S=['<svg xmlns="http://www.w3.org/2000/svg" width="1920" height="1080" role="img" aria-label="The objects added to the two worlds sit on opposite tetrahedra in the cube of answers at probes 20, 5 and 2. All projected pair counts coincide.">']
def label(x,y,t,size=24,c=ink,w=400,anchor='start',mono=False):
    font='Menlo, monospace' if mono else 'Helvetica Neue, Arial, sans-serif'
    S.append(f'<text stroke="{bg}" stroke-width="{5 if mono else 0}" paint-order="stroke" x="{x}" y="{y}" font-size="{size}" fill="{c}" font-family="{font}" font-weight="{w}" text-anchor="{anchor}">{escape(str(t))}</text>')
def edge(x,y,a,b,c=line,w=2,op=1):
    S.append(f'<line x1="{x}" y1="{y}" x2="{a}" y2="{b}" stroke="{c}" stroke-width="{w}" opacity="{op}"/>')
def circle(x,y,r,c,outline='none',w=1):
    S.append(f'<circle cx="{x}" cy="{y}" r="{r}" fill="{c}" stroke="{outline}" stroke-width="{w}"/>')
S.append(f'<rect width="1920" height="1080" fill="{bg}"/>')
label(68,59,'OBELISK    /    THE THREE-PROBE THEOREM',19,colors[0],650)
label(1850,59,'PROBE ORDER     20    ·    5    ·    2',19,sub,500,'end')
label(65,137,'The same pairs can hide different objects',57,ink,600)
label(68,188,'Each corner is a three-bit answer. The 64 original objects contribute eight per corner. Each world adds four objects.',25,sub)
edge(68,222,1852,222)
edge(960,252,960,898,line,1)
for side,world in enumerate(worlds):
    s=side*928
    color=colors[side]
    h=histogram(world,[20,5,2])
    label(s+72,286,['F present','F absent'][side],36,color,600)
    label(s+883,285,['Even corners','Odd corners'][side],23,sub,500,'end')
    def coord(i):
        a,b,c=i>>2,(i>>1)&1,i&1
        return s+155+a*429+b*187,711+67*a-134*b-213*c
    for i in range(8):
        for b in (1,2,4):
            if not i&b:edge(*coord(i),*coord(i|b))
    selected=[i for i in range(8) if h[format(i,'03b')]==9]
    for i,j in combinations(selected,2):
        edge(*coord(i),*coord(j),color,3.5,.89)
    for i in range(8):
        x,y=coord(i); code=format(i,'03b')
        if i==6:circle(x,y,39,bg,gold,3)
        circle(x,y,31,color if i in selected else '#1b3046',line if i not in selected else 'none',1.5)
        label(x,y+10,h[code],29,bg if i in selected else ink,600,'middle')
        dx=-46 if i<4 else 48
        label(x+dx,y+7,code,22,gold if i==6 else ink,500,'end' if i<4 else 'start',True)
    odd=sum(v for k,v in h.items() if k.count('1')%2)
    label(s+72,874,'Objects with odd parity',24,sub)
    label(s+880,875,f'{odd} of 68',34,color,600,'end')
edge(68,914,1852,914)
label(68,970,'Every pair of original probes has the same joint counts in both worlds.',28,ink,550)
label(68,1023,'For each pair from 20, 5 and 2, the four possible answers each occur 17 times.',23,sub)
label(1850,1023,'110    ·    F’s answers',23,gold,500,'end')
S.append('</svg>')
Path(__file__).with_name('cube.svg').write_text('\n'.join(S)+'\n')
