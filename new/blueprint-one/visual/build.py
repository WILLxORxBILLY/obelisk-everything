"""Rebuild the offline report 05 and its static plates from frozen evidence."""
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



def packing():
    s=label(20,33,'The complete four-label code',20,INK,'start',True)
    s+=label(20,58,'Each block stores one visible label.',15,GRAY,'start')
    for i,(start,width,c) in enumerate([(0,4,MINT),(4,2,'#dfeaf5'),(6,1,PEACH),(7,1,LIGHT)]):
        x=25+start*56
        s+=box(x,81,width*56-4,35,c)
        s+=label(x+width*28-2,104,str(i),17,INK,bold=True)
    for i in range(8):
        x=51+i*56
        s+=label(x,143,f'{i:03b}',16,INK,bold=True)
        s+=label(x,170,'#'+str(i),14,GRAY)
        s+=line(x,184,x,202,TEAL,2)
        s+=label(x,223,str(i%2),16,TEAL,bold=True)
    s+=label(246,250,'Saved low bit for each old rank',15,TEAL,bold=True)
    s+=box(22,267,450,52,LIGHT)
    s+=label(247,289,'The number of leading ones is the label.',15,INK)
    s+=label(247,309,'The offset within that block is the copy index.',15,INK)
    return svg(494,340,'Eight three-bit ranks encode capacities four, two, one and one in label order.',s)



def budget():
    green, red = '#96efd1','#ffc197'
    b=label(24,33,'One bit doubles the budget',21,'white','start',True)
    b+=label(24,58,'Suppose the minimum is 16 live codes.',15,'#c9e3dd','start')
    for j,(n,bits,c) in enumerate([(16,4,green),(32,5,green),(33,6,red)]):
        y=86+66*j
        b+=label(25,y+12,f'{n} codes',15,'white','start',True)
        b+=label(459,y+12,f'{bits} bits',16,c,'end',True)
        for i in range(33):
            color=c if i<n else '#365255'
            if i==32 and i<n: color=red
            elif j==2 and i<32: color='#bbe4d6'
            b+=box(25+i*13.2,y+23,10.5,16,color,1.8)
    b+=line(25,280,458,280,'#577979')
    b+=label(242,307,'One spare bit fits 32. Code 33 needs another.',16,'white',bold=True)
    return svg(484,331,'Sixteen codes fit four bits. Thirty-two fit five. Thirty-three require six.',b,INK)


def proof():
    b=label(22,32,'A local check becomes a global cost',20,INK,'start',True)
    b+=label(22,57,'Logical obligations in the reduction',15,GRAY,'start')
    for j,(title,sub) in enumerate([('Counts','Represent local patterns by residues.'),
                                  ('Routing','Enforce each parent sum with two tests.'),
                                  ('Hub','Return the costs to one shared label.'),
                                  ('Budget','Pack all copies into one live index.')]):
        y=79+57*j
        if j<3:
            b+=line(75,y+26,75,y+79,TEAL,2.3)
        b+=box(22,y,107,42,MINT if j<3 else INK)
        b+=label(75,y+27,title,16,TEAL if j<3 else 'white',bold=True)
        b+=label(143,y+26,sub,15,INK,'start')
    return svg(472,316,'Counts feed signed tests, which feed a common hub and determine live width.',b)


def pair():
    b=label(22,34,'Price of a nonzero residue',20,INK,'start',True)
    b+=label(22,57,'Extra units charged by the last two dividers',15,GRAY,'start')
    for i in range(5):
        y=269-44*i
        b+=label(36,y+5,4*i,14,GRAY,'end')+line(46,y,460,y)
    for i in range(16):
        x=50+26*i
        if i:
            b+=box(x,93,18,11*i,RED,1)+box(x,93+11*i,18,11*(16-i),TEAL,1)
        b+=label(x+9,291,i,14,GRAY)
    b+='<rect class="cursor" x="72" y="87" width="26" height="188" rx="4" fill="none" stroke="#132f34" stroke-width="2.2"/>'
    b+=label(254,317,'Signed sum modulo 16',14,GRAY)
    b+=box(83,337,14,14,TEAL,2)+label(107,350,'Forward',15,INK,'start',True)
    b+=box(274,337,14,14,RED,2)+label(298,350,'Reverse',15,INK,'start',True)
    b+=box(22,377,433,44,LIGHT)
    b+=label(238,404,'At residue 1 the penalties are 15 + 1 = 16.',16,INK,bold=True)
    return svg(480,443,'At residues one through fifteen the two penalties sum to sixteen. At zero both vanish.',b)


def cycle():
    b=label(20,32,'A cycle that separate probes miss',20,INK,'start',True)
    b+=label(20,58,'Count difference for E = 0 minus E = 1',15,GRAY,'start')
    for x,y,z,w,sign in [(63,111,233,111,1),(233,111,233,212,-1),
                         (233,212,63,212,1),(63,212,63,111,-1)]:
        c=TEAL if sign==1 else RED
        b+=line(x,y,z,w,c,3,'' if sign==1 else '5 3')
        b+=box((x+z)/2-20,(y+w)/2-15,40,30,MINT if sign==1 else PEACH)
        b+=label((x+z)/2,(y+w)/2+6,'+2' if sign==1 else '−2',16,c,bold=True)
    for x,y,name in [(63,111,'P0'),(233,111,'S0'),(233,212,'P1'),(63,212,'S1')]:
        b+=box(x-20,y-16,40,32,INK)+label(x,y+5,name,15,'white',bold=True)
    b+=label(371,102,'Keep P = 1',16,INK,bold=True)
    for y,l,c,color in [(121,'E = 0  →  S = 1',MINT,TEAL),(175,'E = 1  →  S = 0',PEACH,RED)]:
        b+=box(295,y,152,40,c)+label(371,y+25,l,16,color,bold=True)
    b+=label(239,271,'Every row and column difference is zero.',16,TEAL,bold=True)
    return svg(478,294,'At fixed P the answers differ between two tables with identical margins.',b)


def reuse():
    b=''
    for j,(title,sub) in enumerate([('Hidden','U, V, E'),('Read','U, V'),('Keep','Filter rows'),('Undo','Display 00'),('Reuse','Ask S')]):
        x=10+163*j
        if j<4:
            b+=line(x+138,38,x+159,38,TEAL,2)
            b+=f'<path d="M{x+154},33 l6,5 -6,5" stroke="{TEAL}" fill="none" stroke-width="2"/>'
        b+=box(x,8,138,61,MINT if j<4 else INK,7)
        b+=label(x+69,33,title,17,TEAL if j<4 else 'white',bold=True)
        b+=label(x+69,55,sub,15,INK if j<4 else 'white')
    return svg(810,78,'Hidden bits give observable outcomes. Keep equations persist through undo and reuse.',b,'#f6f7f2')


def plot(rows,title,unit,series,logs=False):
    b=label(22,32,title,20,INK,'start',True)
    b+=label(22,56,unit+(' · log₂ scale' if logs else ' · linear scale'),15,GRAY,'start')
    f=log2 if logs else lambda x:x
    values=[f(r[k]) for k,_ in series for r in rows]
    lo,hi=floor(min(values)),ceil(max(values))
    step=max(1,ceil((hi-lo)/5))
    if step>10:
        scale=10**floor(log2(step)/log2(10))
        step=ceil(step/scale)*scale
    lo=step*(lo//step)
    hi=lo+step*max(1,ceil((hi-lo)/step))
    def coord(r,v):
        return 62+360*r['delays']/32,287-204*(v-lo)/(hi-lo)
    for tick in range(lo,hi+1,step):
        y=coord(rows[0],tick)[1]
        b+=line(62,y,422,y)
        b+=label(51,y+5,('2^' if logs else '')+str(tick),13,GRAY,'end')
    for r in rows:
        d=r['delays']
        b+=label(coord(r,0)[0],311,d,13,GRAY)
    b+=label(242,332,'Delays per layer',14,GRAY)
    b+='<line x1="422" y1="76" x2="422" y2="293" stroke="#9db4a8" class="cursor" stroke-width="2" stroke-dasharray="4 3"/>'
    for j,(key,name) in enumerate(series):
        color=[TEAL,RED,'#3c508e'][j]
        pts=[coord(r,f(r[key])) for r in rows]
        poly=' '.join('%g,%g'%xy for xy in pts)
        b+=f'<polyline points="{poly}" stroke="{color}" fill="none" stroke-width="2.3"/>'
        for x,y in pts:
            if j==0:
                b+=f'<circle cx="{x:g}" cy="{y:g}" r="4.8" fill="white" stroke="{color}" stroke-width="2"/>'
            elif j==1:
                b+=box(x-3,y-3,6,6,color,0)
            else:
                b+=f'<polygon points="{x-3},{y+3} {x+3},{y+3} {x},{y-3}" fill="{color}"/>'
        left=33+j*148
        b+=line(left,367,left+23,367,color,3)+label(left+30,372,name,14,color,'start',True)
    return svg(476,395,title,b)


def witness():
    b=label(22,34,'A tight pair with one external arrival',20,'white','start',True)
    b+=label(22,59,'Input 0',16,'#96efd1','start',True)
    b+=label(257,59,'Input 1',16,'#ffc197','start',True)
    for side in (0,1):
        color=['#96efd1','#ffc197'][side]
        for i in range(3):
            left=48+235*side
            right=180+235*side
            y=100+56*i
            if i!=2 or side:
                to=128+(56 if side and i!=2 else 0)
                b+=line(left,y,right,to,color,2.5)
            b+=box(left-21,y-17,42,34,'#d5e5de')+label(left,y+6,'XYZ'[i],17,INK,bold=True)
        for i in range(2):
            to=128+56*i
            b+=box(right-21,to-17,42,34,color if side or not i else '#d5e5de')
            b+=label(right,to+6,'XY'[i],17,INK,bold=True)
    b+=line(230,78,230,236,'#7b9693')
    b+=label(230,268,'Z has no move on input 0.',15,'white',bold=True)
    b+=line(22,289,445,289,'#7b9693')
    for j,(v,t) in enumerate([('(1, 1, 1)','3 codes · 2 bits'),('(1, 1, 2)','4 codes · 2 bits'),('(2, 2, 1)','5 codes · 3 bits')]):
        b+=label(85+148*j,324,v,17,'white',bold=True)
        b+=label(85+148*j,353,t,16,'#96efd1')
    return svg(468,382,'Both X and Y go to X on zero and Y on one. Z enters X only on one.',b,INK)


def main():
    with (HERE.parent/'evidence'/'scaling.csv').open() as fh:
        rows=[{k:int(v) for k,v in row.items()} for row in csv.DictReader(fh)]
    assert [r['delays'] for r in rows]==[0,2,4,6,8,12,16,24,32]
    for r in rows:
        assert r['n']==28+2*r['delays']
        assert r['lower']<=r['optimal']<=r['guard']<=r['old']
        for k in ('lower','optimal','guard','old'):
            assert (r[k]-1).bit_length()==r[k+'_bits']
        r['compile_us']=r['build_ns']/1000
    names=[('guard','Guard'),('old','Report 04'),('optimal','Exact')]
    plates={
        'witness':witness(),'budget':budget(),'proof':proof(),'pair':pair(),'reuse':reuse(),'cycle':cycle(),'packing':packing(),
        'codes':plot(rows,'Total live codes','Copies',names,True),
        'width':plot(rows,'Packed index','Whole bits',[(k+'_bits',v) for k,v in names]),
        'compile':plot(rows,'Guarded construction','Median microseconds',[('compile_us','Build')]),
        'operate':plot(rows,'One use of the code','Median nanoseconds',[('dispatch_ns','Dispatch'),('undo_ns','Undo')])}
    page=(HERE/'page.html.in').read_text()
    for key,plate in plates.items():
        (HERE/(key+'.svg')).write_text(plate+'\n')
        page=page.replace('@@'+key+'@@',plate)
    page=page.replace('@@rows@@',json.dumps(rows,separators=(',',':')))
    assert '@@' not in page
    (HERE/'index.html').write_text(page)


if __name__=='__main__':
    main()
