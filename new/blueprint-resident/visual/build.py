"""Render four vector plates and the offline atlas from exact examples."""
from pathlib import Path
from itertools import combinations
from html import escape
HERE=Path(__file__).resolve().parent
W,H=1100,680
ink='#142f41'
muted='#496274'
navy='#1c4881'
green='#006a5c'
water='#e3f6ee'
amber='#b3521e'
gold='#e97224'
haze='#f2f6f7'
blue='#edf2ff'

class Plate:
    def __init__(self,n,title,subtitle):
        self.s=[f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {W} {H}" role="img" aria-label="{escape(title)}">']
        self.rect(0,0,W,H,'white')
        self.rect(0,0,W,8,green)
        self.text(36,45,'OBELISK    /    BLUEPRINT 17',15,green,700)
        self.text(W-36,45,f'PLATE   17.{n}    /    05',15,green,700,'end')
        self.text(36,98,title,39,ink,400,face="Georgia, serif")
        self.text(36,137,subtitle,18,muted)
    def text(self,x,y,t,size=18,c=ink,weight=400,align='start',face="DejaVu Sans, sans-serif"):
        self.s.append(f'<text x="{x}" y="{y}" text-anchor="{align}" font-family="{face}" font-size="{size}" font-weight="{weight}" fill="{c}">{escape(str(t))}</text>')
    def rect(self,x,y,w,h,c,r=0):
        self.s.append(f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="{r}" fill="{c}"/>')
    def metric(self,x,y,w,a,b,c=green,bg=water):
        self.rect(x,y,w,82,bg,8)
        self.text(x+15,y+28,a,15,c,600)
        self.text(x+15,y+62,b,25,c,700)
    def row(self,y,columns,entries,heading=False):
        self.rect(36,y,1028,48,water if heading else haze,4)
        for j,(x,t) in enumerate(zip(columns,entries,strict=True)):
            self.text(x,y+31,t,16 if heading else 18,green if heading else (navy if j else ink),600 if heading or not j else 400)
    def end(self,t):
        self.rect(36,607,1028,2,'#d8e2e2')
        self.text(36,646,t,16,muted)
        return ''.join(self.s)+'</svg>'

def echo():
    a=Plate(1,'The echo separates the two frames','Each lane carries y = 32 through v, x = 16 and v again. Both banks share the same linear operator L.')
    from math import sin,cos,pi
    for f,nodes in enumerate([[1,2,4,8,16,32,64,128],[14,13,11,7,16,32,64,128]]):
        def B(x,y):
            return sum((x>>i&1)*(y>>(i^q)&1) for i in range(8) for q in [1,2,4])%2
        base=36+520*f
        a.rect(base,160,508,250,haze,10)
        xy=[(base+254+194*cos(i*pi/4),293+86*sin(i*pi/4)) for i in range(8)]
        edges=0
        for i,j in combinations(range(8),2):
            if not B(nodes[i],nodes[j]):continue
            x,y=xy[i]
            X,Y=xy[j]
            color=gold if 3 in (i,j) else "#9bb4bf"
            a.s.append(f'<line x1="{x}" y1="{y}" x2="{X}" y2="{Y}" stroke="{color}" stroke-width="2.5"/>')
            edges+=1
        for i,(x,y) in enumerate(xy):
            c=green if i<4 else ink
            a.s.append(f'<circle cx="{x}" cy="{y}" r="20" fill="{c}"/>')
            a.text(x,y+5,nodes[i],15,'white',600,'middle')
        a.text(base+12,185,('U' if f else 'E')+f'   /   {edges} edges',16,ink,700)
    cols=[48,197,375,569,738,871]
    a.row(430,cols,['Rank','Edges E / U','Raw echoes','Correction','Y in E / U','Reader'],True)
    a.row(485,cols,[6,'5 / 9','0 / 12',0,'0 / 12',1])
    a.row(540,cols,[8,'12 / 20','97 / 109',97,'0 / 12',64])
    return a.end('Rank eight shown above. XOR away the common correction. At both ranks the scalar answer is 0 in E and 1 in U.')

def pilots():
    a=Plate(2,'Two jobs cover every visit','Use actor t = L⁻¹1 with 1 the all-ones vector. Pilot A launches t. Pilot B launches decimal 1.')
    for j,(kind,data) in enumerate([('Pilot A',(1,1,0)),('B when b = 0',(0,1,1)),('B when b = 1',(1,0,1)),('A and B union',(1,1,1))]):
        y=199+j*57
        a.text(44,y+28,kind,19,ink,700)
        for i,v in enumerate(data):
            x=265+i*265
            if j==0:a.text(x+120,186,['Entry v','Middle t','Return v'][i],17,muted,600,'middle')
            a.rect(x,y,249,46,green if v else haze,6)
            a.text(x+120,y+30,'Change' if v else 'Silent',17,'white' if v else muted,600,'middle')
    a.text(36,461,'b is the comparison of the resident with the second launch. Check both displacements on each lane.',17,muted)
    a.metric(36,487,327,'First changes in A','XOR = unit')
    a.metric(386,487,327,'Entry A and return B','g(d, z) = 1')
    a.metric(736,487,327,'Middle in A','Change = 1')
    return a.end('Stable wiring, genuine endpoints or blanks, protected capture and exclusive summing are assumed. A copy can pass.')
def reuse():
    a=Plate(3,'Reuse crosses a coordinate change','For actor x = 16 and signal y = 32, both rival frames U release Y = 12. The next signal is L⁻¹Y.')
    for i,(n,s,w) in enumerate([(6,60,2),(8,207,65)]):
        y=193+190*i
        a.text(36,y,'Rank '+str(n),21,ink,700)
        for j,(label,v) in enumerate([('Returned Y',12),('Send L⁻¹Y',s),('Recovered Y',12),('Raw retry gives',w)]):
            a.metric(36+262*j,y+18,242,label,v,green if j<3 else amber,water if j<3 else '#ffefe4')
        a.text(36,y+135,'The diagonal check Y(16, 16) equals L(16) = '+str([2,97][i])+'. The reference frame E returns 0 on (16, 32).',17,muted)
    a.rect(36,548,1028,45,blue,5)
    a.text(53,577,'With z = Lx and w = Ly, the second echo computes z ∗ (z ∗ w) = z ∗ w on a fixed elementary frame.',17,navy,600)
    return a.end('One three-turn call per lane costs 3n turns, plus 3n to restore its signal. Reuse needs another serviced call.')

def defects():
    a=Plate(4,'Two scalar checks expose every false survivor','Symmetric, diagonal and unit calibrated at rank six. Test the same selector twice on a candidate product.')
    for i,(label,num) in enumerate([('Calibrated',1024),('Basis tests pass',52),('Frame products',32),('Spurious',20)]):
        a.metric(36+261*i,160,244,label,num)
    a.text(36,282,'Spurious candidates by defect index d',19,ink,700)
    a.text(36,312,'Read z · (Mₓ²y + Mₓy). Orange marks rejection. Each frame product reads 00.',17,muted)
    import json
    bad=[r for r in json.loads((HERE.parent/'adversary/panel.json').read_text())['rows'] if not r['valid']]
    assert len(bad)==20
    for i,r in enumerate(bad):
        x=205+i*43
        a.text(x+19,365,r['d'],13,ink,600,'middle')
        for j,(_,_,v) in enumerate(r['witness']):
            y=380+57*j
            a.rect(x,y,38,49,amber if v else haze,4)
            a.text(x+19,y+32,v,17,'white' if v else muted,700,'middle')
    for i,s in enumerate(['(3, 4, 8)','(21, 3, 12)']):a.text(36,410+57*i,s,18,ink,700)
    a.text(36,532,'Among 15 pair-sum selectors, three whole-map tests are needed. Exactly 255 minimum panels work.',17,ink)
    a.text(36,571,'The second scalar test uses a three-bit selector. Its permitted directions change the problem.',17,navy)
    return a.end('This panel tests arithmetic. A consistent product can still belong to the wrong physical source.')

"""Charge aggregate trials and give the signatures in decimal, first trial at bit zero."""

def aggregate():
    a=Plate(5,'Only the sum of the final changes leaves the rack','Release one vector per trial. Compare with cᵧ u, where cᵧ = B(t, y) and u is the all-ones vector.')
    for i,(n,ys,cs,targets) in enumerate([(6,[5,16,35],'011','0, 63, 63'),(8,[246,131,233,185],'0111','0, 255, 255, 255')]):
        x=36+i*522
        a.rect(x,160,506,184,haze,9)
        a.text(x+18,194,'Rank '+str(n)+'    /    '+str(len(ys))+' trials',22,green,700)
        a.text(x+18,229,'Signals    '+', '.join(map(str,ys)),19,ink)
        a.text(x+18,264,'c    '+cs+'      •      XORs    '+targets,18,ink)
        cost=3*n*len(ys)
        a.text(x+18,316,f'{cost} forward + {cost} undo turns',19,navy,600)
    a.text(36,389,'Resident signatures in trial order    /    one light or dark square per response bit',18,ink,600)
    for i,rows in enumerate([[[5,3,1,1,4,5],[3,5,7,7,4,5]],[[11,15,7,13,6,5,7,4],[5,1,9,3,6,5,7,4]]]):
        x=36+522*i
        for j,row in enumerate(rows):
            y=420+53*j
            a.text(x,y+21,'EU'[j],17,ink,700)
            for k,v in enumerate(row):
                for h in range(i+3):
                    a.rect(x+32+k*58+h*12,y,10,29,green if (v>>h)&1 else '#e3eaee',2)
    a.text(36,561,'A dark bit means a hit. Rows are inspection data. The instrument receives only the aggregate.',18,muted)
    return a.end('Stable actual residents or blanks are required. A same-value replacement can pass every trial.')

def build(write=True):
    files={f.__name__+'.svg':f() for f in [echo,pilots,reuse,defects,aggregate]}
    read=lambda f:(HERE/f).read_text()
    files['index.html']=read('frame.in').replace('@@AGG@@',read('aggregate.in')).replace('@@STYLE@@',read('style.css')).replace('@@PLATES@@','\n'.join(files.values())).replace('@@JS@@','\n'.join(read(f+'.js') for f in ['engine','display','aggregate','ui']))
    if write:
        for path,s in files.items():(HERE/path).write_text(s)
    return files
if __name__=='__main__':build()
