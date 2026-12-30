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
        assert not errs,errs
        def slide(id,n):
            p.locator('#'+id).evaluate("(e,n)=>{e.value=n;e.dispatchEvent(new Event('input'))}",n)
        def click(id):p.locator('#'+id).click()
        assert '258 products' in txt('finish')
        for id in ('packet','bank','move','controller','orders'):photo(id)
        fits()
        click('mate');assert '414' in txt('raw')
        click('next');assert '415' in txt('raw')
        sel('a',7);assert 'Address 111' in txt('raw')
        click('zero');click('plus');assert 'leaf 9 + t' in txt('turn')
        click('done');assert 'Loaded' in txt('state')
        click('rev');assert '256 / 257' in txt('npos')
        click('first');assert 'unavailable' in txt('gate')
        click('last');assert '268' in txt('gate')
        for i in (0,1):
            sel('mode',i)
            click('last')
            assert ('258' if i==0 else '255') in txt('num')
            fits()
            slide('q',511)
            p.locator('#buttons button').first.click()
            assert txt('read')=='510'
            click('done')
            assert 'Loaded' in txt('state')
        slide('limit',7);assert 'Impossible' in txt('action')
        slide('limit',9);assert 'Two turns' in txt('action')
        slide('limit',8);assert 'Four turns' in txt('action')
        for i in range(15):
            sel('order',i);assert str(2**(i+2)+i+3) in txt('stats')
            fits()
        if width==1260:
            assert p.evaluate("""[D.i,D.d].every(d=>d.phase.every(q=>{
                const {mask,v}=calculate(d,q);
                return ((mask&(one(254)-1n))|(BigInt(bit(mask))*one(254)))===v
            }))""")
        for el in p.locator('section details').all():
            el.locator('summary').click()
            fits()
        assert p.evaluate("document.images.length===8&&Array.from(document.images).every(i=>i.complete&&i.naturalWidth>0)")
        p.locator('#history summary').click()
        old=p.frame_locator('#mount')
        old.locator('#anti').click()
        assert old.locator('#phase').inner_text()=='264'
        fits()
        assert not errs,errs
        print(width,'offline | packet, gates, blank and loaded states, panels, orders, eight plates, Report 23 passed')
        p.close()
    b.close()
