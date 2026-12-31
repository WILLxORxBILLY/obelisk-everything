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
            assert 'NaN' not in txt('wire')+txt('walk')+txt('bank')+txt('ball')+txt('clock')+txt('act')
        fits()
        for key in ('clock','root','bank','ball','walk','wire','act'):photo(key)
        assert '16' in txt('bill') and 'fails' in txt('pos')
        click('twice');sel('move',1);click('lap');assert 'entire' in txt('period')
        sel('polar',1);assert 'Returned' in txt('bill')
        for i in range(7):
            sel('policy',i);click('partner');fits()
        sel('policy',1);assert '17893/1070160' in txt('bud')
        click('fold');click('pole');assert '4/147' in txt('stats')
        click('eq');click('geo');assert '0.029798' in p.locator("#entropy").text_content()
        assert '0.993013' in txt('hcheck') and '0.990796' in txt('hcheck')
        slide('tilt',80);assert 'strict' in txt('boundary')
        click('trans');click('center');slide('beta',999);slide('gain',1000);fits()
        for i in range(4):
            sel('rep',i);click('cp');assert 'physical' in txt('pos')
        slide('sector',50);assert 'possible' in txt('weights')
        for i in range(4):
            sel('plan',i);assert '10' in txt('sensors')
            slide('tick',0);click('advance');fits()
        sel('plan',1);assert '3/256' in txt('lattice')
        assert '245' in txt('price')
        click('first');assert '119/128' in txt('fstats') and 'retained' in txt('fragile')
        click('six');assert '119/128' in txt('fstats') and 'lost' in txt('fragile')
        click('ten');slide('tol',1);assert 'Missing' in txt('fragile')
        slide('tol',0);click('tap4');slide('start',511);click('none');click('fp')
        slide('b',9);click('buy');assert '10 bits' in txt('rates')
        p.locator('summary').last.click()
        fits()
        print(width,'offline periods, seven receipts, cone, split, channels, four plans, robust fibres and action passed')
    b.close()
