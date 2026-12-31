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
        assert '0.100000' in txt('loss') and '0.300000' in txt('loss')
        assert '11/2560' in txt('recTab') and '977/2048' in txt('fTab')
        assert "75 + 76" in txt("recTab") and "peaks at 80" in txt("ordering")
        sel("law",1);assert "peaks at 128" in txt("ordering")
        photo("phase");sel("law",0)
        assert '362/3125' in txt('tPrice')
        assert p.locator("#phaseGrid svg").bounding_box()["width"]>265 and p.locator("#phaseGrid rect").count()==512
        for id in ('echo','root','cost','cycle','phase','stream','wedge'):photo(id)
        sel('rank',1);sel('frame',1);sel('alias',1)
        assert '109' in txt('verdict') and 'token changed' in txt('verdict')
        slide('hit',59);assert 'Infeasible' in txt('floor')
        slide('hit',60);assert 'Feasible' in txt('floor')
        click('clean');click('expose');assert txt('loss').count('0.500000')==3
        click('eq');assert '0.600876' in txt('entropyNote')
        click('pole');assert '4/147' in txt('stats')
        sel('names',0);sel('names',1);sel('names',2);assert '1280' in txt('prices')
        click('large');assert '893/326400' in txt('recTab')
        click('full');assert '7/2560' in txt('recTab')
        slide('guess',511);click('turn');assert txt('guessV')=='0'
        click('send');assert '4/147' not in txt('stats')
        for k in (0,1,2):sel('q',k);slide('length',10)
        for j in (0,18,63,128):slide('sw',j)
        for j in (0,50,20):
            for id in ('eps','error','err','ge','we','ce'):slide(id,j)
            fits()
        p.locator("details").evaluate_all("els=>els.forEach(el=>el.open=true)")
        p.wait_for_function("Array.from(document.images).filter(x=>x.naturalWidth>100).length==10")
        fits()
        print(width,'passed all seven sections and ten offline plates')
    b.close()
