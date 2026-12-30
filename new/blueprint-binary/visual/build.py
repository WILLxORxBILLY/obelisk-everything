"""Rebuild the offline report 04 and its static plates from frozen evidence."""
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



def shift():
    s=label(25,33,'One reversible step',21,'white','start',True)
    s+=label(25,57,'Four labels · eight codes · three live bits',15,'#c9e3dd','start')
    for j,(x,t,c) in enumerate([(70,'1','#92e9c8'),(184,'1','#e0efeb'),(261,'0','#e0efeb'),(338,'1','#ffc197')]):
        s+=box(x-27,106,54,44,c)+label(x,136,t,24,INK,bold=True)
        s+=line(x,151,[108,185,262,430][j],187,c,2.6)
    s+=label(70,93,'Letter',15,'#92e9c8',bold=True)
    s+=label(261,93,'Old rank 5',15,'white',bold=True)
    for j,(x,t,c) in enumerate([(108,'1','#92e9c8'),(185,'1','#e0efeb'),(262,'0','#e0efeb'),(430,'1','#ffc197')]):
        s+=box(x-27,188,54,44,c)+label(x,218,t,24,INK,bold=True)
    s+=label(185,257,'New rank 6',16,'white',bold=True)
    s+=label(430,257,'Receipt',16,'#ffc197',bold=True)
    s+=line(30,277,466,277,'#567a76')
    s+=label(247,307,'Undo takes 110 and 1 back to 101.',17,'white',bold=True)
    return svg(494,330,'Letter one enters the live rank. The old low bit leaves as a receipt.',s,INK)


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


def separators():
    s=label(20,32,'A shared actor',20,INK,'start',True)
    s+=label(20,57,'Both sites turn under the same U at 11.',15,GRAY,'start')
    for i in range(2):
        x=99+284*i
        s+=line(241,98,x,166,TEAL,2.2)+line(x,107,x,166,TEAL,2.2)
        s+=line(x,190,x,229,TEAL,2.2)
        for y,t in [(97,'0E'[i]),(245,'LR'[i])]:
            s+=box(x-30,y-18,60,36,LIGHT if y==97 else MINT)+label(x,y+6,t,17,INK,bold=True)
        s+=box(x-22,152,44,44,INK)+label(x,181,'⊕',24,'white')
    s+=box(211,79,60,36,PEACH)+label(241,103,'U',17,RED,bold=True)
    s+=label(241,172,'Given U, the two',15,GRAY)
    s+=label(241,193,'sites separate.',15,GRAY)
    s+=label(240,295,'Forgetting U mixes the two products.',16,TEAL,bold=True)
    return svg(482,318,'Two independent bits turn by XOR with a shared hidden bit.',s)


def cycle():
    b=label(21,30,'An invisible square',20,INK,'start',True)
    b+=label(21,53,'Equal count margins · opposite conditional answers',15,GRAY,'start')
    for x,y,z,w,sign in [(73,113,246,113,1),(246,113,246,214,-1),
                         (246,214,73,214,1),(73,214,73,113,-1)]:
        c=TEAL if sign==1 else RED
        b+=line(x,y,z,w,c,3,'' if sign==1 else '5 3')
        b+=box((x+z)/2-20,(y+w)/2-15,40,30,MINT if sign==1 else PEACH)
        b+=label((x+z)/2,(y+w)/2+6,'+1' if sign==1 else '−1',16,c,bold=True)
    for x,y,name in [(73,113,'L0'),(246,113,'R0'),(246,214,'L1'),(73,214,'R1')]:
        b+=box(x-20,y-16,40,32,INK)+label(x,y+5,name,15,'white',bold=True)
    b+=label(373,98,'Keep L = 1',16,INK,bold=True)
    for y,l,c,color in [(120,'E = 0  →  R = 1',MINT,TEAL),(174,'E = 1  →  R = 0',PEACH,RED)]:
        b+=box(297,y,152,40,c)+label(373,y+25,l,16,color,bold=True)
    b+=label(239,270,'One joint count fixes the split.',16,TEAL,bold=True)
    return svg(478,294,'Subtract the E = 1 count table from E = 0. Every marginal difference vanishes.',b)


def rounds(n):
    u=[1]*n
    t=0
    while True:
        v=[(sum(u)+1)//2]+[(x+1)//2 for x in u[:-2]]+[(u[-2]+u[-1]+1)//2]
        if v==u:
            assert sum(u)==2**(n-1)
            return t
        assert 0<sum(v)-sum(u)<=n//2
        u=v
        t+=1


def ring_values(n):
    c=[2**(n-2),2**(n-3)]
    for _ in range(2,n-1):
        c.append((c[-1]+c[-2])//2)
    c.append(c[-1]+c[-2])
    return c

def leak():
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
        body+=label(x,254,'z → x   on letter '+('0' if leak else '1'),16,'#ffc197' if leak else '#96efd1',bold=True)
    body+=line(268,24,268,257,'#49696a')
    return svg(536,282,'Only the letter on the z to x edge changes. The memory requirements diverge.',body,INK)



def plot(rows,title,axis,series,cursor=True):
    body=label(21,31,title,20,INK,'start',True)+label(21,56,axis+' · log₂ scale',14,GRAY,'start')
    values=[r[k] for k,_ in series for r in rows]
    assert min(values)>0
    small=floor(log2(min(values)))
    large=ceil(log2(max(values)))
    tick=max(1,ceil((large-small)/5))
    high=small+5*tick
    def point(k,value):
        return 62 + 360*(k-rows[0]['n'])/(rows[-1]['n']-rows[0]['n']), 286-198*(log2(value)-small)/(high-small)
    for i in range(small,high+1,tick):
        x,y=point(rows[0]['n'],2**i)
        body+=line(x,y,422,y)+label(51,y+5,'2^'+str(i),13,GRAY,'end')
    for row in rows:
        if row['n']%2==0:
            body+=label(point(row['n'],1)[0],309,row['n'],13,GRAY)
    body+=label(242,331,'Labels n',14,GRAY)
    if cursor: body+='<line class="cursor" x1="422" x2="422" y1="79" y2="292" stroke="#a7c3b3" stroke-width="2" stroke-dasharray="4 3"/>'
    for j,(key,name) in enumerate(series):
        color=[TEAL,RED,'#414c9b'][j]
        pts=[point(row['n'],row[key]) for row in rows]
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



def penalty():
    s=label(20,32,'One changed offset',20,INK,'start',True)
    s+=label(20,56,'Y = 8 · choose offset 2 and raise it to 3',15,GRAY,'start')
    for j,caption in enumerate(['Offset','Input','Rounded','Adjusted']):
        s+=label(60+114*j,98,caption,15,GRAY,bold=True)
    for i in range(5):
        z=i+8
        c=PEACH if i==2 else LIGHT
        s+=box(21,114+i*39,424,34,c)
        for j,v in enumerate([i,z,5*((z+4)//5),5*((z+4+(i==2))//5)]):
            s+=label(60+114*j,137+i*39,v,16,RED if i==2 else INK,bold=i==2)
    s+=label(60,342,'Sum',15,GRAY,bold=True)
    s+=label(288,342,'60',17,INK,bold=True)+label(402,342,'65',17,RED,bold=True)
    return svg(466,365,'Incrementing offset two increases the rounded sum by five only at the indicated residue.',s)


def build():
    with (HERE.parent/'evidence'/'scaling.csv').open() as f:
        rows=[{k:int(v) for k,v in row.items()} for row in csv.DictReader(f)]
    assert [r['n'] for r in rows]==list(range(2,21))
    for row in rows:
        n=row['n']
        assert (row['states'],row['live_bits'],row['capacity_bits'])==(2**(n-1),n-1,n*(n-1)//2+1)
        row['rounds']=rounds(n)
        row['labels']=n
        row['scans']=row['rounds']+1
    gap=[]
    for n in range(4,31,2):
        c=ring_values(n)
        gap.append(dict(n=n,real=sum(c)/min(c),integer=sum(c)))
    plates={
      'shift':shift(),'leak':leak(),'packing':packing(),'penalty':penalty(),
      'separator':separators(),'cycle':cycle(),
      'gap':plot(gap,'Real and integer minima','Modified ring · total copies',[('real','Real minimum'),('integer','Integer minimum')],False),
      'rounds':plot(rows,'Monotone sweep cost','Count',[('scans','Scans incl. final'),('labels','Labels')]),
      'codes':plot(rows,'Codes and live bits','Count',[('states','Live codes'),('live_bits','Live bits')]),
      'build':plot(rows,'Exact construction','Median nanoseconds',[('build_ns','Build with intervals')]),
      'operations':plot(rows,'One use of the code','Median nanoseconds',[('dispatch_ns','Dispatch'),('undo_ns','Undo')])}
    page=(HERE/'page.html.in').read_text()
    for k,v in plates.items():
        (HERE/(k+'.svg')).write_text(v+'\n')
        page=page.replace('@@'+k+'@@',v)
    page=page.replace('@@rows@@',json.dumps(rows,separators=(',',':')))
    assert '@@' not in page
    (HERE/'index.html').write_text(page)


if __name__=='__main__':
    build()

