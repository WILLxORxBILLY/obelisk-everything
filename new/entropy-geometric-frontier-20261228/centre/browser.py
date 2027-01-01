from pathlib import Path
import os
from playwright.sync_api import sync_playwright
root=Path(__file__).resolve().parent/'atlas'
with sync_playwright() as api:
    b=api.chromium.launch(executable_path=os.getenv('CHROMIUM','/usr/bin/chromium'),headless=True,args=['--no-sandbox'])
    print('Chromium',b.version)
    for width in (1260,375):
        p=b.new_page(viewport={'width':width,'height':905},offline=True)
        p.set_default_timeout(4500)
        errs=[]
        p.on("pageerror",lambda err:errs.append(str(err)))
        p.on('request',lambda r:errs.append(r.url[:50]))
        p.set_content((root/"Atlas.html").read_text())
        def sel(id,k):p.select_option('#'+id,index=k)
        def txt(id):return p.locator('#'+id).inner_text()
        def slide(id,n):p.locator('#'+id).evaluate("(e,n)=>{e.value=n;e.dispatchEvent(new Event('input'))}",n)
        def click(id):p.locator('#'+id).click()
        def photo(id):
            assert not errs,errs
            if os.getenv('PROOFS'):p.locator('#'+id).screenshot(style="nav{visibility:hidden}",path=os.environ['PROOFS']+'/ui'+str(width)+id+'.png')
        assert not errs,errs
        assert '42671/42840' in txt('out')
        photo('wire');click('names');photo('root')
        for i in range(20):
            sel("read",i);click('last');slide('phase',511);assert 'Phase 511' in txt('same')
        sel('read',6);click('last');assert '1/2' in txt('out')
        sel('read',1);click('now');assert '16/21' in txt('cost')
        click('best');photo('trade');assert '1.201735' in txt('acct')
        click('pure');assert 'Determined' in txt('trade')
        click('near');click('loadtrade')
        click('ax');assert '1.100876037' in txt('st')
        click('pulse');click('next');assert '253' in txt('formula');photo('steady')
        assert '32/69' in txt('wo');photo('wait')
        for i in range(9):
            sel('rule',i);click('hold');assert 'hold' in txt('status');click('tick1')
        for i in range(32):sel('loop',i)
        assert '-1304' in txt('kernel')
        slide('x',33);photo('loops')
        p.locator('summary').last.click()
        assert p.locator('#plates img').last.evaluate('(e)=>e.naturalWidth')>0
        w=p.evaluate('document.documentElement.scrollWidth')
        assert not errs and w<=width,(errs,w,width)
        print(width,'20 panels, pulse, trade, 9 timing rules, 32 loops, plate, no network or overflow')
        p.close()
    b.close()
