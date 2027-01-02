"""Self-contained two-window experiment and exact resource plates."""
import json,sys,itertools
from pathlib import Path
home=Path(__file__).resolve().parent
sys.path.insert(0,str(home.parents[1]/'blueprint-reciprocal32'/'turns'))
import live

def gate(tag):
    """Synthesize signed CNOT on canonical rails by minimizing reversed orientations."""
    roots=live.chart_roots(tag)
    w=[0 if i==0 else roots[-i-1] for i,t in live.unfold(tag,live.gate('CNOT',2,0))]
    table={0:[]}
    s=[0]*4
    y=[roots[j%2] for j in range(4)]
    for j,a in enumerate(w):
        col=0
        for k in range(4):
            g=a or roots[k//2]
            if live.pair(g,y[k]):
                col|=1<<k
                s[k]^=sum(((m&((1<<b)-1)|1<<b)&y[k]).bit_count() for b,m in enumerate(live.GRAM) if g>>b&1)&1
                y[k]^=g
        for k,A in list(table.items()):
            t=k^col
            if t not in table or len(A)+1<len(table[t]):table[t]=A+[j]
    assert y==[roots[i] for i in (0,1,1,0)]
    fix=table[sum(x<<i for i,x in enumerate(s))]
    return dict(roots=roots,gate=[[x,int(j in fix)] for j,x in enumerate(w)])

def data():
    d=json.loads((home.parent/'generated'/'bridge.json').read_text())
    return dict(d,B=live.GRAM,E=gate('E'),U=gate('U'))

def lin(M,x):return sum(((m&x).bit_count()&1)<<i for i,m in enumerate(M))
def syn(H,x):
    s=0
    for i,h in enumerate(H):
        if x>>i&1:s^=h
    return s

def example(d):
    z=184+5*256
    y1=(z|(syn(d['H1'],z)<<11))^1
    y2=(y1|(syn(d['H2'],y1)<<15))^(1<<9)
    u=lin(d['fromRaw'],y2)
    x=u>>17
    j=u|((x^5)<<20)
    clean=lin(d['send'],j)
    assert not syn(d['H'],clean)
    assert lin(d['recv'],clean)==j
    return y1,y2,x,u&131071,clean

ink='#102e41';green='#066957';red='#a33720';blue='#315a9a';mut='#46616e';edge='#b2c6c2';teal='#80ebc5';paper='#f7f6f0'
def t(x,y,s,n=22,c=ink,anchor='start',weight=400):
    return f'<text x="{x}" y="{y}" text-anchor="{anchor}" font-size="{n}" fill="{c}" font-weight="{weight}">{s}</text>'
def box(x,y,w,h,c,r=7):return f'<rect x="{x}" y="{y}" width="{w}" height="{h}" fill="{c}" rx="{r}"/>'
def line(x,y,a,b,c=edge,w=1):return f'<path d="M{x} {y}L{a} {b}" stroke="{c}" stroke-width="{w}"/>'
def head(i,title,desc):
    p='<svg xmlns="http://www.w3.org/2000/svg" width="1240" height="900" viewBox="0 0 1240 900" font-family="DejaVu Sans,sans-serif" style="max-width:100%;height:auto">'
    p+=box(0,0,1240,900,paper,0)+t(55,55,'OBELISK    /    BLUEPRINT 34       ·       '+i,19,green,'start',700)+line(55,78,1185,78)
    p+=t(55,141,title,43)+t(55,185,desc,21,mut)
    return p
def contact(d):
    y1,y2,x,k,w=example(d)
    p=head('01    /    CONTACT','A shared change leaves a measurable trace','A toggle moves by 101 in A’s frame. A takes six readings before and twenty-two after the move.')
    p+=box(55,219,1130,121,ink,11)
    for j,(label,val) in enumerate([('Live label / request','184 / 5'),('First word  ·  flip 1',f'{y1:,}'),('Second  ·  flip 10',f'{y2:,}'),('Unchanged k',f'{k:,}'),('Moving x',f'{x:03b}')]):
        x0=79+223*j
        p+=t(x0,257,label,18,teal)+t(x0,309,val,32,'white')
    p+=t(55,397,'Installation',19,mut)+t(350,397,'Before',19,mut)+t(543,397,'After',19,mut)+t(734,397,'Undo',19,mut)+t(924,397,'What A sees',19,mut)
    for i,(tag,r) in enumerate([('Shared',1),('Mirroring clone',1),('Independent',0),('Omitted',0)]):
        y=445+i*51;c=green if r else blue
        p+=line(55,y-32,1185,y-32)+t(55,y,tag,23)
        for a,z in [(350,x),(543,x^(5*r)),(734,x)]:
            p+=t(a,y,f'{z:03b}',24,c,'start',700)
        p+=t(454,y,'→',23,mut)+t(648,y,'→',23,mut)+t(924,y,'Moved' if r else 'Still',23,c)
    p+=t(55,661,'Received answers    /    shared case',24)+t(1185,661,'Flip 16   ·   syndrome '+str(d['H'][15]),21,red,'end')
    for i in range(28):
        a=55+40*i+(11 if i>5 else 0)
        p+=box(a,688,36,46,red if i==15 else blue if i<6 else green,5)+t(a+18,719,str((w>>i&1)^(i==15)),22,'white','middle',700)
        p+=t(a+18,759,str(i+1),15,mut,'middle')
    p+=t(55,811,'The recovered input is '+f'{y2:,}'+'. The old faults survive the inverse.',24)
    p+=t(55,856,'Two pairs of identical records remain. Distinguishing all four installations needs another observation.',20,mut)
    return p+'</svg>'
def price():
    p=head('02    /    COST','What it costs to preserve every window','Each window reads a common 17-bit record and a fresh three-bit request. One answer may be wrong.')
    p+=t(55,238,'Fixed affine readings',23,ink)+t(1185,238,'Orange segment   /   excess above six per window',19,red,'end')
    for n in [0,15,30,45,60]:
        y=558-4.6*n
        p+=line(108,y,1185,y)+t(86,y+7,str(n),18,mut,'end')
    for j,n in enumerate([28,31,35,38,41,44,48,54,60]):
        L=j+2;h=6*L;cx=170+118*j
        p+=box(cx-31,558-h*4.6,62,h*4.6,green,0)
        if n>h:p+=box(cx-31,558-n*4.6,62,(n-h)*4.6,red,0)
        p+=t(cx,546-4.6*n,str(n),20,ink,'middle',700)+t(cx,588,str(L),20,ink,'middle')
    p+=t(643,620,'Number of local windows',18,mut,'middle')
    p+=t(55,661,'At eight windows the local reading bound takes over. The price is exactly 6L thereafter.',22)
    p+=line(55,690,1185,690)
    for i,(title,n,note) in enumerate([('Receipt 1','15','one old fault'),('Receipt 2','20','two old faults'),('Receipt 3','24–25','fixed reads'),('Receipt 3','24','adaptive on rank'),('Two windows','28','active probe')]):
        x=55+229*i
        p+=t(x,732,title,20,mut)+t(x,780,n,30,green,'start',700)+t(x,814,note,19)
    p+=t(55,861,'The lower row compares different tasks. Adaptive rank access requires an explicit change of representation.',19,mut)
    return p+'</svg>'
def charts():
    d=data()
    return {'index.html':(home/'page.html').read_text().replace('DATA',json.dumps(d,separators=(',',':'))),'contact.svg':contact(d),'price.svg':price()}
if __name__=='__main__':
    for f,s in charts().items():(home/f).write_text(s)

