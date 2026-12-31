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
        assert p.locator('#map rect').count()==513
        assert '4/147' in txt('metrics') and 'crossing survives' in txt('verdict')
        click('failed')
        assert '-7/121' in txt('rot') and '114/121' not in txt('rotN') and '228' in txt('cells')
        photo('front')
        click('toFold');assert '4/147' not in txt('stats')
        click('eq');assert '0.600876' in txt('entropyNote')
        click('pole');assert '4/147' in txt('stats')
        photo('root')
        click('disclose');assert 'fails' in txt('verdict')
        sel('target',1);assert '0.02629' in txt('metrics'),txt('metrics')
        for i in range(13):sel('view',i)
        click('clean')
        assert 'difference 1' in txt('reply')
        click('erase');assert 'refuses' in txt('stateInfo')
        photo('trace')
        click('go');click('undo');assert 'restored' in txt('stateInfo')
        sel('arm',1);assert 'difference 0' in txt('reply')
        sel('roster',1);sel('rank',1);assert 'difference 0' in txt('reply')
        slide('phase',511);click('next');assert txt('phaseN')=='0'
        photo('public');click('unsafe');assert 'biased' in txt('safeInfo')
        click('reveal');click('apply');assert 'fails' in txt('verdict')
        click('keep');assert 'survives' in txt('verdict')
        for i in range(7):sel('held',i)
        click('lastSplit');assert 'vanish' in txt('lossN')
        click('breakSplit');assert 'failure at 4' in txt('lossN')
        photo('deadline')
        slide('lag',15);assert '0 ingress' in txt('limit')
        sel('guard',1);assert '2 / 4' in txt('history') and 'Refuse' in txt('schedules')
        click('pass');assert '240' in txt('schedules');photo('order')
        click("lastR");assert "Sign known" in txt("grows")
        sel("whichR",17);click("optR");assert "194" in txt("outR")
        assert p.locator("#orbitR circle").count()==64;photo("reuse")
        p.locator("details").evaluate_all("els=>els.forEach(el=>el.open=true)")
        p.wait_for_function("Array.from(document.images).filter(x=>x.naturalWidth>100).length==11")
        fits()
        print(width,'seven sections, 512 phases, 13 records, transport, refusal, undo, privacy, horizon, eleven offline plates')
    b.close()
