"""Three plates. python3 -I plates.py . Plate 1 is worked out here from the bank; plates 2 and 3 set out what the proofs and runs say."""
from pathlib import Path
from functools import reduce
H=Path(__file__).parent; J=[22,41,73,134,97,146,148,104]; par=lambda x:x.bit_count()&1; B=lambda x,y: par(reduce(lambda a,i:a^(J[i] if x>>i&1 else 0),range(8),0)&y); A,O,K,G,L='#257de0','#f47230','#191919','#666666','#e1e1e1'
def page(w,h,t,b): return f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {w} {h}" width="{w}" height="{h}" role="img" aria-label="{t}"><rect width="{w}" height="{h}" fill="#ffffff"/><g font-family="system-ui,sans-serif" font-size="14" fill="{K}">'+''.join(b)+'</g></svg>\n'
T=lambda x,y,s,a='start',sz=14,c=K,w=400: f'<text x="{x}" y="{y}" text-anchor="{a}" font-size="{sz}" fill="{c}" font-weight="{w}">{s}</text>'
def zero(v):
    base={}
    for i,x in enumerate(v):
        m=1<<i
        while x:
            t=x.bit_length()
            if t in base: y,q=base[t]; x^=y; m^=q
            else: base[t]=(x,m); break
        if not x: return m
bank=[99,2,100,8,16,67,36,128,96]; order=[6,8,5,0,2,7,1,3,4]; names={6:'axis 36',8:'axis 96',5:'axis 67',0:'axis 99',2:'axis 100',7:'target 128',1:'2',3:'8',4:'16'}
b=[T(20,32,'One more hit makes the sign of the target real',sz=20,w=600),T(20,56,'A filled square: this place belongs to the set that adds up to nothing. Only the sign of that whole set is real.',c=G)]
for k,(ttl,ex) in enumerate((('As it is',False),('With one more hit',True))):
    x0=110+k*430; v=bank[:]; acts=[(6,7),(8,7),(5,7),(0,7),(0,7)]+([(7,2)] if ex else [])+[(6,7),(8,7),(5,7)]; cols=[zero(v)]
    for i,j in acts: assert B(v[i],v[j]); v[j]^=v[i]; cols.append(zero(v))
    b.append(T(x0,92,ttl,w=600)); b.append(T(x0,112,'after this many hits',c=G,sz=12))
    for c,m in enumerate(cols):
        b.append(T(x0+c*30+12,130,c,'middle',12,G))
        for r,i in enumerate(order):
            on=m>>i&1; b.append(f'<rect x="{x0+c*30}" y="{138+r*26}" width="24" height="20" rx="3" fill="{(O if i==7 else A) if on else "#ffffff"}" stroke="{(O if i==7 else A) if on else L}"/>')
    if not k:
        for r,i in enumerate(order): b.append(T(x0-10,153+r*26,names[i],'end',13))
b+=[T(110,396,'The target never belongs to it. No reading can tell','start'),T(110,416,'the two routes apart, now or later.'),T(540,396,'Once the target has hit axis 100, it does.'),T(540,416,'At the end three are left: one reading tells.')]
(H/'PLATE-1-real-signs.svg').write_text(page(900,436,'Which places belong to the set that adds up to nothing, with and without one more hit',b))
b=[T(20,32,'The fewest hits that can leave a sign',sz=20,w=600),T(20,56,'By the shortest odd ring among the residents. Proved for every size; the marks are checked by trying everything.',c=G)]
X=lambda g:120+(g-3)*70; Y=lambda h:330-h*13
for h in (0,6,12,18): b+=[f'<line x1="90" x2="620" y1="{Y(h)}" y2="{Y(h)}" stroke="{L}"/>',T(80,Y(h)+5,h,'end',13,G)]
for g in (3,5,7,9): b.append(T(X(g),352,g,'middle',13,G))
b.append(T(355,376,'shortest odd ring','middle',13,G))
for col,f,seen,lab in ((A,1,(3,5,7),'two orders of the same hits'),(O,2,(3,5,7),'all brought back, sign turned')):
    b.append(f'<line x1="{X(3)}" y1="{Y(3*f)}" x2="{X(9)}" y2="{Y(9*f)}" stroke="{col}" stroke-width="2"/>'); b+= [f'<circle cx="{X(g)}" cy="{Y(g*f)}" r="6" fill="{col}" stroke="#ffffff" stroke-width="2"/>'+T(X(g)-4,Y(g*f)-12,g*f,'middle',13,K,600) for g in seen]; b.append(T(X(9)+12,Y(9*f)+5,lab))
(H/'PLATE-2-length.svg').write_text(page(840,396,'Fewest hits against the shortest odd ring',b))
cols=['a hit only on what is other','makers\' order is kept','the one more hit is done','three things read at once','a tenth place','the bank\'s own sign is known','the answer kept outside']; rows=[('Fewer hits than the odd ring: no sign',(0,),'proved, all sizes'),('Order can leave a sign at all',(0,1),'proved, odd ring needed'),('In nine places no two things ever mean the same',(0,),'proved'),('As it is, nothing inside tells the routes apart',(0,1),'proved; all 270 banks'),('The two routes told apart by one reading',(0,1,2,3,5),'proved; all 270 banks'),('The whole sign, first hits included',(0,1,2,4,5),'not in nine places; in ten, two things'),('All brought back after the reading',(0,1,2,3,6),'4 more hits, by another way for each answer'),('The next act happens',(),'not reached by any of this')]
b=[T(20,32,'What each result leans on',sz=20,w=600),T(20,56,'A mark: the result needs this. All of these but the first are supplied.',c=G)]
for c,n in enumerate(cols): b.append(f'<text transform="translate({424+c*48},196) rotate(-38)" font-size="13" fill="{G}">{n}</text>')
for r,(n,need,how) in enumerate(rows):
    y=226+r*34; b+=[f'<line x1="20" x2="1100" y1="{y-21}" y2="{y-21}" stroke="{L}"/>',T(20,y,n,w=600),T(770,y,how)]
    for c in range(7): b.append(f'<circle cx="{420+c*48}" cy="{y-5}" r="{7 if c in need else 2}" fill="{A if c in need else L}"/>')
(H/'PLATE-3-map.svg').write_text(page(1120,490,'Which premises each result depends on',b))
