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
        assert '16465/32568' in txt('cross')
        photo('wire');photo('monitor')
        assert 'U = 1' in txt('statCut')
        slide('cut',7);assert 'U = 0' in txt('statCut')
        slide('cut',6);sel('law',0);sel('service',2)
        assert '42671/42840' in txt('statCut')
        sel('service',0);click('toCut');assert '16/21' in txt('stats');sel('law',6)
        slide('phase',511);click('inspect');photo('gate')
        sel('drift',3);assert 'both fail' in txt('meter')
        sel('word',43);sel('ini',1);sel('err',1)
        sel('layout',1);slide('budget',0);click('clear');assert '16 possible' in txt('loss')
        slide('extra',40);click('min');sel('query',66);assert '1 possible' in txt('loss')
        click('edge8');slide('budget',2);photo('graph')
        sel('who',8);assert 'ambiguous' in txt('symptoms')
        sel('mode',1);assert 'ambiguous' in txt('symptoms')
        sel('mode',2);assert 'Unique' in txt('symptoms')
        sel('mode',3);photo('faults')
        assert '24 classes' in txt('diagnose')
        for bank in [0,1]:
            sel('layout',bank)
            for i in range(12):
                sel('who',i);assert 'Unique' in txt('symptoms')
        sel('law',1);sel('fold',1);assert '30/31' in txt('cross')
        sel('view',0);assert 'crossing retained' in txt('cross')
        click('load');assert '16/21' in txt('stats')
        click('eq');assert '0.600876' in txt('entropyNote');photo('root')
        sel('law',2);assert '1/2' in txt('cross')
        sel('law',3);sel('view',1);assert '323/696' in txt('cross')
        click('sixteen');assert '120873/121856' in txt('cross')
        click('safe');assert 'crossing retained' in txt('cross')
        click('rotor');assert '3.000000' in txt('whole')
        for i in range(10):
            sel('law',i)
        photo('rule');sel('menu',1);slide('n',365);slide('laps',512)
        assert '119489' in txt('learned')
        assert '136' in txt('deal') and '150' in txt('deal')
        photo('bill');slide('cost',2816);assert '1.000000' in txt('deal')
        assert p.locator('details').count()==12
        p.locator('summary').last.click()
        assert p.evaluate('Array.from(document.images).every(i=>i.naturalWidth>0)')
        assert p.evaluate("document.documentElement.scrollWidth")<=width
        assert not errs,errs
        print('Offline',width,'phase attachment, 3D fold, signed gate, panels, diagnosis, feedback, tariff and plates verified')
        p.close()
    b.close()
