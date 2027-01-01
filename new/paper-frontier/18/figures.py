"""Static geometry from the controller, queue and proof dependencies."""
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
from ledger import direct,sweep,model,process
start('Following the physical wires','N = 5     /     SWAP INDEX',510)
for ix,W in enumerate([sweep(5)*3,[x for x in direct(4) if x>=7]]):
    y=108+205*ix;P=list(range(5));cols=[t,o,b,'#d58e25','#862f60']
    text(18,y-24,['Three scans   •   30 swaps','Signed controller   •   39 swaps'][ix],ink,19,700)
    for j in range(5):text(34,y+j*30+5,j+1,ink,16,700)
    for k,v in enumerate(W):
        q=P.copy();q[v-6],q[v-7]=P[v-7],P[v-6]
        for j,a in enumerate(P):line(65+25*k,y+j*30,90+25*k,y+q.index(a)*30,cols[a],3)
        P=q
    for j,a in enumerate(P):text(85+25*len(W),y+j*30+5,a+1,cols[a],17,700)
text(18,490,'The port is the top line. Colors follow labels. Only path swaps are shown. The head can change a value at the port.',ink,18)
save('wires')
start('One arrival passes three older residents','N = 9     /     m = 6',415)
F=model(8)['full'][4]
i=min(range(F['k']),key=lambda i:abs(F['ev'][i][2]-3))
a,d,e,A,B=F['ev'][i]
s[1]=s[1].replace('three older residents',str(e)+' older residents')
text(25,96,'Slot',ink,17,700)
def at(v):return 514+32*v
for k in range(6):
    y=129+k*37
    text(23,y+4,k+4)
    col=o if k==0 else t if B[k]>B[0] else grey
    line(at(-A[k]),y,at(B[k]),y,col,8)
    text(at(-A[k])-10,y+5,-A[k],col,16,600,'end');text(at(B[k])+10,y+5,B[k],col,16,600)
line(at(0),84,at(0),340,ink)
text(at(0),74,'Arrival',ink,16,700,'middle')
text(20,374,'Each row is the residence interval of one current bit. Orange departs ahead of the green rows.',ink,19,700)
text(20,401,'Time counts exchanges at the cut. Gray residents leave before the new one departs.',grey,17)
save('overtake')
start('A common route for two operations','OPERATOR   /   COST',363)
for i,(p0,p1,p2,c) in enumerate([('r + x','Root at the core','Translated root',t),('r + y','Two paired roots','Mixed correction',b)]):
    y=113+i*115
    box(15,y-33,175,67,pale);text(100,y+7,p0,ink,22,700,'middle')
    line(190,y,450,y,c,3);line(694,y,872,y,c,3)
    text(313,y-12,['Route','Fix x and route'][i],c,18,700,'middle')
    text(780,y-12,'Retrace',c,18,700,'middle')
    box(450,y-33,244,67,c);text(572,y+6,p1,'white',19,700,'middle')
    box(872,y-33,224,67,pale);text(983,y+6,p2,ink,19,700,'middle')
text(18,322,'Each return trip costs at most n² + O(n). The final local correction cancels everything except the square of r.',ink,19,700)
save('routes')
start('Which hypotheses buy which conclusion?','CHECKPOINT 18',404)
for i,(title,rows)in enumerate([('ANY TRACE WORD',['Rank-one response','Cyclic deadlines','Overtake accounting','Floor   1.5']),('THREE PASSES',['Reversible linear head','Flag permutations','Boundary charges','Sharp coefficient   2']),('EVERY GRAPH',['Core or token chart','Two routes or pair bills','Sign generation','Ceiling   2']),('CONTINUATION',['Choose a sign chart','Test equal sign rows','Distinguish by suffix','Exact state count'])]):
    x=18+i*274;col=[o,t,b,ink][i]
    text(x,95,title,col,17,700)
    for j,v in enumerate(rows):
        y=120+68*j
        if j:line(x+120,y-24,x+120,y,col,2)
        box(x,y,245,47,'#e9f1f1' if j<3 else col)
        text(x+121,y+30,v,ink if j<3 else 'white',17,600,'middle')
save('map')
from flags import op,piv
start('Pivots in the three complete pieces','DIMENSION 16     /     N = 9',412)
W=direct(8);idx=[0]+process(9,W)[:2]+[len(W)]
for k in range(4):
    A=op(9,W[idx[k]:idx[k+1]] if k<3 else W)
    if k==1:A=[int(f'{x:016b}'[::-1],2) for x in A]
    else:A=A[::-1]
    P=piv(A);x=26+275*k
    length=sum(i>j for l,i in enumerate(P)for j in P[l+1:])
    text(x,91,['JA','BJ','JC','J · full lift'][k],ink,20,700)
    text(x+230,91,'length '+str(length),t,16,700,'end')
    for i,a in enumerate(P):
        for j in range(16):
            box(x+14*j,109+14*i,12,12,(o if k==3 else t)if j==a else ('#e8eef0' if i%2==0 else '#f3f6f7'))
text(20,372,'Each dot records a pivot. Count inversions by pairing a dot with each lower dot to its left.',ink,18,700)
text(20,400,'53 + 96 + 66 ≥ 115. The product is forced near complete reversal by its rank-one displacement before reflection.',grey,17)
save('pivots')
start('What reaches a given output?','N = 9      /      DEGREE ONE',419)
for j in range(9):
    x=41+53*j
    for i in range(9):
        line(x,123,41+53*i,300,'#c1d4db'if i!=4 else o,1 if i!=4 else 2.8)if i!=j else None
for j in range(9):
    dot(41+53*j,123,j+1,grey if j==4 else t)
    dot(41+53*j,300,j+1,o if j==4 else b)
text(22,83,'Initial token bits',ink,18,700)
text(22,359,'Final token bits',ink,18,700)
for i in range(9):
    for j in range(9):box(700+j*29,80+i*29,26,26,pale if i==j else o if i==4 else t)
text(700,366,'Token block  I + 11ᵀ',ink,19,700)
text(20,403,'With the head held fixed, output 5 depends on eight inputs. Input 5 cancels. This missing diagonal matters.',grey,17)
save('depend')
