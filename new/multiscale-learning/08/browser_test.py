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
        for j in range(7):
            p.locator('#k'+str(j)).click()
            assert 'Flip K'+str(j+1) in p.locator('#status').inner_text()
            p.locator('#repair').click()
        p.locator('#three').click()
        assert 'wrong' in p.locator('#explain').inner_text()
        p.locator('#clear').click()
        p.locator('#two').click()
        assert 'Stop' in p.locator('#status').inner_text()
        for i in range(4):p.locator('#advance').click()
        assert '1 compatible' in p.locator('#trace').inner_text()
        p.locator('#orientation').press('End')
        assert '24' in p.locator('#total').inner_text()
        for i in range(14):
            p.locator('#dead').select_option(str(i))
            assert 'transition' in p.locator('#stop').inner_text()
        p.locator('#pair').click()
        p.locator('#x').uncheck()
        p.locator('#target').click()
        assert 'F11' in p.locator('#reply').inner_text()
        p.locator('#ohm').press('Home')
        assert 'Below' in p.locator('#voltage').inner_text()
        assert not errors,errors
        p.close()
    b.close()
print('UI passed at 360, 768, 1200 px')
