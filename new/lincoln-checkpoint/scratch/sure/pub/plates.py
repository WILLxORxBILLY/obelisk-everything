"""One static plate: what a thing can be sure of, by the rule on the order; and the share for every thing of a depth. Light ground, said in words too."""
from pathlib import Path
import shares as r
from fractions import Fraction as Fr
H=Path(__file__).resolve().parent
INK,SUB,LINE,A,BG,SOFT='#191919','#666666','#d9d9d9','#257de0','#ffffff','#f4f4f4'
def T(x,y,s,size=14,fill=INK,weight=400,anchor='start'): return f'<text x="{x}" y="{y}" font-size="{size}" fill="{fill}" font-weight="{weight}" text-anchor="{anchor}">{s}</text>'
def R(x,y,w,h,fill=SOFT,rx=8): return f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="{rx}" fill="{fill}"/>'
rows=(('No rule on the order','Just its own past.','On average, by depth.'),('In step, each order an act','All that is less deep, in both orders.','For all things but finitely many.'),('In step, each two once','All less deep have met; the order, for its own past.','For all things but finitely many.'))
b=[T(28,38,'What can a thing be sure of?',19,INK,600),T(28,60,'It is one of the things, and it knows the rule and the start.',13.5,SUB),T(44,92,'The acts go',12.5,SUB),T(290,92,'It is sure of',12.5,SUB),T(650,92,'Its share is even (linked start)',12.5,SUB)]
for i,(a,s,e) in enumerate(rows): y=104+i*44; b+=[R(28,y,848,36),T(44,y+23,a,14,INK,600),T(290,y+23,s,13),T(650,y+23,e,13)]
G,st=r.path(4),[1,2,4,8]; o=r.run(G,st,16); live=[i for i,v in enumerate(o[-1]) if v]
lo=[];hi=[]
for d in range(3,17): c=[o[d][i] for i in live]; lo.append(float(Fr(min(c)*10,sum(c)))); hi.append(float(Fr(max(c)*10,sum(c))))
X=lambda i:76+i*58; Y=lambda v:420-(v-.4)*88
b+=[T(28,268,'In step, four start things in a row: the lowest and the highest share of a meaning, for every thing of that depth',13.5,INK,600)]
for v in (.5,1,1.5): b+=[f'<path d="M62 {Y(v):.1f}h800" stroke="{LINE}" stroke-width="1"/>',T(54,Y(v)+4,f'{v:g}',12,SUB,400,'end')]
b.append(f'<path d="M'+'L'.join(f'{X(i)} {Y(v):.1f}' for i,v in enumerate(hi))+'L'+'L'.join(f'{X(i)} {Y(v):.1f}' for i,v in reversed(list(enumerate(lo))))+f'Z" fill="{A}" fill-opacity="0.12"/>')
for s in (hi,lo): b.append('<path d="M'+'L'.join(f'{X(i)} {Y(v):.1f}' for i,v in enumerate(s))+f'" fill="none" stroke="{A}" stroke-width="2"/>'); b+=[f'<circle cx="{X(i)}" cy="{Y(v):.1f}" r="4" fill="{A}" stroke="{BG}" stroke-width="2"/>' for i,v in enumerate(s)]
b+=[T(X(1)+8,Y(hi[1])-8,'highest',12.5,SUB),T(X(1)+8,Y(lo[1])+20,'lowest',12.5,SUB),T(862,Y(1)-10,'even = 1',12.5,SUB,400,'end')]
for i in range(0,14,2): b.append(T(X(i),446,str(i+4),12,SUB,400,'middle'))
b+=[T(462,466,'depth of the thing',12.5,SUB,400,'middle')]
(H/'plates').mkdir(exist_ok=True); (H/'plates'/'sure.svg').write_text('<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 904 484" width="904" height="484" role="img" aria-label="What a thing can be sure of" font-family="system-ui,-apple-system,Segoe UI,Helvetica,Arial,sans-serif"><rect width="904" height="484" fill="#ffffff"/>'+''.join(b)+'</svg>\n')
