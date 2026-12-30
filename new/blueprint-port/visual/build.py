"""Rebuild the offline report 06 and its static plates from frozen evidence."""
import csv
from html import escape
import json
from math import ceil, floor, log2
from pathlib import Path

HERE = Path(__file__).resolve().parent
INK, TEAL, RED, GRAY = '#132f34', '#00685d', '#a43817', '#4b6264'
LIGHT, MINT, PEACH, LINE = '#edf3ef', '#cdf3de', '#ffe3cf', '#cfddd7'


def svg(width, height, title, body, color='white'):
    title = escape(title)
    return (f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {width} {height}" '
            f'role="img" aria-label="{title}" font-family="Arial,sans-serif"><title>{title}</title>'
            f'<rect width="{width}" height="{height}" fill="{color}" rx="13"/>{body}</svg>')


def label(x, y, s, size=15, c=INK, anchor='middle', bold=False, key=None):
    binding = f' data-key="{key}"' if key else ''
    return (f'<text x="{x}" y="{y}" font-size="{size}" text-anchor="{anchor}" '
            f'fill="{c}" font-weight="{700 if bold else 400}"{binding}>{escape(str(s))}</text>')


def box(x, y, w, h, color=LIGHT, r=7):
    return f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="{r}" fill="{color}"/>'


def line(x, y, u, v, c=LINE, w=1.5, dash=''):
    d = f' stroke-dasharray="{dash}"' if dash else ''
    return f'<line x1="{x}" y1="{y}" x2="{u}" y2="{v}" stroke="{c}" stroke-width="{w}"{d}/>'



GREEN,ORANGE,PALE = '#96efd1','#ffc197','#c9e3dd'

def tile(x,y,w,h,text,bc=MINT,fg=INK,fs=16):
    return box(x,y,w,h,bc)+label(x+w/2,y+h/2+fs*.34,text,fs,fg,bold=True)


def port():
    b=label(24,33,'Two calls on the same pair',21,'white','start',True)
    b+=label(24,59,'Alternative calls. The only reading is L ⊕ R.',16,PALE,'start')
    for i,h in enumerate(['Pairs','Parity','Flip both','Reset L']):
        b+=label([51,157,286,410][i],96,h,15,PALE,bold=True)
    for j,a in enumerate(('00','11','01','10')):
        y=125+j*43
        p=j//2
        color=GREEN if not p else ORANGE
        b+=line(80,y,137,146+86*p,color,2)
        b+=tile(24,y-15,54,30,a,'#e3eee9')
        b+=tile(389,y-15,42,30,a[1],GREEN if a[1]=='0' else ORANGE)
        if j%2:
            continue
        b+=line(177,y+21,265,y+21,color,2)
        b+=tile(136,y-5,42,52,p,color)
        b+=tile(265,y-5,42,52,p,color)
        for t in (0,1):
            b+=line(308,y+21,388,y+t*43,'#a9c6be',1.5,'4 4')
    b+=line(23,291,459,291,'#557477')
    b+=label(241,320,'Flip keeps each class. Reset splits each class.',16,'white',bold=True)
    return svg(482,342,'Four pairs reduce to two parity classes for a joint flip. Resetting L reveals R.',b,INK)


def pipeline():
    b=''
    for j,(title,sub) in enumerate([('Declare','Calls + replies'),('Merge','Future classes'),('Pack','Live index'),('Enact','Code + digit'),('Reverse','Restore code')]):
        x=8+j*165
        if j<4:
            b+=line(x+140,38,x+160,38,TEAL,2)
            b+=f'<path d="M{x+155},33 l6,5 -6,5" fill="none" stroke="{TEAL}" stroke-width="2"/>'
        b+=box(x,7,140,62,MINT if j<4 else INK)
        b+=label(x+70,33,title,17,TEAL if j<4 else 'white',bold=True)
        b+=label(x+70,55,sub,15,INK if j<4 else PALE)
    return svg(816,77,'Declare the legal interface. Merge equivalent futures. Pack and update a live code. Use the digit to undo.',b,'#f6f7f2')


def undo():
    b=label(20,33,'Which left bit was erased?',20,INK,'start',True)
    b+=label(20,58,'Reset L with R = 1. Save D = old L.',15,GRAY,'start')
    for x,t in [(57,'Before'),(230,'After'),(409,'Inverse')]:
        b+=label(x,99,t,15,TEAL,bold=True)
    for i,c in enumerate([TEAL,RED]):
        y=139+i*71
        b+=line(88,y,199,174,c,2)
        b+=line(261,174,377,y,c,2)
        b+=tile(26,y-19,62,38,f'{i}1',[MINT,PEACH][i])
        b+=tile(378,y-19,62,38,f'{i}1',[MINT,PEACH][i])
        b+=label(320,131+85*i,f'D = {i}',15,c,bold=True)
    b+=tile(198,155,64,38,'01',INK,'white')
    b+=box(16,250,435,43,LIGHT)
    b+=label(234,277,'The inverse knows which call was made.',15,INK,bold=True)
    return svg(468,312,'Before reset both 01 and 11 reach 01. Saving the old left bit separates the inverse choices.',b)


def cycle():
    b=label(20,32,'One invisible square',20,INK,'start',True)
    b+=label(20,57,'Equal pairs minus opposite pairs',15,GRAY,'start')
    for i,x in enumerate([46,196]):
        b+=line(x,109,x,226,RED,3,'5 4')
        b+=tile(x-17,153,34,28,'−1',PEACH,RED)
    for i,y in enumerate([109,226]):
        b+=line(46,y,196,y,TEAL,3)
        b+=tile(104,y-14,34,28,'+1',MINT,TEAL)
        for j,x in enumerate([46,196]):
            b+=tile(x-23,y-18,46,36,['L0','R0','R1','L1'][2*i+j],INK,'white')
    b+=label(259,99,'After keeping L = 1',16,INK,'start',True)
    b+=tile(259,116,183,38,'Equal   →   R = 1',MINT,TEAL)
    b+=tile(259,163,183,38,'Opposite   →   R = 0',PEACH,RED)
    b+=label(259,232,'One joint cell repairs it.',15,GRAY,'start')
    b+=line(22,261,448,261)
    b+=label(235,287,'At each vertex, +1 and −1 cancel.',16,INK,bold=True)
    return svg(470,308,'The difference of the two supports vanishes on each margin. One joint count and the margins determine the table.',b)


def factor():
    b=label(21,34,'Which occurrences are paired?',20,INK,'start',True)
    b+=label(21,59,'The rule L = R constrains the joint support.',15,GRAY,'start')
    for i,t in enumerate(['Shared','Independent']):
        x=117+i*234
        b+=label(x,103,t,16,TEAL,bold=True)
        for j,n in enumerate(['L','R']):
            dest=x+(-48 if not j else 48)
            src=dest if i else x
            b+=line(src,162,dest,199,TEAL,2.5)
            b+=tile(dest-27,199,54,37,n,LIGHT,INK)
            if i or not j:
                b+=tile(src-27,125,54,37,'UV'[j],MINT,TEAL)
        b+=label(x,273,['2 choices','4 choices'][i],16,INK,bold=True)
    b+=line(234,82,234,279)
    return svg(468,302,'The shared model reads one bit at both ports. The independent model admits the Cartesian product.',b)


def obstruction():
    b=label(22,35,'Three incompatible views',20,INK,'start',True)
    b+=label(22,60,'d = 2 and k = 2. Every pair must disagree.',15,GRAY,'start')
    xy=[(118,114),(55,227),(181,227)]
    for i,(x,y) in enumerate(xy):
        u,v=xy[(i+1)%3]
        b+=line(x,y,u,v,RED,3)
        b+=tile((x+u)/2-13,(y+v)/2-12,26,24,'≠',PEACH,RED)
    for i,(x,y) in enumerate(xy):
        b+=tile(x-21,y-18,42,36,'ABC'[i],INK,'white')
    b+=label(254,110,'Every pair admits',15,INK,'start',True)
    b+=tile(255,125,66,37,'01')
    b+=tile(333,125,66,37,'10')
    for j,t in enumerate(['If A = 0 then B = C = 1.', 'If A = 1 then B = C = 0.', 'Either way B = C.']):
        b+=label(254,197+j*23,t,15,RED if j==2 else INK,'start',j==2)
    b+=line(21,271,448,271)
    b+=label(235,298,'Both one-bit margins are fair on every edge.',15,GRAY,bold=True)
    return svg(470,320,'The three binary coordinates cannot all disagree in pairs. Pair counts agree on every intersection.',b)


def trade():
    b=label(22,35,'Same projections, opposite parity',20,'white','start',True)
    b+=label(22,60,'Hide the third coordinate of each word.',15,PALE,'start')
    for x,t in [(72,'Even'),(235,'Visible'),(398,'Odd')]:
        b+=label(x,99,t,15,PALE,bold=True)
    for i in range(4):
        y=136+i*45
        p=i.bit_count()%2
        b+=line(104,y,360,y,'#89a29e',2)
        for x,q,col in ((72,p,GREEN),(398,1-p,ORANGE)):
            b+=tile(x-36,y-17,72,34,f'{i:02b} {q}',col)
        b+=tile(199,y-17,72,34,f'{i:02b}','#dceae7')
    b+=label(235,320,'Four occurrences on each side suffice.',16,'white',bold=True)
    return svg(470,344,'The four even and four odd words on three bits both project to all four two-bit words once.',b,INK)


def pack():
    b=label(20,33,'Erase one of eight readable codes',20,INK,'start',True)
    b+=label(20,59,'Three free bits · four copies of one terminal',15,GRAY,'start')
    for j in range(8):
        x=40+55*j
        b+=tile(x-22,95,44,33,f'{j:03b}',LIGHT,INK)
        y=67.5+110*(j//2)
        b+=line(x,128,y,199,TEAL if j%2==0 else RED,2)
        b+=tile(x-15,137,30,26,str(j%2),PEACH if j%2 else MINT,INK,14)
        if j%2==0:
            b+=tile(y-43,200,86,36,'Copy '+str(j//2),INK,'white')
    b+=label(233,264,'Receipt D is the low bit. Copy is the high pair.',15,INK,bold=True)
    b+=line(18,283,444,283)
    b+=label(233,312,'8 source codes + 4 terminal copies = 12 codes',15,TEAL,bold=True)
    return svg(466,331,'Pair adjacent ordinal codes and keep one receipt bit for a known erasure input.',b)


def plot(rows,title,unit,series,log=False):
    b=label(22,32,title,20,INK,'start',True)
    b+=label(22,56,unit,15,GRAY,'start')
    f=log2 if log else lambda x:x
    vals=[f(r[k]) for k,_ in series for r in rows]
    step=max(1,ceil(max(vals)/5))
    if step>10:
        scale=10**floor(log2(step)/log2(10))
        step=ceil(step/scale)*scale
    hi=step*max(1,ceil(max(vals)/step))
    def coord(r,v):
        return 62+368*log2(r['b'])/10,280-198*v/hi
    for tick in range(0,hi+1,step):
        y=coord(rows[0],tick)[1]
        b+=line(62,y,430,y)
        b+=label(54,y+5,str(tick),13,GRAY,'end')
    for j,r in enumerate(rows):
        b+=label(coord(r,0)[0],302,r['b'],12,GRAY)
    b+=label(242,329,'Bits per port · doubling each step',14,GRAY)
    b+='<line x1="430" y1="74" x2="430" y2="285" stroke="#88a698" class="cursor" stroke-width="2" stroke-dasharray="4 3"/>'
    for j,(key,name) in enumerate(series):
        color=[TEAL,RED,'#3c508e'][j]
        pts=[coord(r,f(r[key])) for r in rows]
        poly=' '.join('%g,%g'%xy for xy in pts)
        b+=f'<polyline points="{poly}" stroke="{color}" fill="none" stroke-width="2.3"/>'
        for x,y in pts:
            if not j:
                b+=f'<circle cx="{x:g}" cy="{y:g}" r="4.3" fill="white" stroke="{color}" stroke-width="2"/>'
            else:
                b+=box(x-3,y-3,6,6,color,0)
        left=31+j*157
        b+=line(left,366,left+23,366,color,3)+label(left+30,371,name,14,color,'start',True)
    return svg(476,392,title,b)


def main():
    with (HERE.parent/'evidence'/'scaling.csv').open() as fh:
        rows=[{k:int(v) for k,v in row.items()} for row in csv.DictReader(fh)]
    assert [r['b'] for r in rows]==[1<<i for i in range(11)]
    for r in rows:
        for k,j in [('shared',1),('independent',2)]:
            assert r[k]==3<<(j*r['b']-1)
            assert r[k+'_bits']==(r[k]-1).bit_length()
    groups=[('shared','Shared'),('independent','Independent')]
    plates={
        'port':port(),'pipeline':pipeline(),'inverse':undo(),'cycle':cycle(),'factor':factor(),
        'obstruction':obstruction(),'trade':trade(),'pack':pack(),
        'states':plot(rows,'Live codes','log₂ of total count',groups,True),
        'bits':plot(rows,'Packed live index','Whole bits · linear scale',[(k+'_bits',v) for k,v in groups]),
        'build':plot(rows,'Compile the interface','Nanoseconds · linear scale',[('build_ns','Build')]),
        'steps':plot(rows,'One call and its inverse','Nanoseconds · linear scale',[('dispatch_ns','Dispatch'),('undo_ns','Undo')])}
    page=(HERE/'page.html.in').read_text()
    for key,plate in plates.items():
        (HERE/(key+'.svg')).write_text(plate+'\n')
        page=page.replace('@@'+key+'@@',plate)
    for r in rows:
        for k,_ in groups:
            r[k]=str(r[k])
    page=page.replace('@@rows@@',json.dumps(rows,separators=(',',':')))
    docs=[json.loads(line) for line in (HERE.parent/'evidence/allocations.jsonl').read_text().splitlines()]
    cs={'3':[],'7':[]}
    for doc in docs:
        if len(doc.get('lo',[])) in (22,30):
            c={key:doc[key] for key in ('lower','upper','bits','lower_bits','gap')}
            c['rounds']=sum(z['proof'].get('low',{}).get('rounds',0) for z in doc['components'])
            cs['3' if len(doc['lo'])==22 else '7'].append(c)
    assert [[c['gap'] for c in v] for v in cs.values()]==[[2,1,0]]*2
    page=page.replace('@@certs@@',json.dumps(cs))
    assert '@@' not in page
    (HERE/'index.html').write_text(page)


if __name__=='__main__':
    main()
