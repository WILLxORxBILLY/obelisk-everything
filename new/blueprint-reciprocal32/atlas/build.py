"""Build the interactive atlas and two plates using the raw relation and the rotation census."""
import csv,html,struct,math,hashlib,base64
from collections import Counter
from pathlib import Path
home=Path(__file__).resolve().parent
data=(home.parent/'raw.bin').read_bytes()
Y=struct.unpack('<8192Q',data)
active=[k for k in range(1024) if any(x!=(k<<48) for x in Y[8*k:8*k+8])]
P=[8*k+a for k in active for a in range(8)]
f=lambda q:(Y[q]>>47)&1
def route(q):
    if not f(q):return q
    b=(Y[q]>>58)&31
    assert b and not b&(b-1)
    return ((Y[q]>>48)&1023)*8+(5 if q%8<5 else b.bit_length()-1)
R=[route(q) for q in range(8192)]
assert len(P)==1848 and all(R[R[i]]==i for i in range(8192))
assert all(Y[i|7]==((i>>3)<<48) for i in range(8192) if i>>3 not in active)
def act(w):
    m={int(j):int(k) for j,k in zip(w,w[1:]+w[:1])}
    return lambda q:q//8*8+m[q%8]
def partitions(w):
    C=act(w);levels=[{q:f(q) for q in P}];r=[2]
    while r[-1]<1848:
        t=levels[-1];ids={}
        levels.append({q:ids.setdefault((t[q],t[R[q]],t[C(q)]),len(ids)) for q in P})
        assert len(ids)>r[-1]
        r.append(len(ids))
    return r
def tour(w):
    C=act(w);x=P[0];h=[]
    for i in P:h.append(x);x=C(R[x])
    assert x==P[0] and len(set(h))==1848
    return [f(q) for q in h]
def census():
    return list(csv.DictReader((home/'rotations.csv').read_text().splitlines()))
def page():
    script=(home/'app.js').read_text().replace('RAWBASE',base64.b64encode(data).decode())
    return (home/'view.in').read_text().replace('APPSRC',script).replace('RAWSHA',hashlib.sha256(data).hexdigest())
ink='#112d3c';teal='#006f64';light='#82e1c8';pale='#e6f2ef';gold='#a7440f';gray='#48626a'
def text(x,y,s,size=18,col=ink,bold=0,anchor='start'):
    return f'<text x="{x}" y="{y}" font-size="{size}" font-weight="{700 if bold else 400}" fill="{col}" text-anchor="{anchor}">{html.escape(str(s))}</text>\n'
def rect(x,y,w,h,c,r=0):return f'<rect x="{x}" y="{y}" width="{w}" height="{h}" fill="{c}" rx="{r}"/>\n'
def path(s,c,w=1):return f'<path d="{s}" fill="none" stroke="{c}" stroke-width="{w}"/>\n'
def top(a,title,sub):
    return (f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1240 900" role="img" aria-label="{title}" font-family="DejaVu Sans, sans-serif">\n'
            +rect(0,0,1240,900,'white')+rect(0,0,1240,156,ink)+text(48,43,'OBELISK    /    BLUEPRINT 32     •     PLATE '+a,17,light,1)
            +text(48,95,title,38,'white',1)+text(48,132,sub,19,'white'))
def footer(s):
    return rect(0,845,1240,55,ink)+text(48,880,s,17,'white')+'</svg>\n'
def ring():
    q=census();hist=Counter(int(row['depth']) for row in q)
    h=tour('01234567')
    out=top('A','One success bit separates every live packet','Apply R, then rotate the request by one digit. The 230 push–pop edges join 231 local rings into one tour.')
    out+=text(48,208,'01    /    TOUR OF 1,848 PACKETS',18,teal,1)
    out+=text(578,208,'02    /    CLASSES THROUGH EACH DEPTH',18,teal,1)
    x0,y0=264,414
    for r in [133,176]:
        out+=f'<circle cx="{x0}" cy="{y0}" r="{r}" fill="none" stroke="#eff2ef" stroke-width="18"/>'
    star=-1
    for i in range(924):
        a=2*math.pi*i/924-math.pi/2
        def polar(r):return f'{x0+r*math.cos(a):.2f} {y0+r*math.sin(a):.2f}'
        if h[i]!=h[i+924]:
            if star<0:star=i
            out+=path('M'+polar(146)+'L'+polar(163),gold,.8)
        for j,r in [(i,176),(i+924,133)]:
            if h[j]:out+=path('M'+polar(r-10)+'L'+polar(r+10),teal,1)
    mismatch=sum(x!=y for x,y in zip(h,h[924:]))
    out+=text(x0,411,mismatch,48,gold,1,'middle')+text(x0,445,'opposite pairs differ',15,ink,1,'middle')
    out+=text(47,632,'Outer ring shows the first 924 success bits.',16)+text(47,658,'Inner ring shows the second half at the same scale.',16)
    out+=text(47,691,'Teal ticks mark successes. Orange joins mismatches.',16,teal,1)
    axis='#c2d4d1'
    for v in [0,462,924,1386,1848]:
        y=495-240*v/1848
        out+=path(f'M640 {y}H1180',axis)+text(630,y+5,f'{v:,}',15,gray,anchor='end')
    for t in [0,10,20,30,40,51]:out+=text(640+t/51*540,518,t,15,gray,anchor='middle')
    for seq,c in [('01234567',ink),('01432675',gold),('01235674',teal)]:
        p=partitions(seq)
        d='M'+' L'.join(f'{640+i/51*540:.2f} {495-v*240/1848:.2f}' for i,v in enumerate(p))
        out+=path(d,c,3)
        out+=f'<circle cx="{640+(len(p)-1)/51*540:.2f}" cy="255" r="5" fill="{c}"/>'
    for j,(digits,d,col) in enumerate([('01235674',33,teal),('01234567',34,ink),('01432675',51,gold)]):
        out+=text(594+207*j,548,f'{digits}   /   {d}',17,col,1)
    out+=text(578,604,'03    /    ALL 5,040 REQUEST RINGS',18,teal,1)
    for i in range(33,52):
        x=594+32*(i-33);b=hist[i];a=b*0.226
        out+=rect(x,786-a,25,a,gold if i==51 else ink if i==34 else teal)+text(x+12,779-a,b,13,ink,1,'middle')+text(x+12,808,i,14,gray,anchor='middle')
    out+=rect(48,724,490,90,pale,12)+text(64,759,'Worst pair, best ring     /     33 commands',19,ink,1)+text(64,790,'Exactly 32 rings attain this separation depth.',17)
    return out+footer('A ring supplies one global rotation. Each separating word may depend on the pair being compared.   •   58ec3fec')
def span():
    out=top('B','The request is an inverse receipt','A 13-bit packet contains a ten-bit key and a three-bit command. Every rejected or idle request remains fixed.')
    out+=text(48,209,'01    /    ONE RETURN AND A FAILED CONTROL',18,teal,1)
    for j,k in enumerate([40,93,40]):
        x=48+408*j
        out+=rect(x,232,305,112,pale,9)+text(x+16,263,['Input','R · push A','R · pop'][j],17,teal,1)
        out+=text(x+16,296,'('+str(k//8)+', '+str(k%8)+')',26,ink,1)
        out+=text(x+16,325,f'{k//8:010b}  /  {k%8:03b}',18,ink)
        if j<2:out+=path(f'M{x+320} 284 h70 m-10 -8 l10 8 -10 8',teal,3)
    assert R[40]==93 and R[93]==40
    bad=R[88]
    out+=text(48,385,f'Keep the original command after the push. The packet (11, 0) then maps to ({bad>>3}, {bad&7}) and loses the return.',19,gold,1)
    out+=text(48,454,'02    /    A FOUR-KEY CERTIFICATE',18,teal,1)
    out+=text(760,454,'03    /    LINEAR READOUT',18,teal,1)
    keys=[67,76,115,124];a=[48,49,50,51,58,59,60,61]
    for h,z in enumerate(a):out+=text(184+60*h,500,z,17,ink,1,'middle')
    out+=text(48,500,'Pop delta',17,ink,1)
    for j,k in enumerate(keys+[None]):
        y=515+48*j
        out+=text(48,y+26,'Key '+str(k) if k else 'XOR',17,gold if k==None else ink,1)
        for h,z in enumerate(a):
            v=sum((Y[8*i+5]^(i<<48))>>z&1 for i in ([k] if k else keys))%2
            out+=rect(157+h*60,y,53,39,gold if not k else teal if v else pale,4)+text(184+h*60,y+26,v,18,'white' if v else ink,1,'middle')
    for j,(label,r) in enumerate([('Pins and unit',11),('With idle reply',57),('With every command',58)]):
        y=520+j*83
        out+=text(760,y,label,17)+text(1170,y,r,19,ink,1,'end')+rect(760,y+14,410,20,pale)+rect(760,y+14,410*r/58,20,teal)
    out+=text(48,793,'All idle bits and all pins have XOR zero on these keys.',18,ink,1)
    out+=text(760,793,'58 − 11 = 47 extra features',20,teal,1)
    return out+footer('The rank bound charges command-dependent linear reconstruction. A nonlinear encoder has its own cost.   •   58ec3fec')
def artifacts():
    return {'index.html':page(),'tour.svg':ring(),'witness.svg':span()}
if __name__=='__main__':
    for n,s in artifacts().items():(home/n).write_text(s)

