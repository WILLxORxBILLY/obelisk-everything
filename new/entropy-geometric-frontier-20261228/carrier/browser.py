from pathlib import Path
import os
from playwright.sync_api import sync_playwright
root=Path(__file__).resolve().parent/'atlas'
with sync_playwright() as api:
    b=api.chromium.launch(executable_path=os.getenv('CHROMIUM','/usr/bin/chromium'),headless=True,args=['--no-sandbox'])
    print('Chromium',b.version)
    for width in (1260,375):
        p=b.new_page(viewport={'width':width,'height':920},offline=True)
        p.set_default_timeout(4500)
        errs=[]
        p.on("pageerror",lambda err:errs.append(str(err)))
        p.on('request',lambda r:errs.append(r.url[:40]))
        p.set_content((root/"Atlas.html").read_text())
        def sel(id,k):p.select_option('#'+id,index=k)
        def txt(id):return p.locator('#'+id).inner_text()
        def photo(id):
            if 'PROOFS' in os.environ:
                p.locator('#'+id).screenshot(path=Path(os.environ['PROOFS'])/f'{id}-{width}.png')
        def fits():
            assert p.evaluate("document.documentElement.scrollWidth<=innerWidth")
            assert p.evaluate("Array.from(document.querySelectorAll('.panel,.pair>div,table')).every(x=>x.scrollWidth<=x.clientWidth+1)")
            assert not errs,errs
        assert not errs,errs
        def fill(id,n):p.locator('#'+id).fill(str(n))
        assert p.evaluate("Array.from(document.images).filter(x=>x.complete&&x.naturalWidth>0).length")==8
        fits()
        for r in ['point','motion','actor','port','phases','carrier']:photo(r)
        for i in range(3):
            sel('obs',i)
            assert ('Literal compression' in txt('diagonal'))==(i>0)
            fill('lag',2)
            assert ['G(2)','187749/204085','2209/2401'][i] in txt('reads')
            fill('lag',16);fits()
        for n in range(1,18):
            fill('h',n);assert str(4 if n==13 else 5 if n==17 else 6)+' real dimensions' in txt('dim')
        for i in range(4):
            sel('block',i)
            p.locator('#back').click()
            p.locator('#step').click()
            assert txt('tick')=='1'
            fill('n',64)
            assert p.is_disabled('#step') and '130' in txt('pow')
            assert 'NaN' not in txt('numbers')
        p.locator('#motion summary').first.click();fits()
        for i in range(12):
            sel('mode',i)
            for j in range(4):
                sel('read',j)
                ok=j==0 or j==1 and i in (0,7) or j==2 and i in (10,11)
                assert ('preserved' in txt('loss'))==ok,(i,j,txt('loss'))
            fits()
        sel('mode',5);fill('j',578)
        assert 'z8' in txt('trace') and '8/343' in txt('pathloss')
        fill('j',577);assert 'c2' in txt('trace')
        sel('mode',8);fill('copy',6);assert 'c0' in txt('trace')
        fill('copy',7);assert 'hold' in txt('trace')
        fill('ticks',9);fits()
        fill('budget',892);assert '1103' in txt('bound')
        for i in range(3):
            sel('bin',i);fill('horizon',24)
            for n in [100,0]:
                fill('extra',n)
                assert 'radix = '+str(2 if n else 1) in txt('radix')
                fits()
        for n in [0,49,39]:fill('target',n)
        assert '0.006269160' in txt('lead')
        p.locator('#history summary').click()
        fr=p.frame_locator('#mount')
        fr.locator('#sphere').wait_for()
        fr.locator('#history summary').click()
        inner=fr.frame_locator('#mount')
        inner.locator('#menu').select_option(index=5)
        assert '930' in inner.locator('#route').inner_text()
        assert len(p.frames)==3
        fits()
        print(width,'offline PASS, 8 plates, 3 observations, 17 copy counts, 4 rotors, 48 actuator/read combinations, native traces, 3 seed costs, phase coefficients, two nested atlases and 36-counter routing')
        p.close()
    b.close()
