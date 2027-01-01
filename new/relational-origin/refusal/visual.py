"""Real offline browser checks and publication plates from the same SVG source."""
from pathlib import Path
import json,os,shutil,sys
from playwright.sync_api import sync_playwright
import xml.etree.ElementTree as ET
from law import frontier,reach,bits
db=json.loads(Path('data.json').read_text())
def plate(name,w,h,fields):
    s=f'<svg xmlns="http://www.w3.org/2000/svg" width="{w}" height="{h}" viewBox="0 0 {w} {h}" font-family="DejaVu Sans, sans-serif"><rect width="100%" height="100%" fill="#faf9f3"/>'
    for f in fields:
        if len(f)==3:
            x,y,item=f
            s+=f'<g transform="translate({x} {y})">'+item+'</g>'
        else:
            x,y,t,size,c=f
            s+=f'<text x="{x}" y="{y}" font-size="{size}" fill="{c}">{t}</text>'
    s+='</svg>\n'
    ET.fromstring(s)
    fn=Path('../evidence/rf-'+name+'.svg')
    if '--write' in sys.argv:fn.write_text(s)
    # Numeric SVG strings may vary by browser. Compare rendered states separately.
    assert fn.is_file()
    root=ET.parse(fn).getroot()
    assert list(root.itertext())==list(ET.fromstring(s).itertext())

with sync_playwright() as pw:
    br=pw.chromium.launch(executable_path=os.getenv('CHROMIUM',shutil.which('chromium')),args=['--no-sandbox'])
    p=br.new_page(viewport=dict(width=1320,height=890),offline=True)
    problems=[]
    p.on('pageerror',lambda e:problems.append(str(e)))
    p.set_content(Path('../refusal.html').read_text())
    for w in (340,390,768,1024,1320):
        p.set_viewport_size(dict(width=w,height=900))
        assert p.evaluate('document.documentElement.scrollWidth')<=w
    print('No horizontal page overflow at five widths from 340 to 1320')
    k='ABCDDCBA'
    p.locator('[data-v="7"]').click()
    assert p.evaluate('demo.get()[1]')==0
    p.locator('[data-mode="block"]').click()
    assert p.evaluate('demo.get()[2]')==0
    with p.expect_download() as dl:p.locator('#export').click()
    assert ET.parse(dl.value.path()).getroot().tag.endswith('svg')
    p.locator('#play').click()
    p.wait_for_function('demo.get()[1] != 0')
    p.locator('#play').click()
    p.locator('#bank').select_option('U')
    p.locator('#mirror').click()
    p.locator('#fork').click()
    p.locator('[data-actor="1"]').click()
    p.locator('#next').click()
    assert p.inner_text('#length')=='1 / 2'
    tests=[];want=[]
    for t,bank in db.items():
        for name,s in bank['series'].items():
            q=bank['actors'][4]
            trials=[('live',0,128),('pair',0,128|1<<q),('block',0,s['block']),('price',0,s['example'])]
            trials+=[('serial',i,sum(1<<u for u in s['order'][:i]))for i in range(len(s['order'])+1)]
            assert max(len(frontier(s['edges'],m)) for _,_,m in trials[4:])==s['peak']
            for typ,i,m in trials:
                tests.append([t,name,typ,i])
                vals=bank['roots'][:];vals[7]=s['xs'][4][0]
                val=[vals[j]^(vals[s['y']] if m>>j&1 else 0) for j in bits(s['hit'])]
                want.append([[name,m,len(frontier(s['edges'],m))],val,6])
    got=p.evaluate("""cases=>cases.map(a=>{
        demo.set(...a)
        return [demo.get(),[...document.querySelectorAll('[data-v]')].map(e=>+e.lastElementChild.textContent),
            [...document.querySelectorAll('#timeline text')].filter(e=>e.textContent==='Release').length]
    })""",tests)
    assert got==want
    print(len(tests),'mask, grade, edge and timeline checks over 88 bank-history cases')
    count=0
    for model,inputs in p.evaluate('Object.entries(inputs)'):
        g=[0]*6
        for edge in inputs:
            i,j=map(int,edge)
            g[i]|=1<<j;g[j]|=1<<i
        for a in range(0,32,2):
            path=reach(g,0,a|33).get(5)
            d=len(path)-2 if path else 0
            for i in range(d+1):
                assert p.evaluate('a=>demo.route(...a)',[model,a,i])==[bool(path),d,int(path is not None and i==d)]
                count+=1
    print(count,'distance states, site toggles, playback and SVG export passed')
    def snap(id):return p.locator('#'+id).inner_html()
    def render(m):
        p.evaluate("m=>demo.set('E','ABCDDCBA',m,0)",m)
        return snap('network')
    teal='#006b69';ink='#102e37';rust='#a23116'
    plate('cut',1536,812,[
        (32,40,'OBELISK    /    ORIGIN 78–79                                         POSITIVE TURN    ·    D = 99',18,teal),
        (32,103,'What does the fifth hit do to an existing refusal?',42,ink),
        (32,151,'01    Only X moves, as in the actual script',24,rust),
        (784,151,'02    The smallest joint update preserving all silences',24,teal),
        (32,173,render('live')),(784,173,render('block')),
        (32,693,'Q = 100 refused X = 228. Turning X alone gives 135.',22,ink),
        (32,731,'The dotted pairs become positive. The other links stay silent.',19,ink),
        (784,693,'Transporting Q as well gives 7. Other obligations propagate.',21,ink),
        (784,731,'Preserving the full set here requires all nine recipients to move.',19,ink),
        (32,783,'Edges show old silences between sites hit by D. Teal sites move. The joint update requires an additional permission.',18,teal)])
    plate('history',1160,548,[(40,45,'OBELISK    /    ORIGIN 79                   THE RELEASE BOUNDARY',16,teal),
        (40,105,'What must expire before the gate can continue?',34,ink),
        (40,138,snap('timeline')),(40,496,'W = 164 stays fixed. Three steps break a resident silence. Three more break a recomputed product silence.',18,ink),
        (40,525,'Q is grade 100. The refusal after hit 4 becomes a positive comparison at hit 5.',18,teal)])
    pathplots=[]
    for k in (0,2,3,4):
        p.evaluate('k=>demo.route("chain",30,k)',k)
        x=32+752*int(k in [2,4]);y=145+418*int(k>2)
        pathplots+=[(x,y,f'{k} writes',23,ink),(x,y+16,snap('graph'))]
    plate('distance',1536,1000,[(32,42,'OBELISK    /    ORIGIN 78                 EARLIEST POSSIBLE FAILURE',18,teal),
          (32,98,'Five positive edges require four writes to break silence.',36,ink)]+pathplots+
          [(32,973,'The order is 4, 3, 2, 1 acting on C. One effective write can shorten the shortest path by at most one edge.',20,teal)])
    assert not problems,problems
    print('Three SVG plates and offline browser checks passed')
    br.close()
