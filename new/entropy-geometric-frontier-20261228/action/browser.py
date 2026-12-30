from pathlib import Path
import os
from playwright.sync_api import sync_playwright
root=Path(__file__).resolve().parent/'atlas'
with sync_playwright() as api:
    b=api.chromium.launch(executable_path=os.getenv('CHROMIUM','/usr/bin/chromium'),headless=True,args=['--no-sandbox'])
    print('Chromium',b.version)
    for width in (1260,375):
        p=b.new_page(viewport={'width':width,'height':920},offline=True)
        p.set_default_timeout(4500)
        errs=[]
        p.on("pageerror",lambda err:errs.append(str(err)))
        p.on('request',lambda r:errs.append(r.url[:40]))
        p.set_content((root/"Atlas.html").read_text())
        def sel(id,k):p.select_option('#'+id,index=k)
        def txt(id):return p.locator('#'+id).inner_text()
        def photo(id):
            if 'PROOFS' in os.environ:
                p.locator('#'+id).screenshot(path=Path(os.environ['PROOFS'])/f'{id}-{width}.png')
        def fits():
            assert p.evaluate("document.documentElement.scrollWidth<=innerWidth")
        assert not errs,errs
        def slide(id,n):
            p.locator('#'+id).evaluate("(e,n)=>{e.value=n;e.dispatchEvent(new Event('input'))}",n)
        def click(id):p.locator('#'+id).click()
        for id in ('geometry','defect','historyTest','motion','memory','context'):photo(id)
        fits()
        assert '4/147' in txt('coords')
        photo('ports')
        assert '6/7' in txt('legal')
        click('same');assert 'rejected' in txt('legal')
        click('edge');assert 'r² = 1' in txt('legal')
        slide('alpha',220);click('source')
        for i in range(1,33):
            slide('portsN',i)
            assert txt('classCost').startswith(str(i*2)+' distinct') and '6/7' in txt('legal')
        fits()
        click('eq');assert '0.600876' in txt('ent')
        click('bottom');assert 'pole' in txt('explain')
        click('apex');click('rim');slide('dn',740);slide('un',400);slide('theta',215)
        for i in range(4):
            sel('obs',i)
            assert ('condition holds' in txt('signed'))==(i==1)
            slide('rot',12);click('turn');assert txt('tn')=='0'
            sel('row',0);fits()
        click('identity');assert '126 spellings' in txt('trace') and '5 classes' in txt('trace')
        p.locator('#words button').first.click()
        assert 'Different endpoints' in txt('trace')
        click('ab')
        assert '129 / 127' in txt('prog') and '128 / 128' in txt('prog')
        assert '4 bits' in txt('limits')
        sel('address',7);slide('q',511);click('plain');assert '5 bits' in txt('limits')
        assert 'Prescribed · 128' in txt('cross')
        click('test4');assert txt('limits').count('0 bits')==2
        click('test1');click('all');fits();click('one');slide('lag',511)
        for i in range(10):
            sel('p',i)
            assert ('residual 0' in txt('cross'))==(i<=5)
        assert 'Optimized · 256' in txt('cross')
        sel('p',7);assert '1.104579' in txt('cross')
        for i in range(4):
            sel('label',i)
            for j in (0,1):
                sel('swap',j);assert ('2^'+str(525-j)) in txt('menu')
                slide('mask',127);fits()
        assert p.evaluate("""keys.every(k=>D.m[k].every(({v,lift,rank,menu})=>{
          let Q=D.d[k],P=Q.map(x=>Q.indexOf(x^v))
          return lift===(rank.at(-1)===265) && D.d.powers.every(({p})=>menu.includes(p)===P.every((x,i)=>x%p===P[i%p]%p))
        }))""")
        for el in p.locator('section details').all():
            el.locator('summary').click()
            fits()
        assert p.evaluate("document.images.length===8&&Array.from(document.images).every(i=>i.complete&&i.naturalWidth>0)")
        p.locator('#history summary').click()
        old=p.frame_locator('#mount')
        old.locator('#mate').click()
        assert '414' in old.locator('#raw').inner_text()
        fits()
        assert not errs,errs
        print(width,'offline | geometry, plane, histories, 512 menus, conditional cells, spectrum, plates and Report 24 passed')
        p.close()
    b.close()
