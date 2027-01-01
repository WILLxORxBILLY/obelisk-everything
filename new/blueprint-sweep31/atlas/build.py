"""Render the atlas from the sibling compiler and the grid construction."""
from pathlib import Path
import sys,json,html,math
from itertools import product,combinations
here=Path(__file__).resolve().parent
sys.path[:0]=[str(here.parent/'compiler'),str(here.parent/'two')]
from sweep import Line,backward,trace,extend,walk
from strict import Strict,compile4
from grid import taps,ordinary,recover
V=list(product(range(3),range(2)))
E=[(u,v) for u,v in combinations(V,2) if sum(abs(a-b) for a,b in zip(u,v))==1]
def compile():
    gates={}
    for cls,key,parts in [(Line,'compact',[3,4,7,4,3]),(Strict,'uniform',[6,4,7,4,6])]:
        class Record(cls):
            def apply(self,*args):
                self.frame.append(self.offset)
                super().apply(*args)
        for op in ('right','left'):
            c=Record(2);c.frame=[];c.adjacent(0,op)
            assert len(c.ops)==sum(parts)
            positions=[c.loc(i) for i in range(2)]
            guard=(1<<c.cells)-1-sum(1<<i for i in positions)
            rev=backward(c.ops,guard)
            gates[key+op]=dict(n=c.cells,p=positions,frame=c.frame+[c.offset],f=c.ops,r=rev,parts=parts)
    circuit=[compile4(2,[[0,1]],b) for b in range(2)]
    a,b=circuit;assert len(a.ops)==len(b.ops)
    diff=[j for j,(x,y) in enumerate(zip(a.ops,b.ops)) if x!=y]
    assert len(diff)==1
    return dict(g=gates,edges=[(V.index(u),V.index(v)) for u,v in E],sites=V,
        meet=dict(s=a.ops,j=diff[0],alt=b.ops[diff[0]],stats=a.stats()))
navy='#112b40';slate='#4a6170';teal='#006c61';gold='#c47b21';cream='#f5f3eb';coral='#a73827';mist='#daebe6';chalk='#ffffff'
def svg(label,title,desc):
    return [f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1220 932" width="1220" height="932" role="img" aria-label="{title}"><title>{title}</title><desc>{desc}</desc>',
        box(0,0,1220,932,chalk),box(0,0,1220,142,navy),
        txt(38,36,label,16,'#8ce1cb',700),txt(38,86,title,37,chalk,700),txt(38,121,desc,18,'#dbe7ed')]
def box(x,y,w,h,c,r=0):
    return f'<rect x="{x}" y="{y}" width="{w}" height="{h}" fill="{c}" rx="{r}"/>'
def txt(x,y,s,n=18,c=navy,b=400,pos='start'):
    return f'<text x="{x}" y="{y}" fill="{c}" font-size="{n}" font-weight="{b}" font-family="DejaVu Sans, sans-serif" text-anchor="{pos}">{html.escape(str(s))}</text>'
def line(x,y,a,b,c=slate,w=1):
    return f'<path d="M{x} {y} L{a} {b}" fill="none" stroke="{c}" stroke-width="{w}"/>'
def bit(x,j):return (x>>j)&1
def cnot(data):
    g=data['g']['compactright'];ops=g['f'];start=4
    out=svg('OBELISK   /   BLUEPRINT 31      •      PLATE A','An addition across eight sites, one fresh draw at a time','Input (1, 0) at sites 2 and 5. The unique surviving path ends at raw word 22. XOR with frame 50 yields (1, 1).')
    out.append(txt(40,180,'DRAW',15,slate,700))
    out.append(txt(40,229,'STOP',15,slate,700))
    out.append(txt(40,270,'SITE',15,slate,700))
    (end,(count,choices)),=trace(ops,start).items()
    assert end==22 and count==1
    origin=148;dx=48
    pos=0
    for name,n in zip(['Move','Dock','Add right','Undock','Return'],g['parts']):
        out.extend([box(origin+dx*pos,157,n*dx-4,31,cream,5),
          txt(origin+dx*(pos+n/2)-2,179,name,16,navy,700,'middle')]);pos+=n
    for j in range(8):
        out.extend([txt(65,299+36*j,j,18,teal if j in g['p'] else slate,700,'middle'),txt(120,299+36*j,bit(start,j),16,navy,500,'middle')])
    out.append(txt(118,269,'in',15,slate,500,'middle'))
    word=start;p={start:1};cs=[]
    for i,((l,w,m,b),stop) in enumerate(zip(ops,choices)):
        x=origin+dx*i;word^=((1<<stop)-1)<<l
        out.extend([txt(x+22,209,i+1,15,slate,500,'middle'),txt(x+22,231,stop,17,navy,700,'middle')])
        for j in range(8):
            y=276+36*j;active=l<=j<l+w;flipped=l<=j<l+stop
            out.append(box(x,y,44,32,teal if flipped else mist if active else '#f4f6f8',4))
            out.append(txt(x+22,y+22,bit(word,j),18,chalk if flipped else navy,600,'middle'))
            if bit(m,j):out.append(box(x+3,y+25,38,4,'#fbbd63' if flipped else gold))
        p=extend(p,ops[i]);cs.append((len(p),sum(p.values())))
    out.extend([box(39,585,22,19,teal,3),txt(70,601,'Flipped by stop',16),box(260,585,22,19,mist,3),txt(292,601,'Unused interval',16),
        box(492,591,30,5,gold),txt(532,601,'Tap passed',16),txt(756,601,'Digits show the raw state after each draw.',16,slate)])
    out.extend([txt(38,654,'Population after each filter',24,navy,700),txt(727,653,'Histories',17,gold,700),
        txt(865,653,'Distinct raw words',17,teal,700)])
    for tick in [0,7,14]:
        y=837-10*tick;out.extend([line(132,y,1172,y,'#dfe6e7'),txt(105,y+6,tick,16,slate,400,'end')])
    for i,(s,n) in enumerate(cs):
        x=origin+i*dx
        out.extend([box(x+7,837-10*n,15,10*n,gold,2),box(x+23,837-10*s,15,10*s,teal,2),txt(x+22,860,i+1,15,slate,400,'middle')])
    out.extend([line(38,878,1180,878),txt(38,909,'21 fresh draws   /   39 tap bits   /   61,798,095,703,125 possible histories   /   exactly one survives',19,navy,700)])
    return '\n'.join(out+['</svg>'])+'\n'

def divide(data):
    h,q=taps(V,E);z=ordinary(q);k=recover(len(V),h,z)
    assert k==17
    out=svg('OBELISK   /   BLUEPRINT 31      •      PLATE B','Two different limits on the same line','Fresh, independent prefixes. Scalar taps retain the observed equations. No earlier stop is an operand.')
    for x,title,subtitle in [(40,'01   /   Width two','Counting past the support test'),(633,'02   /   Width four','A unique conditional AND')]:
        out.extend([txt(x,193,title,19,teal,700),txt(x,234,subtitle,25,navy,700)])
    out.append(line(609,172,609,869,'#dce1e1',2))
    def loc(v):return 111+v[0]*197,306+v[1]*132
    for u,v in E:out.append(line(*loc(u),*loc(v),teal,5))
    for j,v in enumerate(V):
        x,y=loc(v)
        out.extend([f'<circle cx="{x}" cy="{y}" r="28" fill="{navy}"/>',txt(x,y+7,j,20,chalk,700,'middle')])
    out.extend([txt(40,514,'6 windows · 7 links · 8 fresh draws per link',20,navy,700),
        txt(40,551,'Each edge joins two next-tap windows. The line',18),txt(40,578,'places them on adjacent sites in overlapping times.',18),
        box(40,608,532,133,cream,9),txt(58,644,'RAW COUNT   /   ALL TAPS ZERO',15,slate,700),
        txt(58,684,f'{z:,}',23,navy,700),txt(58,719,'Support  yes     •     Parity  odd',18,teal,700),
        txt(40,782,'64 × count  mod  6,561  =  17',24,teal,700),
        txt(40,821,'The recovered digit counts independent sets.',18),txt(40,848,'Every subgraph has support and odd parity.',18)])
    out.extend([box(633,263,547,108,cream,8),txt(650,299,'ORDER FILTER   /   x ≥ y',16,teal,700),txt(650,339,'Survives   00   10   11',20,navy,700),txt(960,339,'Refused   01',20,coral,700)])
    for j,title in enumerate(['a b','c','a ≥ c','b ≥ c','1⊕a⊕c ≥ b⊕c','Paths']):
        out.append(txt([661,720,791,867,1001,1133][j],414,title,16,slate,700,'middle'))
    for i,(x,y,c) in enumerate(product([0,1],repeat=3)):
        tests=[x>=c,y>=c,(1^x^c)>=(y^c)];passed=all(tests)
        y0=428+36*i
        out.append(box(633,y0,547,34,mist if passed else '#f4f6f8',3))
        for j,label in enumerate([f'{x} {y}',c,*['pass' if t else 'fail' for t in tests],int(passed)]):
            out.append(txt([661,720,791,867,1001,1133][j],y0+23,label,17,coral if label=='fail' else teal if passed else slate,700 if j==5 else 500,'middle'))
    out.extend([txt(633,765,'One extension for each input pair',22,navy,700),txt(633,804,'Fresh draws and taps enforce all three filters.',18),
        txt(633,833,'The constraints do not select a path by themselves.',18),
        line(40,880,1180,880),txt(40,911,'Left  /  explicit grid experiment',16,slate,700),txt(633,911,'Right  /  compiled order test on Boolean wires',16,slate,700)])
    return '\n'.join(out+['</svg>'])+'\n'

def outputs():
    v=compile()
    data=json.dumps(v,separators=(',',':'),sort_keys=True)
    s=(here/'view.in').read_text().replace('__DATA__',data).replace('__JS__',(here/'app.js').read_text())
    return {'index.html':s,'addition.svg':cnot(v),'precision.svg':divide(v)}

if __name__=='__main__':
    for f,b in outputs().items():(here/f).write_text(b)

