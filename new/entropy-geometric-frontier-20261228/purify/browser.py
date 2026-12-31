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
            if 'PROOFS' in os.environ:
                p.locator('#'+id).screenshot(style="nav{visibility:hidden}",path=Path(os.environ['PROOFS'])/f'{id}-{width}.png')
        def fits():
            assert not errs,errs
            assert p.evaluate("document.documentElement.scrollWidth<=innerWidth")
            assert 'NaN' not in p.locator("main").inner_text()
        fits()
        for key in ('flag','root','phase','drift','menu','limit'):photo(key)
        click('flip');assert 'necessarily' in txt('verdict')
        click('redo');assert 'inverse' in txt('verdict')
        click('blank');assert 'clean' in txt('verdict')
        for key in ('pole','eq','rim','apex','cone','pole'):click(key);fits()
        assert '4/147' in txt('stats')
        slide('idx',511)
        click('blind');slide('both',128);click('exact');click('best')
        assert '73/128' in txt('defect') and '55/64' in txt('score')
        slide('both',18);assert '1/2' in txt('score')
        click('disk');fits()
        click('geo');assert '0.990796' in txt('bill')
        click('loose');assert '0.993013' in txt('bill')
        for i in (0,610,999):
            slide('bias',i)
            for j in (0,440,1000):slide('gain',j);slide('move',500);fits()
        click('geo');click('held')
        click('genuine');assert 'attains' in txt('diagnosis')
        click('edge');assert 'sixty' in txt('diagnosis')
        click('fail');assert 'negative' in txt('diagnosis')
        click('fake');assert '103305' in txt('vals') and '1248' in txt('vals')
        click('fine');fits();photo('limit')
        p.locator('summary').last.click()
        fits()
        print(width,'passed native reversal, fold, four models, both sharp endpoints, boundary cases, 60-test failure and finite counts')
    b.close()
