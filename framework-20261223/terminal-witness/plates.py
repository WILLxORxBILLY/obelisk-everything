"""Three plates. python3 -I plates.py"""
from pathlib import Path
H=Path(__file__).parent; A,O,K,G,L='#257de0','#f47230','#191919','#666666','#e1e1e1'
def page(w,h,t,b): return f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {w} {h}" width="{w}" height="{h}" role="img" aria-label="{t}"><rect width="{w}" height="{h}" fill="#ffffff"/><g font-family="system-ui,sans-serif" font-size="14" fill="{K}">'+''.join(b)+'</g></svg>\n'
T=lambda x,y,s,a='start',sz=14,c=K,w=400: f'<text x="{x}" y="{y}" text-anchor="{a}" font-size="{sz}" fill="{c}" font-weight="{w}">{s}</text>'
b=[T(20,32,'A closed product is a test only of what came after the fork',sz=20,w=600),T(20,56,'Each line is one thing and what came of it. Orange: acts that the product at the end tests. Gray: acts it can not see.',c=G)]
def dots(x0,x1,n,y,c): return [f'<circle cx="{x0+(x1-x0)*i/(n-1)}" cy="{y}" r="6" fill="{c}" stroke="#ffffff" stroke-width="2"/>' for i in range(n)]
def case(y,title,note,kind):
    o=[T(20,y-52,title,w=600),T(20,y+62,note,c=G)]
    if kind==0: o+=[f'<line x1="60" x2="700" y1="{y}" y2="{y}" stroke="{G}" stroke-width="4"/>']+dots(200,640,8,y,G)+[T(730,y+5,'no product holds the target')]
    if kind==1: o+=[f'<path d="M150,{y} C190,{y} 190,{y-36} 240,{y-36} L660,{y-36} L715,{y-10}" fill="none" stroke="{A}" stroke-width="4"/>',f'<line x1="60" x2="150" y1="{y}" y2="{y}" stroke="{G}" stroke-width="4"/>',f'<line x1="150" x2="700" y1="{y}" y2="{y}" stroke="{O}" stroke-width="4"/>']+dots(80,120,2,y,G)+dots(240,640,8,y,O)+[f'<circle cx="722" cy="{y}" r="15" fill="#ffffff" stroke="{K}" stroke-width="2"/>',T(722,y+5,'±','middle'),T(750,y+5,'tests all eight'),T(300,y-44,'the child, kept',c=G,sz=13)]
    if kind==2: o+=[f'<line x1="60" x2="460" y1="{y}" y2="{y}" stroke="{G}" stroke-width="4"/>',f'<path d="M460,{y} C490,{y} 490,{y-36} 530,{y-36} L660,{y-36} L715,{y-10}" fill="none" stroke="{A}" stroke-width="4"/>',f'<line x1="460" x2="700" y1="{y}" y2="{y}" stroke="{O}" stroke-width="4"/>']+dots(200,433,5,y,G)+dots(500,640,3,y,O)+[f'<circle cx="722" cy="{y}" r="15" fill="#ffffff" stroke="{K}" stroke-width="2"/>',T(722,y+5,'±','middle'),T(750,y+5,'tests the last three')]
    return o
b+=case(150,'No fork: nine places as they stand','However many products are read, and whatever is done later.',0)+case(292,'Fork before the gate: a tenth place','The child of the target and an axis. Reading: child, target, axis.',1)+case(434,'Fork inside the gate: nine places and one more hit','Step 286: the target hits the refused axis after the fifth hit.',2)
(H/'PLATE-1-fork.svg').write_text(page(960,520,'Lines of a target with and without a fork',b))
rows=[('10 places, target 128',24,'sharp, also mixed'),('10 places, target the axes make',22,'sharp for a finished opening'),('10 places, mixed, roster E',22,'sharp, one fixed history'),('10 places, mixed, roster U',20,'sharp, one fixed history'),('9 places, one more hit',27,'reached; only the last three hits'),('9 places, nothing read',22,'the peer\'s count')]
b=[T(20,32,'Actions from the original eight to the gate and back',sz=20,w=600),T(20,56,'Births and closings counted. Extra: one refusal, one reading, and 0 or 1 central change, or 2 hits, to turn a minus back.',c=G)]
for i,(n,v,how) in enumerate(rows):
    y=92+i*40; w=v*14; b+=[T(250,y+15,n,'end'),f'<path d="M262,{y} h{w-4} a4,4 0 0 1 4,4 v14 a4,4 0 0 1 -4,4 h-{w-4} z" fill="{G if i==5 else A}"/>',T(262+w+10,y+16,v,w=600),T(262+w+40,y+16,how,c=G)]
(H/'PLATE-2-actions.svg').write_text(page(960,350,'Actions by what is allowed',b))
cols=['a hit only on what is other','products keep the makers\' order','two births, makers kept','one silent write, asked for','the child comes from this very thing','a product of three is read','the bank stays as it is between']; R=[('A product reads the calculation times the odd acts',(0,1),'proved, any history'),('The start things\' own signs drop out',(1,),'proved, independent start'),('No fork, no test',(1,),'proved'),('Fork and child: every act after it is tested',(0,1,2,4,5),'proved, any length'),('Nine places do not do it, ten do',(0,1,2,5),'proved; both rosters'),('22 and 24 actions, there and back',(0,1,2,3,4,5,6),'all entries searched'),('A minus turned back by two hits',(0,1),'proved; 247 of 267 banks'),('The thing shown is the true one',(),'not reached by any reading'),('The next act happens',(),'not reached')]
b=[T(20,32,'What each result leans on',sz=20,w=600),T(20,56,'A mark: the result needs this. All but the first are supplied.',c=G)]
for c,n in enumerate(cols): b.append(f'<text transform="translate({424+c*48},216) rotate(-38)" font-size="13" fill="{G}">{n}</text>')
for r,(n,need,how) in enumerate(R):
    y=246+r*34; b+=[f'<line x1="20" x2="1060" y1="{y-21}" y2="{y-21}" stroke="{L}"/>',T(20,y,n,w=600),T(770,y,how)]
    for c in range(7): b.append(f'<circle cx="{420+c*48}" cy="{y-5}" r="{7 if c in need else 2}" fill="{A if c in need else L}"/>')
(H/'PLATE-3-map.svg').write_text(page(1080,545,'Which premises each result depends on',b))
