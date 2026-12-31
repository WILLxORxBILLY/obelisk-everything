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
        assert '0.371785321' in txt('comparison') and '0.157812522' in txt('design')
        assert '1281' in txt('layers')
        assert p.locator('#dots rect').count()==512
        assert "86" in txt("parityTab") and "64" in txt("parityTab")
        slide("corr",100);assert "fails" in txt("parityNote");slide("corr",0)
        for k in ('front','root','packet','cut','read','moment','lags'):photo(k)
        click('showFront');assert '4/147' not in txt('stats')
        click('eq');assert '0.600876' in txt('entropyNote')
        click('pole');assert '4/147' in txt('stats')
        click('pure');assert '0.183806509' in txt('design')
        click('mix');assert '1537' in txt('layers') and '0.371787698' in txt('comparison')
        photo('route');click('split');assert '0.371788644' in txt('comparison')
        sel('which',2);slide('phase',511);click('next');assert txt('phaseN')=='0'
        sel('binding',1);assert 'Infeasible' in txt('layers')
        click('rat');assert '0.041742431' in txt('design')
        click('joint');slide('payload',3);assert '3843' in txt('layers')
        click('condBest');assert txt('pairN')=='100 / 100';click('sumBest')
        assert txt('pairN')=='76 / 92'
        sel('width',1);assert 'Impossible' in txt('cutVals')
        sel('width',2);click('sendCut');sel('alternative',0);assert '0.114271815' in txt('lateTab')
        for n in (1,2):sel('alternative',n)
        click('momentRat');assert '1.400000000' in txt('mTable')
        click('momentBest');assert '1.799976827' in txt('mTable')
        for n in (0,1):
            sel('signal',n);click('last');assert 'Complementary pair' in txt('lagNote')
            click('gone');assert 'Orthogonality' in txt('lagNote')
        p.locator("details").evaluate_all("els=>els.forEach(el=>el.open=true)")
        p.wait_for_function("Array.from(document.images).filter(x=>x.naturalWidth>100).length==10")
        assert p.locator('#scatter circle').count()==112
        fits()
        print(width,'eight sections, geometry and memory values, 512 cells, 112 pairs, ten embedded plates')
    b.close()
