"""One static plate: five readings, and what each holds. Light ground, said in words too."""
from pathlib import Path
H=Path(__file__).resolve().parent
INK,SUB,LINE,A,BG,SOFT='#191919','#666666','#d9d9d9','#257de0','#ffffff','#f4f4f4'
def T(x,y,s,size=14,fill=INK,weight=400,anchor='start'): return f'<text x="{x}" y="{y}" font-size="{size}" fill="{fill}" font-weight="{weight}" text-anchor="{anchor}">{s}</text>'
def R(x,y,w,h,fill=SOFT,rx=8): return f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="{rx}" fill="{fill}"/>'
cols=(('Can be less','than everything',560),('Holds some thing','without its twin',690),('Has rings','with a sign',816))
rows=(('By meanings only, and no names','it is all that can be made',(0,0,0)),('All of it, each order an act of its own','every ring as often plus as minus',(0,0,0)),('All of it, each two compared once','which sign is who goes first: put in',(1,1,1)),('A line of acts, each joined to the newest','no rings at all (step 322)',(1,1,0)),('What a deep thing has behind it','few twins, many rings (steps 326, 330)',(1,1,1)))
b=[T(28,38,'Which readings can see a bend?',19,INK,600),T(28,60,'Each of them has the makers of whatever it has. A twin: [q, p] beside [p, q].',13.5,SUB)]
for c in cols:
    for k,l in enumerate(c[:-1]): b.append(T(c[-1],94+17*k,l,12.5,SUB,400,'middle'))
for i,(l,s,v) in enumerate(rows):
    y=124+i*54; b+=[R(28,y,848,46),T(44,y+20,l,14.5,INK,600),T(44,y+37,s,12.5,SUB)]
    for c,on in zip(cols,v): b.append(f'<circle cx="{c[-1]}" cy="{y+23}" r="9" fill="{A if on else BG}" stroke="{A if on else LINE}" stroke-width="2"/>')
b.append(T(28,420,'Filled: yes. A reading that goes by meanings only, and names nothing, is everything, and it sees no bend.',13,INK,600))
(H/'plates').mkdir(exist_ok=True); (H/'plates'/'readings.svg').write_text('<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 904 442" width="904" height="442" role="img" aria-label="Which readings can see a bend" font-family="system-ui,-apple-system,Segoe UI,Helvetica,Arial,sans-serif"><rect width="904" height="442" fill="#ffffff"/>'+''.join(b)+'</svg>\n')
