"""Local, offline browser test. Set PROOFS to save section renders."""
from pathlib import Path
import os,json
from playwright.sync_api import sync_playwright
root=Path(__file__).resolve().parent/'atlas'
data=json.loads((root/'data.json').read_text())
with sync_playwright() as api:
    b=api.chromium.launch(executable_path=os.getenv('CHROMIUM','/usr/bin/chromium'),headless=True,args=['--no-sandbox'])
    print('Chromium',b.version)
    for width in (1260,375):
        p=b.new_page(viewport={'width':width,'height':900},offline=True)
        errors=[]
        p.on("pageerror",lambda err: errors.append(str(err)))
        p.on("request",lambda r: errors.append(r.url[:80]))
        p.set_content((root/"Atlas.html").read_text())
        def fits():
            assert p.evaluate('document.documentElement.scrollWidth<=innerWidth')
            assert p.evaluate("Array.from(document.querySelectorAll('.panel:not(#bounds):not(#waitlist),.pair>div,table')).every(x=>x.scrollWidth<=x.clientWidth+1)")
        def sel(id,k):p.select_option('#'+id,index=k)
        def txt(id):return p.locator('#'+id).inner_text()
        def photo(id):
            if 'PROOFS' in os.environ:
                p.locator('#'+id).screenshot(path=Path(os.environ['PROOFS'])/f'{id}-{width}.png')
        p.evaluate("document.querySelectorAll('details').forEach(d=>d.open=true)")
        assert p.evaluate("Array.from(document.images).filter(x=>x.complete&&x.naturalWidth>0).length")==11
        fits()
        p.evaluate("document.querySelectorAll('details').forEach(d=>d.open=false)")
        assert not errors,errors
        photo('clocks');photo('orbits');photo('section');photo('execution');photo('receipt')
        for i,v in enumerate(data['laws']):
            sel('law',i)
            assert v['F'] in txt('geo') and v['p'][2] in txt('read')
            fits()
        photo('cell')
        for a in range(4):
            sel('arr',a)
            for b0 in range(4):
                sel('serve',b0)
                for j in range(4):
                    sel('dwell',j)
                    assert data['tests'][a*16+b0*4+j]['elapsed'][0] in txt('fractions')
        for i in range(9):
            sel('word',i//3);sel('slot',i%3)
            for n in (0,6,41,42):
                p.locator('#time').fill(str(n))
                assert txt('num')==str(n) and data['cycles'][i]['share'][0] in txt('orow')
            fits()
        for i in range(4):
            sel('ports',i)
            v=txt('wires')
            p.click('#apply')
            assert (v==txt('wires'))==(i==2)
            p.click('#apply')
            assert v==txt('wires')
        import csv
        for j,r in enumerate(list(csv.DictReader((root/'periods.csv').open()))[:84]):
            if j%12==0:sel('periodLaw',j//12)
            p.locator('#spanK').fill(r['length'])
            assert r['raw'] in txt('period') and r['names'] in txt('period')
            if j%12==11:fits()
        for row in json.loads((root/'calendars.json').read_text()):
            p.locator('#length').fill(str(row['k']))
            s=txt('bound')
            assert str(len(row['seq'])) in s and row['open'] in s and row['closed'] in s
            fits()
        for i,k in enumerate(['pool','mark']):
            sel('family',i)
            for j in [0,25,44,50,73,100]:
                p.locator('#blend').fill(str(j))
                assert data['series'][j][k]['F'] in txt('point')
                fits()
        for i in range(3):
            sel('prob',i)
            for t in (0,1,30):
                p.locator('#lag').fill(str(t))
                assert txt('when')==str(t)
                fits()
        for i in range(6):
            sel('menu',i)
            if i<4:
                for j in (1,0):sel('share',j)
            assert str(data['menus'][i]['n'] if i<5 else 930) in txt('route')
        sel('menu',0)
        for i,c in enumerate(data['counters']):
            p.locator('#counters button').nth(i).evaluate('x=>x.click()')
            assert txt('inc').startswith(c)
        p.locator('#counters button').first.click()
        photo('routing')
        for i in (1,0):
            sel('op',i)
            for t in data['turns']:
                sel('sign',t['s']-1);sel('start',t['j'])
                if not i:
                    for k in range(len(t['word'])):
                        p.locator('#next').evaluate('x=>x.click()')
                        assert ', '.join(map(str,t['steps'][k+1])) in txt('step')
                    p.click('#prev');p.click('#end')
                for mode in range(6):
                    sel('access',mode)
                    reveal=not i and (mode==3 or mode==4 and t['j']!=0)
                    assert txt('posterior')==(str(2-t['s']) if reveal else '1/2')
                fits()
        sel('sign',0);sel('start',0);sel('access',3)
        assert errors==[],errors
        print(width,'offline • 11 plates, 12 laws, 64 clocks, 9 orbits, 4 ports, 6 calendars, 84 packet lengths, 2 crossing paths, 3 receipt rates, 6 menus, 36 counters, 12 paths × 6 disclosures, layout PASS')
        p.close()
    b.close()
