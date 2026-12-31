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
            assert 'NaN' not in txt('path')+txt('mask')+txt('reuse')+txt('root')+txt('gauge')
        fits()
        for id in ('path','root','laws','mask','reuse','issue','gauge'):photo(id)
        assert '55/64' in txt('point') and '961/4608' in txt('lagout')
        sel('population',1);assert '112180224' in txt('alt');click('relocate');assert '0.709677' in txt('stats')
        for mode in range(5):
            sel('mode',mode)
            for k in range(7):
                slide('cut',k);slide('phase',k*85)
                assert 'undefined' not in txt('active')
            if mode in (1,3):assert '51/7168' in txt('cum2')
            if mode in (2,4):assert '0.3712323266' in txt('cum2')
        click('next');click('project');click('pole');assert '16/21' in txt('stats')
        for id in ('eq','apex','rim','cone','reset','blank','perfect','best','plotopt'):click(id)
        assert '0.007115' in txt('stats') or '0.007115' in txt('coords') or '0.007114' in txt('stats')
        for j in range(64):
            slide('panel',j);slide('actual',j*8)
            assert 'parity 1' in txt('classout')
        click('maxlag');assert '22201/73728' in txt('lagout')
        sel('reader',1);assert '0 / 512' in txt('lagout')
        click('two');assert '21155952174' in txt('intervene')
        click('common');assert 'disagree' not in txt('verdict')
        sel('bank',3);slide('F',1);assert '291' in txt('degrees')
        sel('motion',1);assert '1/588' in txt('jensen')
        sel('design',1);slide('probe',4380);assert '4381 of 4381' in txt('picked')
        sel('design',0);assert '2191' in txt('picked')
        p.locator('summary').last.click()
        fits()
        print(width,'offline paths, 64 panels, projection, equilibrium, policies, ranks and gauge passed')
    b.close()
