"""Standalone SVG diagrams with exact examples from Reports 16 and 17."""
from math import hypot
from pathlib import Path
from html import escape
import shutil
from playwright.sync_api import sync_playwright
from depth import quotient, partial2
from pairs import orbit

out = Path('evidence')
ink='#153746'
teal='#00645c'
rust='#9e422b'
line='#c9d5ce'
muted='#445f66'
paper='#fffefa'
bg='#f5f3ed'
pale='#d8eee4'
peach='#f8e5d9'
g=[]

def text(x,y,s,n=22,c=ink,style='sans',center=False,bold=False):
    face={'sans':'DejaVu Sans','mono':'DejaVu Sans Mono','serif':'DejaVu Serif'}[style]
    g.append(f'<text x="{x}" y="{y}" font-size="{n}" fill="{c}" font-family="{face}" font-weight="{700 if bold else 400}" text-anchor="{"middle" if center else "start"}">{escape(str(s))}</text>')

def box(x,y,w,h,c=paper):
    g.append(f'<rect x="{x}" y="{y}" width="{w}" height="{h}" fill="{c}" rx="15"/>')

def start(idx,title,sub):
    g.clear()
    g.append(f'<svg xmlns="http://www.w3.org/2000/svg" width="1320" height="830" viewBox="0 0 1320 830" role="img"><title>{escape(title)}</title><desc>{escape(sub)}</desc>')
    g.append(f'<rect width="1320" height="830" fill="{bg}"/>')
    text(52,48,'O B E L I S K     /     E X T E R I O R   R E C O R D S',15,teal,bold=True)
    text(1148,48,'PLATE   0'+str(idx),16,muted,'mono')
    text(50,112,title,46,ink,'serif')
    text(52,155,sub,21,muted)
    for i,col in enumerate([teal,rust]):
        g.append(f'<defs><marker id="m{i}" viewBox="0 0 10 10" refX="9" refY="5" markerWidth="6" markerHeight="6" orient="auto"><path d="M0 0L10 5L0 10Z" fill="{col}"/></marker></defs>')

def finish(idx,browser):
    svg='\n'.join(g+['</svg>'])
    (out/f'plate-{idx}.svg').write_text(svg+'\n')
    p=browser.new_page(viewport={'width':1320,'height':830},offline=True)
    p.set_content('<style>body{margin:0}</style>'+svg)
    assert p.evaluate("Array.from(document.querySelectorAll('text')).every(t=>t.getBBox().x>=0 && t.getBBox().x+t.getBBox().width<=1320)")
    p.screenshot(path=str(out/f'plate-{idx}.png'))
    p.close()

def cycle(points,words,col=teal,r=34):
    if len(points)>1:
        for (x,y),(u,v) in zip(points,points[1:]+points[:1]):
            d=hypot(u-x,v-y)
            a,b=(u-x)/d,(v-y)/d
            q=-68 if len(points)==2 else 0
            m=r+7
            g.append(f'<path d="M{x+a*m} {y+b*m} Q{(x+u)/2-b*q} {(y+v)/2+a*q} {u-a*m} {v-b*m}" stroke="{col}" stroke-width="3" fill="none" marker-end="url(#m{int(col==rust)})"/>')
    for j,((x,y),s) in enumerate(zip(points,words)):
        fill=col if j==0 else pale if col==teal else peach
        g.append(f'<circle cx="{x}" cy="{y}" r="{r}" fill="{fill}"/>')
        text(x,y+7,s,20,paper if not j else ink,'mono',True,True)

def plates(browser):
    start(3,'The crossing already contains three counts','Count the positions changed by one crossing on the pair’s own orbit. A fixed orbit has empty moving support.')
    for i,(a,b,title) in enumerate([(1,1,'Equal'),(1,4,'Distinct silent'),(1,2,'Positive')]):
        x=52+410*i
        box(x,190,396,356)
        c=x+198
        text(c,230,title,24,ink,'serif',True)
        positions=[[(c,344)],[(c-93,344),(c+93,344)],[(c,289),(c+103,412),(c-103,412)]][i]
        pairs=orbit(a,b)
        cycle(positions,[f'{u},{v}' for u,v in pairs])
        text(x+27,504,'PERIOD  '+str(len(pairs)),16,muted,'mono',False,True)
        text(x+193,504,'MOVED',16,teal,'mono',False,True)
        text(x+309,517,[0,2,3][i],54,teal,'serif',True)
    box(52,567,1216,211,ink)
    text(82,609,'ONE EXTRA CHOICE   /   LOAD LINKS WITH THE MOVING COUNTS',17,pale,'mono',False,True)
    text(82,657,'Third slot z = 3',24,paper,'serif')
    u,v=3,3
    for i in range(4):
        x=438+220*i
        text(x,651,f'{i} crossings' if i!=1 else '1 crossing',17,pale,'mono',True)
        text(x,698,f'({u}, {v})',32,paper,'serif',True)
        u,v=3*u+v,u
    text(82,693,'(u, v) → (3u + v, u)',19,pale,'mono')
    text(82,750,'The positive pair returns after three binary crossings. Its two incoming links from z have changed.',20,paper)
    finish(3,browser)
    a,b=(2,1,3)*2,(3,1,2)*2
    assert partial2(a)==partial2(b)==[(1,1)]
    assert quotient(a,1)==quotient(b,1) and quotient(a,-1)==quotient(b,-1)
    start(4,'A permanent arrow can lose the route','Two histories start at 1. Each goes around the triangle twice. Only input 1 succeeds, and both words return it to 1.')
    for i,(w,col) in enumerate([(a,teal),(b,rust)]):
        x=52+i*340
        box(x,194,322,354)
        text(x+161,240,'ACTORS   '+''.join(map(str,w)),21,col,'mono',True,True)
        pts=[(x+161,302),(x+252,450),(x+70,450)]
        cycle(pts if not i else pts[:1]+pts[:0:-1],[1,3,2] if not i else [1,2,3],col,31)
        text(x+161,524,'Two laps',17,muted,'mono',True)
    box(732,194,536,354)
    text(762,236,'BOTH FINAL TABLES',18,teal,'mono',False,True)
    text(762,275,'Use p = t and reduce t⁵ to −t³.',20,muted)
    text(762,331,'Incoming',18,teal,'sans',False,True)
    text(762,366,'h₁ = 4t² + 4t⁴',21,ink,'mono')
    text(762,402,'h₂ = h₃ = t + 2t² + t³ + 3t⁴',21,ink,'mono')
    text(762,457,'Outgoing',18,rust,'sans',False,True)
    text(762,495,'g(t) = −h(−t)',21,ink,'mono')
    box(52,570,1216,207,ink)
    text(83,612,'ORIENTATION',17,pale,'mono',False,True)
    text(679,612,'ORDER',17,pale,'mono',False,True)
    text(83,663,'The directions differ.',29,paper,'serif')
    text(679,663,'The routes coincide in the record.',28,paper,'serif')
    text(83,706,'The quadratic coefficient in the first link',19,pale)
    text(83,736,'is +4 incoming and −4 outgoing.',19,pale)
    text(679,706,'All six links agree between the two histories.',19,pale)
    text(679,736,'Duration and complete action also agree.',19,pale)
    finish(4,browser)

with sync_playwright() as pw:
    browser=pw.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
    plates(browser)
    browser.close()
