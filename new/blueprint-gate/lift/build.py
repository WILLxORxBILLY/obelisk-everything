"""Visualize only transitions extracted and verified by tour.py."""
from pathlib import Path
from math import cos,sin,pi
from itertools import combinations
import json,sys,shutil
D=Path(__file__).resolve().parent
edges=json.loads((D.parent/'evidence/tour.json').read_text())['edges']
H=[36,96,67,99,100]
names='ABCDE'
def flag(v,i):
    return sum((r&H[i]).bit_count() for k,r in enumerate([22,41,73,134,97,146,148,104]) if v>>k&1)%2
def mask(v):return sum(flag(v,i)<<i for i in range(5))
nodes={mask(v):v for v,*_ in edges}
assert len(nodes)==15
def draw():
    points={}
    for i in range(5):
        a=2*pi*i/5-pi/2
        points[31^(1<<i)]=(340+289*cos(a),346+289*sin(a))
    for i,j in combinations(range(5),2):
        points[(1<<i)|(1<<j)]=tuple((a+b)/2 for a,b in zip(points[31^(1<<i)],points[31^(1<<j)]))
    s=['<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 640" role="img" aria-label="Fifteen target grades and the signed incidence labels of their twenty edges">']
    for v,neg,z,l,h,w,sign,new in edges:
        if h and not z and mask(v).bit_count()==2:
            x,y=points[mask(v)];u,t=points[mask(w)]
            # Knock out the underpassing stroke at crossings.
            for clr,sw in [('#fff',10),('#b04417' if new else '#9db3be',4)]:
                s.append(f'<path d="M{x:.2f} {y:.2f} L{u:.2f} {t:.2f}" stroke="{clr}" stroke-width="{sw}"/>')
            a=.52*x+.48*u;b=.52*y+.48*t
            s.append(f'<circle cx="{a:.2f}" cy="{b:.2f}" r="13" fill="white"/><text x="{a:.2f}" y="{b+5:.2f}" text-anchor="middle" font-family="sans-serif" font-weight="bold" font-size="15" fill="#132f43">{names[l]}</text>')
    for r,(x,y) in points.items():
        v=nodes[r];big=r.bit_count()==4
        label=('¬'+names[(31^r).bit_length()-1] if big else ''.join(c for i,c in enumerate(names) if (r>>i)&1))
        fill='#102f43' if big else '#e5f2f0';color='white' if big else '#14524d'
        s.append(f'<g id="grade{v}" transform="translate({x:.2f},{y:.2f})" font-family="sans-serif" text-anchor="middle"><circle r="31" fill="{fill}" stroke="#16716b" stroke-width="2"/><text y="-3" font-size="17" fill="{color}" font-weight="700">{v}</text><text y="16" fill="{color}" font-size="14">{label}</text></g>')
    return ''.join(s)+'</svg>'
def files():
    graph=draw()
    page=(D/'main.in').read_text().replace('@@GRAPH@@',graph).replace('@@DATA@@',json.dumps(edges,separators=(',',':')))
    return {'index.html':page,'incidences.svg':graph+'\n'}
def inspect(write):
    from playwright.sync_api import sync_playwright
    with sync_playwright() as p:
        b=p.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
        pg=b.new_page(offline=True)
        errors=[]
        pg.on('pageerror',lambda e:errors.append(str(e)))
        pg.on('request',lambda r:errors.append(r.url))
        pg.set_content((D/'index.html').read_text())
        for width in [1366,930,800,430,360,320]:
            pg.set_viewport_size({'width':width,'height':830})
            assert pg.evaluate('document.documentElement.scrollWidth<=innerWidth')
        for id_,z in [('neg',1),('pos',0),('tour',0)]:
            pg.locator('#'+id_).click()
            assert pg.evaluate('[x,z]')==[128,z]
        assert pg.evaluate('historyRows.length')==150
        for _ in range(150):pg.evaluate('undo()')
        assert pg.evaluate('[x,z]')==[128,0]
        pg.locator('#hit4').click()
        assert pg.evaluate('historyRows[0][4]')==0
        pg.locator('#restart').click()
        assert not errors,errors
        if write:pg.pdf(path=str(D/'plate.pdf'),print_background=True,prefer_css_page_size=True)
        b.close()
    raw=(D/'plate.pdf').read_bytes()
    assert raw.startswith(b'%PDF-') and raw.count(b'/Type /Page\n')==1
    print('Six widths 320–1366, refusal, ABC/CBA, 150 requests and undo, single printed page verified')
if __name__=='__main__':
    write='--write' in sys.argv
    for k,v in files().items():
        if write:(D/k).write_text(v)
        assert (D/k).read_text()==v,k
    if '--browser' in sys.argv:inspect(write)
