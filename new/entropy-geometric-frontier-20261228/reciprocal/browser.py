"""Local, offline browser test. Set PROOFS to save section renders."""
from pathlib import Path
import os,json
from playwright.sync_api import sync_playwright
root=Path(__file__).resolve().parent/'atlas'
data=json.loads((root/'source.json').read_text())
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
        assert p.evaluate("Array.from(document.images).filter(x=>x.complete&&x.naturalWidth>0).length")==8
        fits()
        p.evaluate("document.querySelectorAll('details').forEach(d=>d.open=false)")
        for i,l in enumerate(data['laws']):
            sel('law2',i)
            assert l['minimum'] in txt('floor') and l['delta'] in txt('joint') and l['raw'][2] in txt('read')
            fits()
        sel('law',4)
        photo('laws')
        photo('feedback')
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
        p.click('#next');p.click('#next');photo('phase')
        for n in (0,1,294,1600):
            p.locator('#n').fill(str(n))
            assert txt('gen')==str(n)
            p.locator('#ticks').fill(str(n))
            assert txt('tn')==str(n)
            fits()
        photo('waiting')
        photo('clock')
        assert errors==[],errors
        print(width,'offline, 8 plates, 7 laws, 6 menu slots, 36 counters, 12 paths × 6 disclosures, 4 generations, layout PASS')
        p.close()
    b.close()
