from reportlab.pdfgen import canvas
from reportlab.lib.colors import HexColor as C
import json
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont
for f in ('DejaVuSans','DejaVuSansMono','DejaVuSerif'):
 pdfmetrics.registerFont(TTFont(f,'/usr/share/fonts/truetype/dejavu/'+f+'.ttf'))
p=canvas.Canvas('Plates.pdf',pagesize=(1080,720),invariant=1)
p.setTitle('The witness interval | Obelisk 16')
white='#edf4fa';ice='#a9bece';bg='#09141f';blue='#203447';teal='#5ae1d1';gold='#f6bc79';red='#ff827a'
def rect(x,y,w,h,c):
 p.setFillColor(C(c));p.rect(x,720-y-h,w,h,fill=1,stroke=0)
def t(x,y,msg,n=14,c=white,font='',mid=False):
 p.setFillColor(C(c));p.setFont('DejaVu'+(font if font=='Serif' else 'Sans'+font),n)
 (p.drawCentredString if mid else p.drawString)(x,720-y,msg)
def title(i,h,desc):
 rect(0,0,1080,720,bg)
 t(42,39,'OBELISK   /   CORRESPONDENCES 16     +     PLATE 0'+str(i),12,teal,'Mono')
 t(42,86,h,34,white,'Serif');t(42,117,desc,15,ice)
 rect(42,656,996,1,blue)
def end(msg):
 t(42,683,msg,13,ice);p.showPage()
def line(x,y,u,v,c):
 p.setStrokeColor(C(c));p.setLineWidth(2);p.line(x,720-y,u,720-v)
def dot(x,y,r,c):
 p.setFillColor(C(c));p.circle(x,720-y,r,fill=1,stroke=0)
def caption(x,y,head,rows):
 t(x,y,head,16,gold)
 for j,msg in enumerate(rows):t(x,y+27+21*j,msg,13,ice)
title(1,'Can a write prove its own history?','Installed E bank  ·  A acts on X at the first opportunity  ·  Grades in decimal with the ordered sign')
p.drawImage('bank.png',28,158,665,413,preserveAspectRatio=True)
caption(722,180,'01   /   Read the event',['A occupies slot 6, X occupies slot 7.','X goes from +128 to +164. The gold','arrow marks the proposed direction.','Seven pair comparisons change.'])
caption(722,340,'02   /   Test the rivals',['The fixed parity panel changes by 11.','Among idle and 48 directed writes,','only 6 → 7 has that answer. Another','6 → 7 restores the entire signed bank.'])
caption(722,502,'03   /   Test the receiver',['No endpoint reveals a later sign flip.','Protection must extend to the actual','recipient or a mutation remains possible.'])
t(42,608,'Teal arcs turn on. Coral arcs turn off. Each socket carries eight binary grade indicators.',14,white)
end('CAD inspection model   /   68 solid parts   /   222 mm diameter   /   Dimensions and lighting are illustrative.')
title(2,'The pulse needs one more bit','Isolated A, X, J  ·  J duplicates the grade of X  ·  The gold event is the only permitted effective write.')
for i,(a,b,g) in enumerate([('Entry',0,'A touches both copies'),('After A → X',1,'All three pairs are hot'),('After X → A at entry',0,'Same Gram as entry')]):
 x=183+343*i
 t(x,163,a,16,gold,'',True)
 for k in [-1,1]:line(x,205,x+80*k,302,teal)
 line(x-80,302,x+80,302,teal if b else blue)
 for u,v,n in [(x,205,'A'),(x-80,302,'X'),(x+80,302,'J')]:
    dot(u,v,19,blue);t(u,v+5,n,14,white,'Mono',True)
 t(x,355,g,14,ice,'',True)
caption(48,411,'Internal repair   /   X² = +1',['Read b = B(X,J). Add f = B(A,J) ⊕ q(A) ⊕ q(X).','Checking the current phase and these two bits','forces every accepted step to wait or to fire once.','The next pulse cannot lawfully fall.'])
caption(563,411,'One direction   /   either square',['Add f = B(A,J) ⊕ B(A+X,R).','If X² = −1, replacing A by AX preserves all internal','relations. Supply R hot to both entry grades.','Use 221 for X² = +1 and 181 for X² = −1.'])
rect(48,557,980,64,blue);t(70,584,'48 prepared contexts    /    24 per square    /    1 sufficient parity in each successful menu',15,teal,'Mono')
t(70,607,'The two taps certify the triple only. Other disconnected components may still move.',14)
end('Theorem 1   /   Elementary observations through acceptance   /   Arbitrary waits   /   No occurrence scheduler derived.')
title(3,'Four channels for both banks','Every column is a comparison in lexicographic order. Filled cells enter the channel XOR. Read the two slot digits vertically.')
M=json.load(open('fixed.json'))
from itertools import combinations
for k,(i,j) in enumerate(combinations(range(9),2)):
 x=126+k*25
 for r,z in enumerate([i,j]):t(x,174+17*r,str(z),12,ice,'Mono',True)
 for u,m in enumerate(M):rect(x-10,207+36*u,20,28,teal if m>>k&1 else blue)
for j in range(4):t(55,228+36*j,'b'+str(j),15,white,'Mono')
for j,(tag,code) in enumerate([('E',[11,10,4,2]),('U',[3,8,12,10])]):
 x=50+j*508
 t(x,414,tag+'     A   B   C   D',17,white,'Mono')
 for k,v in enumerate(code):
    for h in range(4):rect(x+58+41*k,435+25*h,35,20,gold if v>>h&1 else blue)
    t(x+75+41*k,558,str(v),13,white,'Mono',True)
 caption(x+253,445,'All 15 differences',['Every nonzero sum of','the four columns must','survive the panel. A map','to three bits collapses','at least one difference.'])
t(50,615,'Tuned panel  3 bits      /      Fixed panel  4 bits      /      Direct fixed circuit  33 inputs and 62 XORs',15,teal,'Mono')
end('Theorem 2   /   Linear readings of the Gram matrix   /   Requested edge supplied   /   No charge estimate for physical taps.')
R=json.load(open('cases.json'))['routes']
title(4,'The cost of deleting cuts','Every row starts at the installed bank. Each dot marks a retained endpoint. Gold words have four distinct initial letters.')
for side in range(2):
 x=50+side*510
 for off,name in [(0,'ROUTE'),(117,'GRADE'),(282,'SIGNED + AXIS')]:t(x+off,154,name,12,ice,'Mono')
 for k,r in enumerate(R[22*side:22*side+22]):
    y=179+20*k;t(x,y,r['w'],13,gold if len(set(r['w'][:4]))==4 else white,'Mono')
    for a in range(2):
        for b in range(1,9):dot(x+122+a*165+16*(b-1),y-4,4.7,teal if b in r['c'][a]else blue)
t(50,638,'Grade needs 4 or 5 endpoints. Signed needs 3 or 4. Requiring a cut at 4 makes every signed schedule cost 4.',14,white)
end('Theorem 3   /   Exactly eight opportunities   /   No issuance evidence for the stationary refusal   /   Entry excluded.')
title(5,'The last unobserved cut','The same verdict can be delivered by incompatible histories. An end-to-end proof must exclude every such pair.')
p.drawImage('layers.png',32,154,570,389,preserveAspectRatio=True)
caption(631,172,'Time   /   Extra opportunities',['Idle twice and fire twice end identically.','An authentic cap or a record of the interior','is required to distinguish them.'])
caption(631,317,'Source   /   An equal-signed stranger',['The same nine values can be presented by a','different physical installation. No operation','on those values chooses between the two.'])
caption(631,462,'Exit   /   One later change',['Hold the execution fixed until its last read.','Flip the target before receipt. All preceding','answers agree and delivery differs.'])
t(42,622,'A complete receiver test must include the actual delivered version and every path that can change it.',16,teal)
end('Exploded assembly   /   The illustrated sockets confer no physical custody or reference.')
p.save()
