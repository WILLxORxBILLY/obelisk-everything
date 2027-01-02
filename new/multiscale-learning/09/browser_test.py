from playwright.sync_api import sync_playwright
from pathlib import Path
import itertools
with sync_playwright() as pw:
    b=pw.chromium.launch(executable_path='/usr/bin/chromium')
    for width in [360,768,1200]:
        p=b.new_page(viewport=dict(width=width,height=920))
        errors=[]
        p.on('pageerror',lambda e:errors.append(str(e)))
        p.set_content(Path('atlas.html').read_text())
        p.set_default_timeout(2500)
        assert not errors,errors
        assert p.evaluate('document.documentElement.scrollWidth<=innerWidth')
        def click(k):p.locator('#'+k).click()
        def check(k,v):assert v in p.locator('#'+k).inner_text(),(k,v)
        for x,y,t in itertools.product(range(2),repeat=3):
            click('reset')
            for k,v in zip('xy',[x,y]):
                if str(v) not in p.locator('#'+k).inner_text():click(k)
            click('p')
            check('read','P'+str(x*y))
            if str(t) not in p.locator('#t').inner_text():click('t')
            click('f')
            check('read',f'F{x*y}{t^(x*y)}')
            check('read','return '+str(t))
        for k in range(8):
            click('q'+str(k));check('verdict','Corrected')
            click('q'+str((k+1)%8));check('verdict','Reject');click('clean')
        click('alias');check('verdict','Alias')
        p.locator('#error').press('End');check('margin','Collision')
        click('zero');check('fiber','19 compatible')
        click('full');check('fiber','1 compatible')
        click('seed1');check('carried','1 0 1 0 1 0 1 0')
        click('seed0');check('carried','0 1 0 1 0 1 0 1')
        assert not errors,errors
        p.close()
    b.close()
print('All eight triples, each reader, double rejection, triple alias, drift and hidden inputs passed at 360, 768, 1200 px')
