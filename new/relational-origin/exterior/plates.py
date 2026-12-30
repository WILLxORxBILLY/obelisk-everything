"""Generate standalone vector plates from the tested laws and counts."""
from pathlib import Path
from html import escape
from math import log10
import json,shutil
from playwright.sync_api import sync_playwright
from links import act,bank
E=Path('evidence')
rows=json.loads((E/'outside.json').read_text())[2:]
ink='#142f3c';teal='#02665d';rust='#a64026';blue='#315e92';grey='#526669';mint='#d6eee3'
paper='#f6f4ee';line='#cbd5d0';white='#fffefa';sand='#f9e2d2'
shapes=[]
def box(x,y,w,h,c,r=0):
    shapes.append(f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="{r}" fill="{c}"/>')
def text(x,y,t,size=21,col=ink,align='start',style='',bold=False):
    font={'mono':'DejaVu Sans Mono,monospace','serif':'Georgia,DejaVu Serif,serif'}.get(style,'Open Sans,sans-serif')
    shapes.append(f'<text x="{x}" y="{y}" font-family="{font}" font-size="{size}" text-anchor="{align}" fill="{col}" font-weight="{600 if bold else 400}">{escape(str(t))}</text>')
def circle(x,y,r,c):
    shapes.append(f'<circle cx="{x}" cy="{y}" r="{r}" fill="{c}"/>')
def begin(n,title,sub):
    shapes.clear()
    box(0,0,1320,830,paper)
    text(54,48,'O B E L I S K     /     E X T E R I O R   R E C O R D S',15,teal,bold=True)
    text(1266,48,'PLATE    '+str(n).zfill(2)+'    /    02',15,grey,'end',bold=True)
    box(54,66,1212,1,line)
    text(54,127,title,42,ink,style='serif')
    text(54,166,sub,21,grey)
def save(n,title):
    svg='<svg xmlns="http://www.w3.org/2000/svg" width="1320" height="830" viewBox="0 0 1320 830" role="img"><title>'+escape(title)+'</title>'+''.join(shapes)+'</svg>'
    (E/f'plate-{n}.svg').write_text(svg+'\n')
    page.set_content('<style>body{margin:0}svg{display:block}</style>'+svg)
    assert page.evaluate("Array.from(document.querySelectorAll('text')).every(a=>a.getBBox().x>=0 && a.getBBox().x+a.getBBox().width<=1318)")
    page.screenshot(path=str(E/f'plate-{n}.png'))
def first():
    title='Two routes, one effect, different links'
    begin(1,title,'Both words succeed only on 3 and send it to 1. Their binary action agrees even on the failed inputs.')
    box(54,203,1212,410,white,18)
    for j,l in enumerate(['LOADED','FIRST HIT','SECOND HIT','THIRD HIT']):
        text(300+j*277,243,l,16,grey,'middle',bold=True)
    for i,(w,c,bg) in enumerate([((1,1,2),teal,mint),((2,3,3),rust,sand)]):
        y=311+167*i
        text(83,y-3,'ROUTE '+('B' if i else 'A'),16,c,bold=True)
        text(83,y+31,''.join(map(str,w)),26,ink,style='mono')
        x=3
        for j in range(4):
            a=300+277*j
            if j:
                x^=w[j-1]
                box(a-246,y-1,207,3,c)
                shapes.append(f'<path d="M{a-43} {y-8}l13 8 -13 8Z" fill="{c}"/>')
                text(a-138,y-13,'actor '+str(w[j-1]),17,c,'middle',bold=True)
            circle(a,y,26,c);text(a,y+8,x,24,white,'middle','mono')
            col=act(bank(2),3,w[:j])
            for m,v in enumerate(col):
                p=a+56*(m-1)
                box(p-25,y+46,50,43,bg if v==min(col) else '#f2f2ee',6)
                text(p,y+75,v,22,c if v==min(col) else ink,'middle','mono',v==min(col))
        if i==0:box(85,423,1148,1,line)
    text(83,596,'Circles are target profiles. The three links are ordered by actor. Zero marks the start. Later minima give the last actor.',17,grey)
    box(54,638,590,132,ink,16)
    text(77,674,'STRICT REFLECTION',16,'#b2e0d6',bold=True)
    text(77,709,'Identical neighbors cancel. Both routes',21,white)
    text(77,739,'reduce to 2 and give (12, −3, 7).',21,white)
    box(660,638,606,132,teal,16)
    text(684,674,'DIRECTED CROSSING',16,'#c4ecdb',bold=True)
    text(684,709,'The last actors are 2 and 3. Invert each',21,white)
    text(684,739,'crossing to recover the entire sequence.',21,white)
    text(54,806,'Report 13     /     Integer links are additional structure. The original comparison is their parity.',16,grey)
    save(1,title)
def second():
    title='How many histories can the exterior tell apart?'
    begin(2,title,'Eight effective calls with full actor span. Every row fixes the starting point, endpoint and complete partial action.')
    box(54,195,1212,321,white,16)
    for x,t in zip([82,491,712,934,1107,1236],['RANK  /  ENDPOINT','HISTORIES','STRICT RECORDS','RETAINED SHARE','WORST TIE','BITS¹']):
        text(x,230,t,15,grey,'start' if x==82 else 'end',bold=True)
    for i,r in enumerate(rows):
        y=271+i*40+(8 if i>=3 else 0)
        if i%3==0:box(82,y-28,1154,1,line)
        text(82,y,str(r['n'])+'   /   '+['Same','Positive','Distinct silent'][i%3],19)
        for x,k in zip([491,712,1107,1236],['count','strict','worst','extra']):
            text(x,y,f'{r[k]:,}',19,ink,'end','mono')
        ratio=r['strict']/r['count']
        box(747,y-14,112,13,'#e4e7e4',3)
        box(747,y-14,round(112*ratio,2),13,teal,3)
        text(945,y,f'{ratio:.1%}',17,teal,'end','mono')
    text(54,542,'Share = distinct strict records divided by histories.   ¹ Extra fixed-length bits needed to resolve the worst tie.',16,grey)
    box(54,566,1212,207,ink,16)
    text(81,605,'DIRECTED LINKS    /    RANK FOUR',16,'#a4e3d3',bold=True)
    text(81,645,'Bits per link needed for exact recovery',22,white)
    text(81,680,'with both directions readable',22,white)
    text(81,732,'Each step doubles the number of link values.',17,'#c3d5d9')
    for i,r in enumerate(rows[:3]):
        y=614+i*56
        text(756,y,['Same','Positive','Distinct silent'][i],18,white,'end')
        end=len(r['mod']['joint'])
        for k in range(1,12):
            box(783+37*(k-1),y-23,33,32,'#42777a' if k<end else '#acf1d8' if k==end else '#294653',5)
            text(799+37*(k-1),y,k,16,ink if k==end else white if k<end else '#abbec5','middle','mono')
    text(54,806,'Report 14     /     Integer counts by subspace inversion. Rank-four thresholds use complete enumeration modulo powers of two.',16,grey)
    save(2,title)
with sync_playwright() as pw:
    browser=pw.chromium.launch(executable_path=shutil.which('chromium'))
    page=browser.new_page(offline=True,viewport={'width':1320,'height':830})
    first()
    second()
    browser.close()
