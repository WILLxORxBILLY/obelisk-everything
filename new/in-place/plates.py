"""Three static plates from data.json. Light ground, two colours, all said in words too."""
import json
from math import hypot,cos,sin,pi
from pathlib import Path
H=Path(__file__).resolve().parent; D=json.loads((H/'data.json').read_text())
INK,SUB,LINE,A,B,BG,SOFT='#191919','#666666','#d9d9d9','#257de0','#f47230','#ffffff','#f4f4f4'
def svg(name,w,h,body,title):
    (H/'plates'/name).write_text(f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {w} {h}" width="{w}" height="{h}" role="img" aria-label="{title}" font-family="system-ui,-apple-system,Segoe UI,Helvetica,Arial,sans-serif"><rect width="{w}" height="{h}" fill="{BG}"/>'+''.join(body)+'</svg>\n')
def T(x,y,s,size=14,fill=INK,weight=400,anchor='start'): return f'<text x="{x:.0f}" y="{y:.0f}" font-size="{size}" fill="{fill}" font-weight="{weight}" text-anchor="{anchor}">{s}</text>'
def R(x,y,w,h,fill=SOFT,rx=8,stroke='none'): return f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="{rx}" fill="{fill}" stroke="{stroke}"/>'
def arrow(x1,y1,x2,y2,c,w=2):
    d=hypot(x2-x1,y2-y1); u,v=(x2-x1)/d,(y2-y1)/d; a,b=x2-9*u,y2-9*v
    return f'<line x1="{x1:.1f}" y1="{y1:.1f}" x2="{a:.1f}" y2="{b:.1f}" stroke="{c}" stroke-width="{w}" stroke-linecap="round"/><path d="M{x2:.1f} {y2:.1f} L{a-5*v:.1f} {b+5*u:.1f} L{a+5*v:.1f} {b-5*u:.1f} Z" fill="{c}"/>'
def ring(cx,cy,r,vals,hits,c,ry=None):
    ry=ry or r; n=len(vals); P=[(cx+r*cos(-pi/2+2*pi*i/n),cy+ry*sin(-pi/2+2*pi*i/n)) for i in range(n)]; b=[]
    for i in range(n):
        (x1,y1),(x2,y2)=P[i],P[(i+1)%n]; d=hypot(x2-x1,y2-y1); u,v=(x2-x1)/d,(y2-y1)/d; b.append(arrow(x1+25*u,y1+25*v,x2-25*u,y2-25*v,c)); b.append(T((x1+x2)/2+v*16,(y1+y2)/2-u*16+5,hits[i],13,SUB,400,'middle'))
    for (x,y),v in zip(P,vals): b+=[f'<circle cx="{x:.1f}" cy="{y:.1f}" r="22" fill="{BG}" stroke="{INK}" stroke-width="1.5"/>',T(x,y+5,v,14.5,INK,600,'middle')]
    return b
# 1 a lap of four is hidden, a lap of six shows
b=[T(28,38,'Beside the start: a lap of four is hidden, a lap of six shows',19,INK,600),T(28,60,'The target starts at 7, rank six, roster E. Beside each arrow: who hits. Here a resident put in twice gives the minus.',13.5,SUB)]
for k,(t,vals,hits,c,s1) in enumerate((("Origin's lap: 32 and 16 in turn",(7,39,55,23),(32,16,32,16),A,'After four hits: value 7, sign +. As if nothing was done.'),('One more: 32, 16 and 8 in turn',D['three'][:6],(32,16,8,32,16,8),B,'After six hits: value 7, sign −. Three hits undone.'))):
    X=28+k*430; b+=[R(X,84,402,312),T(X+20,112,t,15.5,INK,600)]+ring(X+201,236,104,vals,hits,c,92)+[T(X+20,380,s1,13,INK,600)]
b+=[T(28,430,'What shows is the count of hits, and not their order: the same hits undone one by one give the same sign.',13,SUB),T(28,450,'If a resident put in twice gives plus, neither lap shows.',13,SUB)]
svg('1-four-and-six.svg',888,470,b,'A lap of four and a lap of six')
# 2 what the target tells
b=[T(28,38,'What a target tells of its past',19,INK,600),T(28,60,'For one who knows the start and its sign. Residents in two colours, and each put in twice gives the minus.',13.5,SUB)]
rows=[('Its value','who has hit it an odd number of times',1),('Its sign, beside the value','the number of hits, by fours',1),('In what order they hit','not told',0),('When, and how often round','not told, past four',0),('What it has done to others','not told: it is in them',0)]
for i,(a,c,ok) in enumerate(rows):
    y=84+i*50; b+=[R(28,y,832,40,SOFT if ok else BG,8,'none' if ok else LINE),T(46,y+26,a,14.5,INK,600 if ok else 400),T(360,y+26,c,14.5,INK if ok else SUB,600 if ok else 400)]
svg('2-what-it-tells.svg',888,348,b,'What a target tells of its past')
# 3 the two kinds of act
b=[T(28,38,'Two kinds of act, one rule for the minus',19,INK,600),T(28,60,'No minus is there just when each meaning, or each value, keeps one sign. On the right: if a resident put in twice gives the minus.',13.5,SUB)]
for k,(t,l1,l2,m1,m2) in enumerate((('Makers stay, a new thing is added',('x','y'),('[x, y]','[y, x]'),'Both orders are done: opposite words.','Without a minus only one order is used.'),('The act writes over its target',('7',),('39',),'There and back: 7 again, with the minus.','Without a minus each link is one way only.'))):
    X=28+k*430; b+=[R(X,84,402,236),T(X+20,112,t,15.5,INK,600)]
    if k==0:
        q={'x':(X+100,156),'y':(X+300,156),'[x, y]':(X+100,234),'[y, x]':(X+300,234)}
        b+=[arrow(X+100,178,X+100,210,A),arrow(X+280,172,X+150,214,A),arrow(X+300,178,X+300,210,B),arrow(X+120,172,X+250,214,B)]
        for l,(x,y) in q.items(): w=84 if '[' in l else 56; b+=[R(x-w/2,y-20,w,40,BG,20,INK),T(x,y+5,l,14.5,INK,600,'middle')]
    else:
        b+=[arrow(X+128,182,X+272,182,A),arrow(X+272,206,X+128,206,B),T(X+200,170,'32',13,SUB,400,'middle'),T(X+200,228,'32 again',13,SUB,400,'middle')]
        for l,x in (('7',X+100),('39',X+300)): b+=[f'<circle cx="{x}" cy="194" r="24" fill="{BG}" stroke="{INK}" stroke-width="1.5"/>',T(x,199,l,15,INK,600,'middle')]
    b+=[T(X+20,282,m1,13,INK,600),T(X+20,304,m2,13,SUB)]
svg('3-two-kinds.svg',888,344,b,'Two kinds of act')
print('plates',sorted(p.name for p in (H/'plates').glob('*.svg')))
