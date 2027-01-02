"""Turn the two committed proof records into a complete offline SVG atlas."""
from core import *
import math
def draw(t,d,charts):
    A=[abs(v)for v in d['actors']];ring=d['ring'];V=[(1<<i)|(1<<((i+1)%7))for i in P]
    for c,a in zip(d['cuts'],charts):
        def links(h):
            return next(z for z in range(128)if z.bit_count()==2 and all(hit(h,k)==(z&V[i]).bit_count()%2 for i,k in enumerate(ring)))
        p,r=map(links,(c['h'],c['g']))
        assert (p&r).bit_count()%2==c['owner']
        # Partition the chart into ordered fields and predict both return permutations.
        g=a['cases'];i=g[0]
        b=[i]+[j for j in g if B[i][j]]
        a['cases']=b+[j for j in g if j not in b]
        assert len(b)==5
        assert all(B[x][y]==int((i//5==j//5)and i!=j)for i,x in enumerate(a['cases'])for j,y in enumerate(a['cases']))
        c.update(px=list(bits(p)),py=list(bits(r)),weight=[B[a['z']][j]for j in a['cases']],cases=a['cases'],z=a['z'])
        n=d['cuts'].index(c);order=d['cuts'][n:]+d['cuts'][:n]
        perm=list(P)
        for u in order:
            if u['owner']:
                i=ring.index(u['k']);j=(i+1)%7
                perm=[j if x==i else i if x==j else x for x in perm]
        i=next(v for v in P if perm[v]!=v)
        c['five']=[i]
        for _ in range(4):c['five'].append(perm[c['five'][-1]])
        assert set(c['five'])==set(P)-set(c['py'])
    return d
def s(n):return str(round(n,2))
paper='#f9f8f3';ink='#10283c';muted='#4c6475';jade='#00685f';fire='#ad4125';teal='#d8ede6';rust='#f8e3d7';rule='#beccc9'
def text(x,y,txt,size=17,col=ink,w=400,align='start',mono=False):
    return f'<text x="{s(x)}" y="{s(y)}" font-size="{size}" fill="{col}" font-weight="{w}" text-anchor="{align}" font-family="{("DejaVu Sans Mono" if mono else "DejaVu Sans")},sans-serif">{txt}</text>'
def line(x,y,a,b,col=rule,w=1):
    return f'<path d="M{s(x)} {s(y)}L{s(a)} {s(b)}" stroke="{col}" stroke-width="{w}" fill="none"/>'
def disc(x,y,r,c,stroke='none',w=1):
    return f'<circle cx="{s(x)}" cy="{s(y)}" r="{r}" fill="{c}" stroke="{stroke}" stroke-width="{w}"/>'
def rect(x,y,w,h,c,r=0):return f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="{r}" fill="{c}"/>'
def ringfig(d,c):
    def xy(i,r=108):
        a=2*math.pi*i/7-math.pi/2
        return (176+r*math.cos(a),158+r*math.sin(a))
    z=[]
    for i in P:
        k=d['ring'][i];active=k==c['k']
        color=fire if c['owner']else jade
        z+=[line(*xy(i),*xy(i+1),color if active else rule,7 if active else 2)]
        x,y=xy(i+.5,124)
        z+=[text(x,y+5,'a'+str(k),16,color if active else muted,700 if active else 400,'middle',True)]
    for j,i in enumerate(c['five']):
        a,b=xy(i,76);v,w=xy(c['five'][j-1],76)
        z.append(line(v,w,a,b,'#be795f',1.7))
        dx,dy=a-v,b-w;norm=math.hypot(dx,dy)
        for h in [-1,1]:
            z.append(line(a,b,a-(9*dx+h*4*dy)/norm,b-(9*dy-h*4*dx)/norm,fire,1.8))
    z.append(line(*xy(c['px'][0],97),*xy(c['px'][1],97),jade,4))
    for i in P:
        x,y=xy(i)
        if i in c['py']:z.append(disc(x,y,21,paper,fire,3))
        z+=[disc(x,y,15,jade if i in c['px']else paper,ink),text(x,y+5,i,15,'white'if i in c['px']else ink,700,'middle')]
    return ''.join(z)
def matrix(d,n):
    z=[]
    for i in P:
        z.extend([text(53+i*39,20,str(i),13,muted,500,'middle',True),text(16,53+i*39,str(i),13,muted,500,'middle',True)])
    for k,c in enumerate(d['cuts']):
        x=35+c['r']*39;y=30+c['s']*39;e=c['owner']
        color=fire if e else jade
        r=rect(x,y,36,36,color if n==k else (rust if e else teal),4)
        r+=text(x+18,y+23,str(k).zfill(2),14,'white'if n==k else color,700 if n==k else 500,'middle',True)
        z.append(f'<g data-i="{k}"><title>Cut {k}, {"Y" if e else "X"} uses actor {c["k"]}</title>{r}</g>')
    return ''.join(z)
def fields(c):
    z=[];col=fire if c['owner']else jade
    for i,(a,b)in enumerate(zip(c['cases'],c['weight'])):
        x=41+i%5*59;y=72+i//5*86
        z+=[disc(x,y,24,col if b else 'white',col if b else rule,1.5),text(x,y+5,a,15,'white'if b else muted,600,'middle',True)]
    z+=[text(16,28,'FIELD  A',13,muted,600),text(16,115,'FIELD  B',13,muted,600),line(16,202,302,202),
        text(16,231,'Projected grade',16,muted),text(302,231,c['z'],18,ink,700,'end',True),
        text(16,259,'Cases hit',16,muted),text(302,259,str(sum(c['weight']))+' / 10',18,col,700,'end',True),
        text(16,287,'Minimum charts',16,muted),text(302,287,6 if c['owner']else 1,18,col,700,'end',True)]
    return ''.join(z)
def base(no,title,sub):
    return ['<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1280 790" width="1280" height="790">',rect(0,0,1280,790,paper),
      rect(0,0,1280,10,jade),text(46,52,'O B E L I S K     /     O R I G I N     •     8 9 – 9 1',15,jade,700),
      text(1234,52,'PLATE     '+no+'    /    02',15,muted,600,'end'),text(44,105,title,39,ink,700),
      text(46,144,sub,19,muted),line(46,170,1234,170)]
def plate(d):
    c=d['cuts'][0]
    z=base('01','Two local motions force one joint orbit','E entrance   ·   49 distinct pairs   ·   Each block of seven effective writes shifts both projections by one ring position.')
    for x,h,note in [(46,'01   Actor ring','X exchanges two links. Y cycles five.'),(470,'02   Joint cuts','Column r  /  row s  /  cell = visit index'),(900,'03   Return geometry','Two orthogonal five-case fields')]:
        z.extend([text(x,210,h,21,ink,700),text(x,237,note,15,muted)])
    for x,v in [(42,ringfig(d,c)),(480,matrix(d,0)),(895,fields(c))]:z.append(f'<g transform="translate({x},249)">{v}</g>')
    z.extend([line(46,582,1234,582),text(46,616,'X   /   35 writes, five complete laps',18,jade,700),text(535,616,'Y   /   14 writes, two sign reversals',18,fire,700)])
    for j,a in enumerate(d['cuts']):
        x=46+24*j+2*(j//7);e=a['owner']
        z+=[rect(x,637,22,34,fire if e else jade,2),text(x+11,659,a['k'],14,'white',600,'middle',True)]
    z.extend([text(46,703,'Each tile gives the actor used at that cut. The grant comes from the two current grades. The index is for audit only.',16,muted),
      text(46,753,'At cut 00 the return supports cross. Six cases respond and no single chart is invariant.',19,ink,600),'</svg>'])
    return ''.join(z)
def plate2(d):
    z=base('02','One contact decides compatibility','The same charged ring gives three different return groups. The five-cycle on the complement of Y fixes a unique chart.')
    for j,(n,label,group) in enumerate([(1,'Equal projections','C₂ × C₅'),(3,'Disjoint projections','S₅'),(0,'One common link','S₆')]):
        x=48+404*j;c=d['cuts'][n];col=fire if c['owner']else jade
        z.extend([text(x,210,label,21,ink,700),text(x,238,f'Cut 0{n}   /   d = {c["d"]}   /   {group}',16,muted),
                  f'<g transform="translate({x},243)">{ringfig(d,c)}</g>',line(x,554,x+350,554)])
        for i,b in enumerate(c['weight']):
            a=x+14+i*33+(i//5)*23
            z+=[disc(a,590,13,col if b else 'white',col,1.5),text(a,595,b,13,'white'if b else col,700,'middle')]
        z+=[text(x,639,'B = 0    •    6 charts' if c['owner'] else 'B = 1    •    1 chart',21,col,700)]
    z.extend([line(46,670,1234,670),text(46,707,'Green disks mark X and orange outlines mark Y. The inner arrows show the action of the fourteen Y turns.',17,muted),
      text(46,747,'Across all origins the seven X transpositions generate S₇. The least closed family contains 21 charts.',18,ink,700),'</svg>'])
    return ''.join(z)
D=json.load(open('pair.json'));geo=json.load(open('geometry.json'))
shapes={}
for t,d in D.items():
    draw(t,d,geo[t])
    shapes[t]=[[ringfig(d,c),fields(c)]for c in d['cuts']]
    for c in d['cuts']:
        c['support']=len(set(c['px'])&set(c['py']))
    d['grid']=matrix(d,-1)
for name,fig in [('orbit',plate(D['E'])),('charts',plate2(D['E']))]:save('../evidence/joint-'+name+'.svg',fig+'\n')
template=Path('lab.html.in').read_text()
save('../interlock.html',template.replace('__BANKS__',json.dumps(D,separators=(',',':'))).replace('__SHAPES__',json.dumps(shapes,separators=(',',':'))))
