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
        assert '163' in txt('live');click('flip');assert '196' in txt('live')
        slide('at',5);assert 'no write' in txt('live')
        sel('lang',2);assert '28 positive' in txt('bits')
        sel('obs',7);assert 'rank gain for sign reuse  0' in txt('gain').replace('\xa0',' ') or txt('gain').endswith('0')
        sel('layout',279);sel('obs',0);photo('gate')
        click("det");assert "Yes" in txt("targets");click("loc");click("allW");assert "1 vector" in txt("targets");click("none");assert "16 vectors" in txt("targets");click("det");photo("witness")
        assert '255/256' in txt('metrics');click('two');assert '1015/1024' in txt('metrics')
        slide('phase',511);photo('wire');click('send');assert '16' in txt('gain') or '16' in txt('bits')
        click('both');assert 'U = 0' in txt('metrics')
        sel('space',0);assert 'crossing retained' in txt('cross');click('load');photo('root')
        click('eq');assert '0.600876' in txt('entropyNote')
        assert '2071/4096' in txt('score');photo('match');click('exact');assert '1/2' in txt('score')
        click('sure');assert 'S = 1.000000' in txt('score')
        click('origin');assert 'C = 1.000000' in txt('score')
        slide('aa',-41);slide('bb',-13);click('fold')
        click('stamp');assert 'S + C = 1.000000' in txt('pairbill')
        slide('tt',11);slide('pp',31);click('stamp');photo('time')
        assert p.locator('details').count()==11
        p.locator('summary').last.click()
        assert p.evaluate('Array.from(document.images).every(i=>i.naturalWidth>0)')
        assert p.evaluate("document.documentElement.scrollWidth")<=width
        assert not errs,errs
        print('Offline',width,'gate, grades, phase, all record presets, 3D fold, timing and plates verified')
        p.close()
    b.close()
