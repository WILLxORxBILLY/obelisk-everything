"""Rebuild the offline report 03 and its static plates from frozen evidence."""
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


def hero():
    body = ''
    for x,title,sub,leak in [(129,'Separate input','One copy per label',False),
                             (407,'Shared input','No finite capacity',True)]:
        body+=label(x,35,title,20,'white',bold=True)
        body+=label(x,60,sub,15,'#ffc197' if leak else '#96efd1')
        for j,k in [(1,1),(1,0),(0,1),(0,0),(2,0)]:
            color = ('#ffb086' if leak else '#96efd1') if j==2 else '#92b1af'
            body+=line(x-55,105+j*52,x+55,134+52*k,color,2.7 if j==2 else 1.8,'6 4' if j==2 else '')
        for i,c in enumerate('xyz'):
            l = '#ffc197' if i==2 and leak else '#96efd1' if i==2 else '#e0f0ea'
            body+=box(x-93,88+52*i,40,35,l)+label(x-73,111+52*i,c,19,INK,bold=True)
        for i,c in enumerate('xy'):
            body+=box(x+54,117+52*i,40,35,'#e0f0ea')+label(x+74,140+52*i,c,19,INK,bold=True)
        body+=label(x,254,'z → x   on letter '+('0' if leak else '2'),16,'#ffc197' if leak else '#96efd1',bold=True)
    body+=line(268,24,268,257,'#49696a')
    return svg(536,282,'Only the letter on the z to x edge changes. The memory requirements diverge.',body,INK)


def packing():
    body=label(24,33,'Pack once, undo exactly',21,INK,'start',True)
    body+=label(24,58,'Letter 0 at horizon 2, with R = 2',15,GRAY,'start')
    colors=[MINT,MINT,'#d8e8f6','#d8e8f6',PEACH,'#f2f3f0']
    for i in range(6):
        x=68+73*i
        body+=box(x-32,89,65,37,colors[i])
        body+=label(x,113,['x · 0','x · 1','y · 0','y · 1','z · 0','—'][i],16,INK,bold=True)
        body+=label(x,147,('k = ' if i==0 else '')+str(i),15,GRAY)
        body+=line(x,161,x,181,RED if i==5 else TEAL,2,'4 3' if i==5 else '')
        body+=label(x,200,'d = '+str(i%2),15,RED if i==5 else TEAL,bold=True)
        if i%2==0:
            body+=box(x-30,216,133,39,LIGHT)
            body+=label(x+37,241,'x · '+str(i//2),17,INK,bold=True)
    body+=box(32,277,434,56,PEACH)
    body+=label(249,300,'Target x · 2 with receipt 1 would give k = 5.',15,RED,bold=True)
    body+=label(249,320,'Five legal inputs fill only positions 0 through 4.',14,RED)
    return svg(498,355,'Five legal positions pack into three pairs, leaving one invalid receipt.',body)


def circulation():
    body=label(20,31,'One turn creates dependence',20,INK,'start',True)
    body+=label(20,56,'V′ = V ⊕ U, with independent U and V',15,GRAY,'start')
    for h,title in enumerate(['Before','After']):
        x=123+228*h
        body+=label(x,93,title,17,INK,bold=True)
        for j in range(2):
            body+=label(x-13+63*j,121,('V′' if h else 'V')+' = '+str(j),14,GRAY)
        for i in range(2):
            y=156+58*i
            body+=label(x-73,y+4,'U = '+str(i),14,GRAY)
            for j in range(2):
                v=j^(h*i)
                body+=box(x-41+63*j,y-26,56,52,MINT if not v else LIGHT)
                body+=label(x-13+63*j,y+7,[3,1][v],19,INK,bold=True)
    body+=label(240,190,'→',22,TEAL,bold=True)
    body+=label(246,276,'After the turn, separate U and V′ totals are 4 and 4.',15,GRAY)
    body+=label(246,301,'Joint mass at 00 is 3. Independent margins predict 2.',15,TEAL,bold=True)
    return svg(492,325,'Before and after a reversible controlled XOR. The turn creates correlation.',body)


def growth_table():
    series=[[3,t+3,3*(2**t)] for t in range(33)]
    body=label(22,31,'Total live codes through 32 steps',20,INK,'start',True)
    body+=label(22,56,'All starting labels admitted · log₂ scale',15,GRAY,'start')
    def point(t,n):
        return 54+12*t,295-6.1*log2(n)
    for i in range(0,37,6):
        xx,y = point(0,2**i)
        body+=line(xx,y,438,y)+label(44,y+5,'2^'+str(i),13,GRAY,'end')
    for t in range(0,33,8):
        body+=label(point(t,1)[0],316,t,14,GRAY)
    colors=[TEAL,RED,'#414c9b']
    for j,c in enumerate(colors):
        pts=' '.join('%g,%g'%point(t,v[j]) for t,v in enumerate(series))
        body+=f'<polyline points="{pts}" stroke="{c}" fill="none" stroke-width="2.8"/>'
        name=['Separate letter, R = 2','Shared letter, R = 2','Shared letter, R = 1'][j]
        body+=line(60,360+24*j,96,360+24*j,c,3)
        body+=label(108,365+24*j,name,15,c,'start',True)
        body+=label(429,365+24*j,['3','3 + t','3 × 2ᵗ'][j],16,c,'end',True)
    body+=label(244,338,'Horizon t',14,GRAY)
    return svg(481,437,'Bounded, linear and exponential growth of the number of live codes.',body)


def plot(rows,title,axis,series):
    body=label(21,31,title,20,INK,'start',True)+label(21,56,axis+' · log₂ scale',14,GRAY,'start')
    values=[r[k] for k,_ in series for r in rows]
    assert min(values)>0
    small=floor(log2(min(values)))
    large=ceil(log2(max(values)))
    tick=max(1,ceil((large-small)/5))
    high=small+5*tick
    def point(k,value):
        return 62 + 360*(k-rows[0]['k'])/(rows[-1]['k']-rows[0]['k']), 286-198*(log2(value)-small)/(high-small)
    for i in range(small,high+1,tick):
        x,y=point(rows[0]['k'],2**i)
        body+=line(x,y,422,y)+label(51,y+5,'2^'+str(i),13,GRAY,'end')
    for row in rows:
        if row['k']%2==0:
            body+=label(point(row['k'],1)[0],309,row['k'],13,GRAY)
    body+=label(242,331,'Family parameter k',14,GRAY)
    body+='<line class="cursor" x1="422" x2="422" y1="79" y2="292" stroke="#a7c3b3" stroke-width="2" stroke-dasharray="4 3"/>'
    for j,(key,name) in enumerate(series):
        color=[TEAL,RED,'#414c9b'][j]
        pts=[point(row['k'],row[key]) for row in rows]
        poly=' '.join('%g,%g'%xy for xy in pts)
        body+=f'<polyline points="{poly}" stroke="{color}" fill="none" stroke-width="2.4"/>'
        for x,y in pts:
            if j:
                body+=box(x-3,y-3,6,6,color,0)
            else:
                body+=f'<circle cx="{x:g}" cy="{y:g}" r="3.4" fill="white" stroke="{color}" stroke-width="2"/>'
        x=34+214*j
        body+=line(x,366,x+26,366,color,3)
        body+=label(x+34,371,name,14,color,'start',True)
    return svg(474,394,title,body)


def integer():
    s=label(22,31,'The whole-copy test',20,INK,'start',True)
    s+=label(22,56,'Five consecutive proposed capacities',14,GRAY,'start')
    for j in range(5):
        x=256+j
        a=(x*250+255)//256
        b=(a+4)//5
        w=5*b+3
        for i,v in enumerate([x,a,b,w]):
            at=132+j*69
            s+=box(at-31,78+48*i,62,39,(MINT if x>=w else PEACH) if i==3 else LIGHT)
            s+=label(at,103+48*i,v,15,(TEAL if x>=w else RED) if i==3 else INK,'middle',True)
        s+=label(at,291,'fits' if x>=w else 'fails',14,TEAL if x>=w else RED,'middle',True)
    for j,name in enumerate(['X','a','b','5b + 3']):
        s+=label(23,103+48*j,name,15,GRAY,'start',True)
    s+=box(20,310,432,58,PEACH)
    s+=label(236,334,'257 needs at least 258 copies.',16,RED,'middle',True)
    s+=label(236,353,'The other four proposed values fit.',14,RED)
    return svg(474,389,'A single failed residue in five capacities',s)

def build():
    with (HERE.parent/'evidence'/'scaling.csv').open() as f:
        rows=[{k:int(v) for k,v in row.items()} for row in csv.DictReader(f)]
    assert [r['k'] for r in rows]==[2,3,4,5,6,7,8,10,12,14,16,18,20]
    assert all(r['radix']==2 for r in rows)
    plates={'integer':integer(),'critical':hero(),'packing':packing(),'correlation':circulation(),'growth':growth_table()}
    for slug,title,axis,series in [
       ('rounds','Iterations and capacity','Count',[('naive_rounds','Naive rounds'),('least_max','Largest capacity')]),
       ('bits','Storage and graph size','Count',[('states','States'),('least_bits','Capacity bits')]),
       ('solve','Construction time','Nanoseconds',[('lp_ns','LP certificate'),('exact_ns','Integer solution')]),
       ('dispatch','Operation time','Nanoseconds',[('dispatch_ns','Dispatch'),('undo_ns','Undo')])]:
        plates[slug]=plot(rows,title,axis,series)
    page=(HERE/'page.html.in').read_text()
    for k,v in plates.items():
        (HERE/(k+'.svg')).write_text(v+'\n')
        page=page.replace('@@'+k+'@@',v)
    page=page.replace('@@rows@@',json.dumps(rows,separators=(',',':')))
    assert '@@' not in page
    (HERE/'index.html').write_text(page)


if __name__=='__main__':
    build()
