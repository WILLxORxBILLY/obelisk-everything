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
        assert p.evaluate("Array.from(document.images).filter(x=>x.complete&&x.naturalWidth>0).length")==7
        assert '62894/73633' in txt('exact'),errs
        for k in ['sphere','signature','lag','path','repair','gate']:photo(k)
        for i in range(8):
            sel('seed',i)
            fits()
            assert p.evaluate("Math.abs(64*U-3*t*t)<1e-12")
        photo('info')
        for j in range(6):
            sel('delay',j)
            for m in [0,40,51]:
                p.locator('#bias').fill(str(m))
                assert txt('biasValue')==format(m/200,'.3f')
                fits()
        p.click('#pick')
        combos=set()
        for i in range(56):
            combos.add(txt('chips'))
            assert str(i+1)+' of 56'==txt('counter')
            p.locator('#next').evaluate('x=>x.click()')
        assert len(combos)==56
        for i in range(7):
            p.locator('#f'+str(i)).fill(format((i-2)/4,'g'))
        for n in [0,1,789,6621,9999,10000]:
            p.locator('#latitude').fill(str(n))
            assert p.evaluate("Math.abs(64*U-3*t*t)<1e-12 && Math.abs(co[0]-u)<1e-12")
        p.click('#a')
        for i in range(6):
            sel('mode',i)
            assert ('597/10519' in txt('diagnosis'))==(i>=3)
        for i in range(8):
            sel('addr',i)
            for n in (0,1,2,30):
                p.locator('#n').fill(str(n))
                assert txt('nt')==str(n)
        for n in range(1,40):
            p.locator('#H').fill(str(n))
            assert ('24 positive names' in txt('bins'))==(n%13==0)
        for j in range(21):
            sel('window',j)
        p.click('#hundred')
        assert 'Selected crossing fits' in txt('possible')
        for i,r in enumerate([1,2,23]):
            sel('survive',i)
            for n in (1,r,512):
                p.locator('#radix').fill(str(n))
                assert ('No finite lift' in txt('undo'))==(n<r)
        for i in range(1,5):
            p.locator('#private').fill(str(i));fits()
        p.locator('#history summary').click()
        fr=p.frame_locator('#mount')
        fr.locator('#arr').wait_for()
        fr.locator('#menu').select_option(index=5)
        assert '930' in fr.locator('#route').inner_text()
        assert p.frames[1].evaluate("Array.from(document.images).filter(x=>x.complete&&x.naturalWidth>0).length")==11
        fits()
        print(width,'offline, 7 new + 11 previous plates, 56 assignments, 7 contrasts, 6 probes, 8 addresses, 39 auxiliary sizes, 21 windows, 6 delays, 3 inverse interfaces, nested menus PASS')
        p.close()
    b.close()
