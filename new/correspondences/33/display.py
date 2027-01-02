from pathlib import Path
import runpy,json
d=runpy.run_path('split.py')
navy='#102e44';gold='#a6451a';green='#007466';dim='#4b6372';faint='#e6ecea';white='#ffffff'
O=[]
def text(x,y,t,n=16,c=navy,w=400,a='start'):
    O.append(f'<text x="{x}" y="{y}" fill="{c}" font-size="{n}" font-weight="{w}" text-anchor="{a}">{t}</text>')
def rect(x,y,w,h,c,r=0):O.append(f'<rect x="{x}" y="{y}" width="{w}" height="{h}" fill="{c}" rx="{r}"/>')
def line(x,y,u,v,c=dim):O.append(f'<path d="M{x} {y}L{u} {v}" stroke="{c}" fill="none"/>')
def svg(w,h,t):O.append(f'<svg xmlns="http://www.w3.org/2000/svg" role="img" aria-label="{t}" viewBox="0 0 {w} {h}" font-family="DejaVu Sans,Arial,sans-serif">')
svg(1200,840,'Three deliveries, a rank-only twin and an indistinguishable extra pair')
rect(0,0,1200,840,'#f2f4f0');rect(0,0,1200,140,navy)
text(48,39,'OBELISK     /     CORRESPONDENCES 33                                          PROOF PLATE    01',15,'#a4e8d8',700)
text(48,86,'When an extra delivery disappears',40,white,600)
text(48,119,'Three windows start at 7. Each circle is a real F18 delivery. The receiver observes only the ends.',18,white)
P=(9,18,36)
words=[[[0],[1],[2]],[[0],[1],[0,2]],[[0,0,0],[1],[2]]]
for i,t in enumerate(['ACTUAL WORD','WINDOW 1','WINDOW 2','WINDOW 3','RANK','PARITY','GRADE TEST']):
    text([48,289,473,657,820,915,1077][i],184,t,14,dim,700,'start'if i==0 else'middle')
for l,W in enumerate(words):
    y=244+l*112
    D=[d['burst'](3,P,7,w)for w in W]
    rect(32,y-41,1136,100,white,10)
    text(48,y,['Honest','One extra','Two extra'][l],20,navy,700)
    text(48,y+28,f'{l+3} turns',16,dim)
    for i,w in enumerate(W):
        x=289+184*i
        line(x-76,y-5,x+76,y-5)
        for k,t in enumerate(w):
            xx=x+(k-(len(w)-1)/2)*51
            color=gold if len(w)>1 and (k!=len(w)-1)else green
            O.append(f'<circle cx="{xx}" cy="{y-5}" r="21" fill="{color}"/>')
            text(xx,y+1,P[t],16,white,700,'middle')
        text(x,y+40,f'Δ = {D[i]}',16,navy,600,'middle')
    for x,t in [(820,len(d['basis'](D))),(915,d['pair'](7,d['add'](D),3)),(1077,'reject'if l==1 else'pass')]:
        text(x,y+10,t,23,gold if l==1 and x!=820 else green,700,'middle')
text(49,569,'The first and last rows give identical returned grades. No later comparison can tell them apart.',19,navy,600)
rect(32,598,1136,204,navy,12)
text(54,636,'A count cap changes the inference',23,white,600)
for i,(t,a,b)in enumerate([('At most 3','Rank alone','forces one each.'),('At most 4','Rank plus parity','forces one each.'),('5 or more allowed','The last row survives.','One and three coincide.')]):
    x=54+i*370
    text(x,681,t,19,'#f8c997'if i==2 else '#a4e8d8',700)
    text(x,722,a,18,white);text(x,751,b,18,white)
text(48,827,'Standing contract   ·   ≤ 3 stationary actors   /   mutually silent returns   /   faithful probe boundaries',15,dim)
O.append('</svg>')
plate='\n'.join(O)+'\n';Path('Plate.svg').write_text(plate)
O.clear()
svg(1200,660,'Rival rank-four inventory passes singleton probes, fails prefix challenge')
rect(0,0,1200,660,'#f2f4f0');rect(0,0,1200,121,navy)
text(44,38,'OBELISK     /     CORRESPONDENCES 33                                           PROOF PLATE    02',15,'#a4e8d8',700)
text(44,86,'Unmasking a false four-actor frame',39,white,600)
text(44,158,'Demand candidate 3. A rival orthogonal frame has all columns of weight three. It needs actors 1, 2 and 4.',17)
for i,(r,title)in enumerate([(4,'Unit probe'),(7,'Prefix probe')]):
    x=39+569*i;rect(x,185,550,365,white,10)
    text(x+22,223,title,24,navy,700);text(x+22,254,'Response mask  '+''.join(str(r>>k&1)for k in range(4)),17,dim)
    for j in range(4):
        xx=x+92+90*j;p=15^(1<<j);hot=d['dot'](p,r)
        text(xx+36,290,'Actor '+str(j+1),15,navy,600,'middle')
        for h in range(4):
            y=306+38*h
            if not j:text(x+52,y+23,h+1,16,navy,700)
            v=p>>h&1
            rect(xx,y,73,32,(green if hot else gold)if v else faint,3)
            text(xx+36,y+23,v,17,white if v else dim,600,'middle')
        text(xx+36,480,'HOT' if hot else 'COLD',15,green if hot else gold,700,'middle')
    text(x+22,524,['All three required actors can turn.','Two required actors are cold.'][i],18,[green,gold][i],700)
text(42,594,'Each row is one candidate coordinate. The three required columns XOR to 0010.',19,navy,600)
text(42,630,'A cold actor cannot contribute even if the hidden router can repeat or reorder deliveries freely.',17,dim)
O.append('</svg>')
second='\n'.join(O)+'\n';Path('Prefix.svg').write_text(second)
Path('Atlas.html').write_text(Path('atlas.in').read_text().replace('__PLATE__',plate).replace('__PREFIX__',second))
