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
            assert 'NaN' not in txt('contact')+txt('sweep')+txt('reuse')+txt('root')+txt('receipt')+txt('split')
        fits()
        for key in ('contact','root','sweep','reuse','receipt','split','order'):photo(key)
        assert '55/64' in txt('score') and '31634964480' in txt('gap')
        assert '33' in txt('group');sel('implementation',1);assert '32' in txt('group')
        sel('orderCase',1);assert '36/49' in txt('orderStats');sel('orderCase',2);click('periodDisk');assert '37221/50176' in txt('orderStats')
        click('free');assert 'Peak preserved' in txt('gap')
        click('all');assert 'Peak lost' in txt('gap')
        click('small')
        for j in (1,2,3,4):
            sel('fault',j)
            assert 'Hold' in txt('decision')
        sel('fault',0);slide('aa',7);slide('ii',0);sel('reply',1)
        assert '789' in txt('decision') and '27' in txt('decision')
        click('clear');assert '837' in txt('decision') and '51/7168' not in txt('score')
        click('conceal');click('both');assert '463174950' in txt('merge')
        click('best');click('locate');assert '0.007115' in txt('stats')
        click('pole');assert '4/147' in txt('stats')
        click('eq');click('ideal');click('noisyDisk');click('exact');assert '605/602112' in txt('prices')
        assert 'Maximum retained' in txt('closed')
        click('single');assert '512' in txt('recap') and 'Maximum lost' in txt('closed')
        sel('mode',1);assert 'Maximum retained' in txt('closed')
        sel('mode',0);click('half');sel('route',1);assert '1/150528' in txt('recap')
        sel('route',0);assert '23273/612799488' in txt('recap')
        slide('lag',511);slide('ii',511);slide('nnn',17)
        p.locator('summary').last.click()
        fits()
        print(width,'offline contact, four faults, private response, fold, laws, rank, closure, recoding and split passed')
    b.close()
