"""Render plates and offline explorer using the Python standard library."""
from pathlib import Path
from html import escape
import csv,json

HERE=Path(__file__).resolve().parent
DATA=HERE.parent/'evidence'/'scaling.csv'
INK,GREEN,PALE,RED,SAND,GRAY,GRID,BLUE,BG='#183537','#096956','#eaf6ed','#ae451b','#fce9d7','#516b68','#cbdad2','#45589c','#fffefa'

def begin(title,w,h):
    return [f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {w} {h}" role="img" aria-label="{escape(title)}">',
            f'<title>{escape(title)}</title>',box(0,0,w,h,BG,15)]

def box(x,y,w,h,fill=PALE,r=8):
    return f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="{r}" fill="{fill}"/>'

def text(x,y,s,size=15,color=INK,a='middle',bold=False,mono=False):
    font='DejaVu Sans Mono,monospace' if mono else 'Arial,sans-serif'
    return (f'<text x="{x}" y="{y}" text-anchor="{a}" font-family="{font}" '
            f'font-size="{size}" fill="{color}" font-weight="{700 if bold else 400}">{escape(str(s))}</text>')

def line(x,y,x2,y2,color=GRID,weight=1.5):
    return (f'<line x1="{x}" y1="{y}" x2="{x2}" y2="{y2}" stroke="{color}" '
            f'stroke-width="{weight}" stroke-linecap="round"/>')

def arrow(x,y,u,v,color=GRID):
    return line(x,y,u,v,color,2)+f'<path d="M{u-7},{v-5} L{u},{v} l-7,5" stroke="{color}" fill="none" stroke-width="2"/>'

def circle(x,y,r,c):
    return f'<circle cx="{x}" cy="{y}" r="{r}" fill="{c}"/>'

def collision():
    f=begin('Rank two. Two different triples agree on all starts. The added index bit restores their order.',536,296)
    f += [text(24,30,'RANK 2     /     Start at 3',14,GRAY,'start',True,True),
          text(473,30,'Index',14,GRAY,'middle',True)]
    for y,states,letters,clr,light,i in [(85,[3,2,3,1],[1,1,2],GREEN,PALE,0),(180,[3,1,2,1],[2,3,3],RED,SAND,1)]:
        for j,b in enumerate(states):
            x=52+104*j
            if j:
                f.extend([arrow(x-77,y,x-28,y,clr),text(x-52,y-12,letters[j-1],17,clr,'middle',True,True)])
            f.extend([circle(x,y,23,light),text(x,y+7,b,21,clr,'middle',True,True)])
        f += [line(402,y,431,y),box(443,y-23,60,46,clr),text(473,y+7,i,22,'white','middle',True,True)]
    f += [line(24,223,512,223),text(25,249,'Starts 1 and 2 fail on both paths.',16,INK,'start',True),
          text(25,274,'Both send 3 to 1. The incoming calls are the edge labels.',15,GRAY,'start')]
    return ''.join(f)+'</svg>'

def pipeline():
    f=begin('Current data crosses each operation. The inverse locates a block and subtracts its offset.',880,198)
    f += [text(23,32,'FORWARD',14,GREEN,'start',True,True),text(23,161,'INVERSE',14,RED,'start',True,True)]
    items = [(26,173,'Current code','t, D, s, j'), (244,171,'Effective call','filter D · XOR s'),
             (459,173,'Rank block','offset + j'), (678,175,'Next code','t′, D′, s′, j′')]
    for i,(x,w,title,action) in enumerate(items):
        f += [box(x,49,w,70,PALE if i in (0,3) else '#f2f1e8'),text(x+w/2,77,title,17,INK,'middle',True),
              text(x+w/2,102,action,14,GREEN,'middle',True,True)]
        if i:f += [arrow(x-38,84,x-8,84,GREEN)]
    f += [line(763,126,763,155,RED,2),line(763,155,146,155,RED,2),box(309,137,301,37,BG),
          text(459,159,'Locate block · recover call and prior code',15,RED,'middle',True),
          '<path d="M153,150 L146,155 l7,5" stroke="'+RED+'" fill="none" stroke-width="2"/>',
          text(330,28,'Supplied actor a',14,GRAY,'middle',True),line(330,34,330,45,GREEN,2)]
    return ''.join(f)+'</svg>'

def ports():
    f=begin('Two identical local possibilities can give one bit or two at a joint port.',606,248)
    cases=[('Shared',[0,3],1),('Opposite',[1,2],1),('Independent',[0,1,2,3],2)]
    for k,(name,cells,b) in enumerate(cases):
        x=102+201*k
        f+=[text(x,31,name,17,INK,'middle',True),text(x,58,'Right index',13,GRAY)]
        for j in range(4):
            r,c=divmod(j,2)
            cx=x-24+48*c;cy=104+48*r
            if r==0:f += [text(cx,77,c,13,GRAY,'middle',True,True)]
            if c==0:f += [text(x-59,cy+6,r,14,GRAY,'middle',True,True)]
            f += [box(cx-22,cy-22,44,44,GREEN if j in cells else '#eef2ec',5),
                  text(cx,cy+5,f'{r}{c}' if j in cells else '·',16,'white' if j in cells else GRAY,'middle',True,True)]
        f += [text(x,207,f'{len(cells)} pairs  /  {b} bit'+('s' if b!=1 else ''),16,GREEN,'middle',True)]
    f += [text(303,232,'Rows give the left index. Dark cells are admitted joint inputs.',14,GRAY)]
    return ''.join(f)+'</svg>'

def triangle():
    f=begin('Three ports. Requiring three opposite pairs has no binary solution. One complement change repairs it.',614,265)
    for h,(cx,good) in enumerate([(151,False),(461,True)]):
        sides=[(cx,66,'A'),(cx-77,166,'B'),(cx+77,166,'C')]
        f+= [text(cx,27,'One relation changed' if good else 'Three opposites',17,INK,'middle',True)]
        for i,j,dx in [(0,1,-15),(0,2,15),(1,2,0)]:
            x,y,_=sides[i];u,v,_=sides[j];eq=good and i==1
            col=GREEN if eq else RED;mx=(x+u)/2+dx;my=(y+v)/2
            f += [line(x,y,u,v,col,3),box(mx-13,my-13,26,26,PALE if eq else SAND,4),text(mx,my+6,'=' if eq else '≠',18,col,'middle',True)]
        for x,y,z in sides:
            f += [circle(x,y,20,INK),text(x,y+6,z,17,'white','middle',True)]
        f += [text(cx,223,'011 and 100' if good else 'No shared assignment',16,GREEN if good else RED,'middle',True),
              text(cx,246,'Two rows agree on every edge' if good else 'Every pair is feasible by itself',14,GRAY)]
    f += [line(307,20,307,245)]
    return ''.join(f)+'</svg>'

def plot(rows,title,series,sub):
    f=begin(title,600,384)
    f+=[text(28,33,title,20,INK,'start',True),text(28,57,sub,14,GRAY,'start')]
    high=max(row[key] for r,key,c,name in series for row in rows if row['rank']==r)
    step=10 if high>=40 else 5
    high=(high+step-1)//step*step
    w=494;x0=62;y0=311
    x=lambda t:round(x0+w*t/10,2)
    y=lambda b:round(y0-201*b/high,2)
    for b in range(0,high+1,step):
        f += [line(x0,y(b),x(10),y(b)),text(x0-12,y(b)+4,b,13,GRAY,'end',False,True)]
    for t in range(11):
        f += [text(x(t),y0+23,t,13,GRAY,'middle',False,True)]
    for idx,(r,key,c,name) in enumerate(series):
        v=sorted((row['t'],row[key]) for row in rows if row['rank']==r)
        points=' '.join(f'{x(t)},{y(b)}' for t,b in v)
        f += [f'<polyline points="{points}" fill="none" stroke="{c}" stroke-width="3" stroke-linejoin="round"/>']
        for t,b in v:
            f += [circle(x(t),y(b),3.6,c)]
        f += [text(x(10)+12,y(v[-1][1])+5,v[-1][1],14,c,'start',True,True)]
        u=29+idx*(180 if len(series)>2 else 240)
        f+=[line(u,80,u+20,80,c,3),text(u+28,85,name,14,c,'start',True)]
    f += [text(310,364,'Effective calls',15,GRAY,'middle',True)]
    return ''.join(f)+'</svg>'

def load():
    with DATA.open() as f:
        rows=[{k:int(v) for k,v in row.items()} for row in csv.DictReader(f)]
    assert len(rows)==33
    assert {(r['rank'],r['t']) for r in rows}=={(n,t) for n in (2,4,6) for t in range(11)}
    for r in rows:
        for n,b in [('max_fibre','bits'),('words','flat_bits'),('effects','effect_bits')]:
            assert (r[n]-1).bit_length()==r[b]
        assert r['split_bits']==r['effect_bits']+r['bits']
        assert r['exec_bits']==max(u['bits'] for u in rows if u['rank']==r['rank'] and u['t']<=r['t'])
    assert next(r['bits'] for r in rows if r['rank']==6 and r['t']==10)==44
    assert next(r['max_fibre'] for r in rows if r['rank']==4 and r['t']==8)==1075200
    return rows

def main():
    rows=load()
    plates={
        'collision':collision(),'pipeline':pipeline(),'ports':ports(),'triangle':triangle(),
        'residual':plot(rows,'Extra record bits',[(2,'bits',BLUE,'Rank 2'),(4,'bits',GREEN,'Rank 4'),(6,'bits',RED,'Rank 6')],
                        'Maximum over effects at one length · duration and effect supplied'),
        'packing':plot(rows,'Rank six · all live fields',[(6,'flat_bits',GREEN,'Packed words'),(6,'split_bits',RED,'Effect + index')],
                       'Bits at known duration · unused combinations cost space')}
    page=(HERE/'page.html.in').read_text()
    for name,plate in plates.items():
        (HERE/(name+'.svg')).write_text(plate+'\n')
        page=page.replace('@@'+name+'@@',plate)
    for r in rows:
        for k in ('effects','max_fibre','words'):
            r[k]=str(r[k])
    page=page.replace('@@rows@@',json.dumps(rows,separators=(',',':')))
    data={name:[json.loads(x) for x in (DATA.parent/(name+'.jsonl')).read_text().splitlines()] for name in ['wire','six','product']}
    v=json.loads((DATA.parent/'Pair.json').read_text())['payload']['result']['values']
    def code(pin,i):
        return ''.join(str(v[p+'Cut'][i]) for p in pin)
    def actors(part,i):
        return [v[part+'back'+a][i]+2*v[part+'back'+b][i] for a,b in ['AB','CD','EF']]
    data['pair']=[(code('stxy',i),actors('P',i),actors('Q',i),v['identical'][i]) for i in range(64) if v['agree'][i]]
    assert len(data['pair'])==14 and sum(z[-1] for z in data['pair'])==8
    for rec in data['wire']+data['six']:
        for v in rec['rows']:
            v[3]=str(v[3])
    page=page.replace('@@bank@@',json.dumps(data,separators=(',',':')))
    assert '@@' not in page
    (HERE/'index.html').write_text(page)

if __name__=='__main__':
    main()
