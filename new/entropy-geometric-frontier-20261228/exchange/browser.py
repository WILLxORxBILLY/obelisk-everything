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
        for key in ('mix','root','phase','drift','price','tester'):photo(key)
        for k in (0,1,2):
            sel('pool',k);click('swap');assert 'agree' in txt('equal');fits()
        assert '8/9' in txt('signal')
        click('square');assert txt('signal').count('2/3')==2
        slide('dark',4);assert 'anisotropic' in txt('opaque')
        for key in ('pole','eq','rim','apex','cone','pole'):click(key);fits()
        assert '4/147' in txt('stats') and '1071/8192' in txt('plane')
        slide('idx',511);click('blind');slide('both',128);click('exact');click('best')
        assert '73/128' in txt('defect') and '55/64' in txt('score')
        click('disk');fits();click('geo');assert '0.990796' in txt('bill')
        click('loose');assert '0.993013' in txt('bill')
        for i,t in enumerate((255,501)):
            sel('rank',i);click('fixed');assert '−'+str(t) in txt('scales')
            click('half');assert '−1' in txt('scales')
            click('saturate');assert str(t) in txt('priceNote');fits()
        assert '5/8' in txt('erasure')
        click('last');assert '264' in txt('circuit')
        sel('correct',1);assert 'CZ' in txt('circuit') and '5/8' not in txt('erasure')
        sel('outcome',1);click('first');fits()
        assert p.locator('#wire option').count()==255
        photo("orbit");click("zeroError");assert "fixes" in txt("why")
        click("blindPlane");assert "entire" in txt("why")
        sel("mark",1);assert "62" in txt("why")
        sel("mark",2);assert "510" in txt("why");fits()
        p.locator('summary').last.click();fits()
        print(width,'passed four-row, binary, fold, site and reference, both program bounds, sign correction and spectral controls')
    b.close()
