from playwright.sync_api import sync_playwright
from pathlib import Path
from itertools import product
with sync_playwright() as pw:
    b=pw.chromium.launch(executable_path='/usr/bin/chromium')
    for width in (360,768,1200):
        p=b.new_page(viewport=dict(width=width,height=940))
        errors=[]
        p.on('pageerror',lambda e:errors.append(str(e)))
        p.set_content(Path('atlas.html').read_text())
        p.set_default_timeout(2000)
        assert p.evaluate('document.documentElement.scrollWidth<=innerWidth')
        for j in range(8,16):
            p.locator('#j'+str(j)).click()
            assert p.locator('#command').inner_text().startswith('J'+str(j)+' ')
        for w in product(range(2),repeat=6):
            x,y,t,a,c,d=w
            actual=p.evaluate('(u)=>{u.forEach((n,i)=>{if(n!==bits[i])el("b"+i).click()});return el("tour").rows[0].cells[2].innerText+" "+el("live").innerText}',w)
            assert actual.startswith(f'{a}{c}{d} ') and f'{(x*y)^a}{t^c}{d}' in actual
        p.locator('#reset').click()
        for sel,txt in [('loop','below target'),('count','1 possible')]:
            p.locator('#'+sel).press('End')
            assert txt in p.locator('body').inner_text()
        assert not errors,errors
        p.close()
    b.close()
print('Offline UI passed at 360, 768, 1200 pixels, 64 input/error patterns each')
