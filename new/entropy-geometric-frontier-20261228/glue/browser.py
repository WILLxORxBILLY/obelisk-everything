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
            assert 'NaN' not in txt('merge')+txt('panel')+txt('gauge')+txt('root')
        fits()
        for id in ('merge','root','rank','gauge','panel','acquire'):photo(id)
        click('count');assert '4380 / 4380' in txt('out') and '4/147' in txt('stats')
        click('unequal');click('bad');assert 'Fail' in txt('bill')
        click('pull');click('unite');click('old')
        click('eq');assert '0.600876' in txt('entropyNote')
        click('rim');click('cone');click('apex');slide('depth',195);slide('share',225);slide('az',209)
        before=p.locator('#space1').inner_html()
        el=p.locator('#space2');el.scroll_into_view_if_needed();r=el.bounding_box()
        x,y=r['x']+90,r['y']+95
        p.mouse.move(x,y);p.mouse.down();p.mouse.move(x+76,y-11,steps=3);p.mouse.up()
        assert before!=p.locator('#space1').inner_html()
        click('reset');click('pole')
        sel('bank',3);slide('F',1);assert '291 free' in txt('degrees')
        sel('fair',1);slide('F',285);assert '0 free' in txt('degrees')
        for k in range(9):
            slide('att',k)
            if k:
                click('second');assert '294.0000000' in txt('answer')
            sel('choice',k);click('six');click('mix');click('plus');click('extra');fits()
        click('zero');click('best');assert '512' in txt('sig')
        for k in range(3):sel('contact',k)
        assert p.evaluate("""M.every((m,k)=>{
          let z=0,f=null,t=0,h=0,a=setting(k,0).U;
          for(let j=0;j<4380;j++){let b=measure(k,j).loss;if(b.n===0n)z++;else if(f===null)f=j}
          for(let j=0;j<4382;j++){
           let u=setting(k,j);
           if(j<4381&&u.gap.n===0n)t++;
           if(u.U.sub(a).n===0n)h++;
          }
          return z===C.trials[k][0]&&f===C.trials[k][2]&&t===P.trials[k][0]&&h===P.trials[k][1]
        })""")
        for el in p.locator('#plates details').all():
            el.locator('summary').click();fits()
        assert p.evaluate("document.images.length===8&&Array.from(document.images).every(i=>i.complete&&i.naturalWidth>0)")
        fits();print(width,'offline | 39420 merges, 39438 chart settings, 8 gauge alternatives, camera, graphs and 8 plates passed')
        p.close()
    b.close()
