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
        p.locator('#pulse').press('End')
        assert '134 / 134' in p.locator('#counter').inner_text()
        p.locator('#prev').click()
        p.locator('#rank').press('End')
        assert 'All cell' in p.locator('#loss').inner_text()
        p.locator('#wire').press('Home')
        assert 'meets' in p.locator('#voltage').inner_text()
        assert not errors,errors
        p.close()
    b.close()
print('UI passed at 360, 768, 1200 px')
