"""Build all SVG plates and the self-contained explorer from the frozen benchmark."""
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


def phase():
    a, b = '#96efd1', '#ffc197'
    out = ''
    for x, title, tag in [(120, 'Prediction', '3 labels'), (360, 'Reversal', '4 labels')]:
        out += label(x, 34, title, 20, 'white', bold=True)
        out += label(x, 56, tag, 15, '#c0ded7')
        for i, color in enumerate([a, b]):
            y = 97 + 65*i
            yy = y if x == 360 else 129.5
            x1, x2 = x-23, x+22
            out += line(x1, y, x2, yy, color, 2.2, '5 3' if i else '')
            out += box(x-91, y-20, 68, 40, color)
            out += label(x-57, y+6, f'0 {i}', 18, INK, bold=True)
            if x == 360 or not i:
                out += box(x2, yy-20, 68, 40, '#e4f0ed' if x == 120 else color)
                out += label(x+56, yy+6, f'1 {i}' if x == 360 else '1 ·', 18, INK, bold=True)
        out += label(x-57, 207, 'p = 0', 14, '#c0ded7')
        out += label(x+56, 207, 'p = 1', 14, '#c0ded7')
    out += line(240, 22, 240, 208, '#486364')
    return svg(480, 229, 'Set phase p to 1, keep h. Merging the two terminal states loses the inverse.', out, INK)


def margins():
    out = label(24, 34, 'Two preparations behind the same readings', 21, INK, 'start', True)
    out += label(24, 60, 'Each row shows mass in sixteenths. The passive rotor acts before service at ρ = 3/4.', 16, GRAY, 'start')
    for j, (x, title) in enumerate([(25,'Raw (U,V) × K'),(238,'Separate readings'), (476,'Next (V′, K′)')]):
        out += label(x, 101, title, 17, INK, 'start', True)
        for i in range(2):
            y, c, bg = 141 + i * 163, (TEAL, RED)[i], (MINT, PEACH)[i]
            if j == 0:
                out += label(x, y+52, ('+1','−1')[i], 18, c, 'start', True)
                out += label(x, y+26, 'c', 16, GRAY, 'start')
                values = [4 if (n.bit_count()+i)%2==0 else 0 for n in range(8)]
            elif j == 1:
                values = [4]*8
            else:
                values = [7,1,1,7] if not i else [1,7,7,1]
            for k, val in enumerate(values):
                left = x + (80 if j == 0 else 62)
                xx, yy = left + 49*(k%2), y+29*(k//2)
                out += box(xx,yy,46,26, bg if j!=1 and val>1 else LIGHT, 3)
                out += label(xx+23,yy+19,val,16,c if j!=1 and val>1 else GRAY,bold=True)
                if k<2:
                    out += label(xx+23,y-7,('K′' if j==2 else 'K')+f'={k}',13,GRAY)
                if not k%2:
                    name = (f'{k//2:02b}' if j==0 else ['U=0','U=1','V=0','V=1'][k//2] if j==1 else f'V′={k//2}')
                    out += label(left-8,yy+18,name,14,GRAY,'end')
            if j == 2:
                out += label(x+88,y+94,'P(V′K′ = 1) = '+('7/16','1/16')[i],16,c,bold=True)
            else:
                out += label(x+201,y+61,'→',24,c)
    return svg(686,438,'At ρ = 3/4, both initial margins coincide. Next product probabilities are 7/16 and 1/16.',out)


def graph():
    # Circles are variables; each dark rectangle enforces one local relation.
    points = {
        'A': (46, 138, 'UV', '10'), 'k': (199, 138, 'K', '1'), 'pulse': (353, 54, 'Pulse', '1'),
        'read': (122, 54, 'VK', '0'), 'rot': (46, 333, 'U′V′', '01'),
        'star': (353, 138, 'K*', '0'), 'm': (478, 54, 'Match', '1'), 'b': (478, 250, 'B', '1'),
        'd': (353, 250, 'D', '1'), 'next': (198, 333, 'K′', '1')}
    factors = [
        (122, 138, 'Read', ['A','k','read']), (276, 138, 'Pulse', ['A','k','pulse','star']),
        (46, 250, 'Rotor', ['A','rot']), (478, 138, 'Test', ['star','m','b','d']),
        (198, 250, 'Flip', ['star','d','next'])]
    out = ''
    for x,y,name,edges in factors:
        for key in edges:
            if key=='A' and name=='Pulse':
                out += f'<path d="M46 138L84 180H276V138" stroke="{GRAY}" fill="none" stroke-width="1.8"/>'
            else:
                out += line(x,y,*points[key][:2],GRAY,1.8)
    for x,y,name,edges in factors:
        out += box(x-31,y-16,62,32,INK,5) + label(x,y+5,name,15,'white',bold=True)
    for key,(x,y,name,value) in points.items():
        c, bg = (RED,PEACH) if key in ['m','b','d'] else (TEAL,MINT)
        out += f'<circle cx="{x}" cy="{y}" r="30" fill="{bg}"/>'
        out += label(x,y-5,name,14,c,bold=True)+label(x,y+16,value,19,INK,bold=True,key=key)
    out += label(290,322,'■   local constraint',15,INK,'start',True)
    out += label(290,349,'●   variable with value',15,TEAL,'start',True)
    return svg(527,381,'One dispatch. Read VK, pulse K by U if requested, rotate UV, test the visitor, then flip by D.',out)


def square():
    out = ''
    for i in range(5):
        out += line(80+48*i,55,80+48*i,247,GRAY if i in (0,4) else LINE)
        out += line(80,55+48*i,272,55+48*i,GRAY if i in (0,4) else LINE)
    out += label(176,24,'P(Y = 1) = 1',14,GRAY)
    out += label(176,285,'P(Y = 1) = 0',14,GRAY)
    for i in range(4):
        x, y = 80+192*(i//2), 247-192*(i%2)
        out += box(x-72+98*(i//2),y-16,46,32,INK,5) + label(x-49+98*(i//2),y+6,f'{i:02b}',16,'white',bold=True)
    for x,value in [(32,0),(320,1)]:
        out += label(x,156,f'P(X=1)',13,GRAY) + label(x,174,f'= {value}',14,GRAY)
    out += ('<g id="dot" transform="translate(128 103)">'
            '<circle r="11" fill="white" stroke="#a43817" stroke-width="2"/>'
            '<circle r="6" fill="#a43817"/></g>')
    return svg(352,302,'The two yes probabilities span a square. Its four corners require four positive states.',out)


def chart(rows, key, title, unit):
    out = label(21,32,title,20,INK,'start',True)
    out += label(21,57,unit+'  ·  vertical axis log₂',15,GRAY,'start')
    keys = [key.replace('*', name) for name in ('explicit','factored')]
    vals = [log2(r[k]) for r in rows for k in keys]
    step = max(1,ceil((max(vals)-min(vals))/5))
    lo = floor(min(vals)/step)*step
    hi = max(lo+step,ceil(max(vals)/step)*step)
    x = lambda n: 73 + 64*(n-1)
    y = lambda v: round(294 - 180*(v-lo)/(hi-lo),2)
    out += '<rect class="cursor" x="0" y="105" width="24" height="221" rx="4" fill="#e5f1ec" visibility="hidden"/>'
    for power in range(lo,hi+1,step):
        out += line(73,y(power),457,y(power))
        out += label(61,y(power)+5,'2^'+str(power),14,GRAY,'end')
    for row in rows:
        n = row['blocks']
        out += label(x(n),318,n,15,GRAY)
    out += label(265,345,'Independent registers',15,GRAY)
    for i,k in enumerate(keys):
        c, dash, start = [(RED,'',21),(TEAL,'6 4',170)][i]
        name = ('Explicit','Factored')[i]
        points = [(x(r['blocks']),y(log2(r[k])),r) for r in rows]
        out += line(start,82,start+29,82,c,2.5,dash)
        out += label(start+38,87,name,15,c,'start',True)
        for (a,b,_),(d,e,_) in zip(points,points[1:]):
            out += line(a,b,d,e,c,2.5,dash)
        for a,b,row in [(start+15,82,None),*points]:
            out += '<g>'
            if row:
                out += f'<title>{name} · {row["blocks"]} registers · {row[k]:,} {unit}</title>'
            out += (box(a-4,b-4,8,8,c,0) if i else
                    f'<circle cx="{a}" cy="{b}" r="6" fill="white" stroke="{c}" stroke-width="2.5"/>')
            out += '</g>'
    return svg(490,364,title+'. '+unit+' by number of registers, log base two vertical scale.',out)


def cycle():
    s = label(24,31,'A hidden circulation',19,INK,'start',True)
    s += label(24,55,'Change from the uniform table at c = 1',14,GRAY,'start')
    s += label(97,85,'Memory UV',14,INK,'middle',True)+label(364,85,'Stop K',14,INK,'middle',True)
    for i in range(4):
        y=117+i*53
        for k in range(2):
            up=(i.bit_count()+k)%2==0
            s+=line(131,y,330,142+108*k,TEAL if up else RED,2.8,'' if up else '7 4')
    for i in range(4):
        y=117+i*53
        s+=box(63,y-18,68,36)+label(97,y+6,f'{i:02b}',17,INK,'middle',True)
    for k in range(2):
        y=142+108*k
        s+=box(330,y-19,68,38)+label(364,y+6,k,17,INK,'middle',True)
    s+=line(84,324,124,324,TEAL,3)+label(134,329,'+1/8',15,TEAL,'start',True)
    s+=line(262,324,302,324,RED,3,'7 4')+label(312,329,'−1/8',15,RED,'start',True)
    s+=box(32,353,394,53,MINT)+label(229,375,'One joint cell repairs this family',15,TEAL,'middle',True)
    s+=label(229,395,'P(110) = (1 + c) / 8',14,TEAL)
    return svg(460,425,'Two-by-four support graph and a joint repair',s)

def lift_plot(rows):
    s=label(18,28,'Where the erased bits go',19,INK,'start',True)
    s+=label(18,52,'Binary resets · bits per history',14,GRAY,'start')
    for i in range(5):
        y=283-i*48
        s+=line(50,y,412,y)+label(41,y+4,64*i,12,GRAY,'end')
        s+=label(50+90*i,304,64*i,12,GRAY)
    for i,key in enumerate(['copy_bits','receipt_bits']):
        prev=(50,283)
        for row in rows:
            if row['letters']!='2' or row['radix']!=str(1+i):continue
            xy=(50+360*int(row['depth'])/256,283-192*int(row[key])/256)
            s+=line(*prev,*xy,[TEAL,RED][i],[5,2.5][i],['','5 4'][i])
            prev=xy
    s+=label(230,328,'Moves T',13,GRAY)
    s+=line(46,362,85,362,TEAL,5)+label(102,367,'Live copy index for R = 1',14,TEAL,'start',True)
    s+=line(46,387,85,387,RED,2.5,'5 4')+label(102,392,'Receipt log for R = 2',14,RED,'start',True)
    s+=label(230,423,'Both curves equal T. The other cost is zero.',14,INK)
    return svg(460,444,'Same bit growth in two different stores',s)

def main():
    with (HERE.parent/'evidence'/'lift.csv').open() as f:
        lifts=list(csv.DictReader(f))

    with (HERE.parent/'evidence'/'pulse.csv').open() as f:
        compiled = list(csv.DictReader(f))
    assert len(compiled) == 35
    with (HERE.parent/'evidence'/'scaling.csv').open(encoding='utf-8') as f:
        rows = [{k:int(v) for k,v in r.items()} for r in csv.DictReader(f)]
    assert [r['blocks'] for r in rows] == list(range(1,8))
    assert all(r['states'] == 8**r['blocks'] for r in rows)
    plots = {
        'bytes': ('*_bytes', 'Snapshot size', 'JSON bytes'),
        'bits': ('*_bits', 'Count and mass', 'Coefficient bits'),
        'build': ('build_*_ns', 'Build', 'Median nanoseconds'),
        'query': ('query_*_ns', 'Query', 'Median nanoseconds'),
        'update': ('update_*_ns', 'Update', 'Median nanoseconds')}
    plates = {'lift':lift_plot(lifts), 'cycle':cycle(), 'phase':phase(), 'margins':margins(), 'graph':graph(), 'square':square()}
    plates.update({name: chart(rows,*args) for name,args in plots.items()})
    for name,content in plates.items():
        (HERE/(name+'.svg')).write_text(content+'\n',encoding='utf-8')
    page = (HERE/'page.html.in').read_text(encoding='utf-8')
    for k,v in {**plates, 'liftData':json.dumps(lifts,separators=(',',':')), 'compiled':json.dumps(compiled,separators=(',',':')), 'rows':json.dumps(rows,separators=(',',':'))}.items():
        page = page.replace('@@'+k+'@@',v)
    assert '@@' not in page
    (HERE/'index.html').write_text(page, encoding='utf-8')


if __name__ == '__main__':
    main()
