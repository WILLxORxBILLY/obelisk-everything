"""Three static plates. Light ground, two colours, all said in words too."""
import json
from pathlib import Path
H=Path(__file__).resolve().parent; D=json.loads((H/'data.json').read_text())
INK,SUB,LINE,A,B,BG,SOFT='#191919','#666666','#d9d9d9','#257de0','#f47230','#ffffff','#f4f4f4'
def svg(name,w,h,body,title):
    (H/'plates'/name).write_text(f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {w} {h}" width="{w}" height="{h}" role="img" aria-label="{title}" font-family="system-ui,-apple-system,Segoe UI,Helvetica,Arial,sans-serif"><rect width="{w}" height="{h}" fill="{BG}"/>'+''.join(body)+'</svg>\n')
def T(x,y,s,size=14,fill=INK,weight=400,anchor='start'): return f'<text x="{x}" y="{y}" font-size="{size}" fill="{fill}" font-weight="{weight}" text-anchor="{anchor}">{s}</text>'
def R(x,y,w,h,fill=SOFT,rx=8,stroke='none'): return f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="{rx}" fill="{fill}" stroke="{stroke}"/>'
def arrow(x1,y1,x2,y2,c,w=2):
    from math import hypot
    d=hypot(x2-x1,y2-y1); u,v=(x2-x1)/d,(y2-y1)/d; a,b=x2-9*u,y2-9*v
    return f'<line x1="{x1:.1f}" y1="{y1:.1f}" x2="{a:.1f}" y2="{b:.1f}" stroke="{c}" stroke-width="{w}" stroke-linecap="round"/><path d="M{x2:.1f} {y2:.1f} L{a-5*v:.1f} {b+5*u:.1f} L{a+5*v:.1f} {b-5*u:.1f} Z" fill="{c}"/>'
# 1 two pasts
b=[T(28,38,'If a thing is how it was made, what it has done is not in it',19,INK,600),T(28,60,'x and y make [x, y]. x is the same x before and after.',13.5,SUB)]
for k,(t,made) in enumerate((('Before',False),('After x met y',True))):
    X=28+k*430; b+=[R(X,84,402,232),T(X+20,112,t,15.5,INK,600)]
    for cx,l in ((X+90,'x'),(X+312,'y')): b+=[R(cx-34,140,68,44,BG,22,INK),T(cx,167,l,15,INK,600,'middle')]
    if made: b+=[R(X+146,232,110,44,BG,22,A),T(X+201,259,'[x, y]',15,INK,600,'middle'),arrow(X+104,186,X+168,230,A),arrow(X+298,186,X+234,230,A),T(X+20,300,'Only [x, y] shows that they met.',13,INK,600)]
    else: b.append(T(X+20,300,'Nothing in x or y says what comes.',13,INK,600))
svg('1-two-pasts.svg',888,340,b,'Two pasts')
# 2 what a rule has to read
rows=[('Nobody: only how the two were made','no past','Not enough, or it stops everything',0),('The deeper one','one past','Not enough. Another demand on it can be',0),('The one named first','one past','Not enough. Another demand on it can be',0),('The less deep one (if as deep, the first)','one past','Enough in the bare frame',1),('Both (own step)','two pasts','Enough in the bare frame',1),('Everyone (in step)','all pasts','Enough',1)]
b=[T(28,38,'One demand, asked of different pasts',19,INK,600),T(28,60,'The demand: it has met all others that are less deep than the other one. Is that enough, with "it goes on", to give all of it?',13.5,SUB)]
for i,(a,c,s,ok) in enumerate(rows):
    y=84+i*52; b+=[R(28,y,832,42,SOFT if ok else BG,8,'none' if ok else LINE),T(46,y+27,a,14.5,INK,600 if ok else 400),T(400,y+27,c,13.5,SUB),T(560,y+27,s,14.5,INK,600 if ok else 400)]
svg('2-what-a-rule-reads.svg',888,412,b,'What a rule has to read')
# 3 the two ways
b=[T(28,38,'A ring of three is there from the first act on',19,INK,600),T(28,60,'x, y and [x, y] are other to each other. So x can go round them in two orders, and the words are opposite.',13.5,SUB)]
q=((90,190),(300,120),(530,120),(300,260),(530,260))
for i,j,c,l,dy in ((0,1,A,'y',-14),(1,2,A,'x',-12),(0,3,B,'[x, y]',26),(3,4,B,'x',26)):
    (x1,y1),(x2,y2)=q[i],q[j]; s1=40 if i==0 else 72; s2=72; d=((x2-x1)**2+(y2-y1)**2)**.5; u,v=(x2-x1)/d,(y2-y1)/d; b+=[arrow(x1+s1*u,y1+s1*v*.9,x2-s2*u,y2-s2*v*.9,c),T((x1+s1*u+x2-s2*u)/2,(y1+y2)/2+dy,l,13.5,SUB,400,'middle')]
for (x,y),l,w in zip(q,('x','means x + y','means y','means y','means x + y'),(68,128,128,128,128)): b+=[R(x-w/2,y-22,w,44,BG,22,INK),T(x,y+5,l,14,INK,600,'middle')]
b+=[arrow(594,120,668,120,A),T(631,106,'[x, y]',13.5,SUB,400,'middle'),arrow(594,260,668,260,B),T(631,286,'y',13.5,SUB,400,'middle'),R(672,98,176,44,BG,22,A),T(760,125,'means x, word x',14,INK,600,'middle'),R(672,238,176,44,BG,22,B),T(760,265,'means x, word −x',14,INK,600,'middle')]
e=D['early']
b+=[T(28,328,'Both are there after 6 acts at the least. If the rule reads one past: %d. Own step: %d. In step: %d.'%(e['less'],e['own'],e['step']),13,INK,600),T(28,350,'It is the old minus: with w = [x, y], the two differ by [w, x] or [x, w]. Each two in both orders brings it.',13,SUB)]
svg('3-the-two-ways.svg',888,374,b,'The two ways')
# 4 both orders, or once
b=[T(28,38,'Each two in both orders, or each two once?',19,INK,600),T(28,60,'Where each two meet, only "once" can keep the minus out. But it needs a choice that neither the start nor the rule supplies.',13.5,SUB)]
for k,(t,items,l1,l2) in enumerate((('In both orders',('x','y','[x, y]','[y, x]'),'Change the names x and y: the same things.','The minus is there from two acts on.'),('Once',('x','y','[x, y]'),'Change the names: [y, x], not [x, y]. Another thing.','No minus need come. Who is first is not said.'))):
    X=28+k*430; b+=[R(X,84,402,170),T(X+20,112,t,15.5,INK,600)]
    for j,l in enumerate(items): b+=[R(X+20+j*92,134,82,40,BG,20,INK if j<2 else (A if j==2 else B)),T(X+61+j*92,159,l,14,INK,600,'middle')]
    b+=[T(X+20,206,l1,13,INK,600),T(X+20,230,l2,13,SUB)]
svg('4-both-or-once.svg',888,278,b,'Both orders or once')
print('plates',sorted(p.name for p in (H/'plates').glob('*.svg')))
