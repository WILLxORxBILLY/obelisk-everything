"""Optional headless offline UI regression. Pass --capture for a review image."""
from playwright.sync_api import sync_playwright
from pathlib import Path
import sys
with sync_playwright() as pw:
    b=pw.chromium.launch(executable_path='/usr/bin/chromium')
    for width in (360,768,1200):
        page=b.new_page(viewport={'width':width,'height':920})
        errors=[]
        page.on('pageerror', lambda e: errors.append(str(e)))
        page.set_content(Path('atlas.html').read_text())
        page.set_default_timeout(2400)
        assert page.evaluate('document.documentElement.scrollWidth <= innerWidth')
        def view(id):return page.locator('#'+id).inner_text()
        assert '76 / 766' not in view('rank') and '277 / 766' in view('rank')
        if width==1200 and '--capture' in sys.argv:
            page.screenshot(path='review.png',full_page=True)
        page.locator('#depth').press('End')
        assert '766 / 766' in view('rank')
        page.select_option('#masks','2')
        assert '10 / 10' in view('rank')
        page.click('#finish')
        assert 'labels home' in view('return') and 'changed' in view('return')
        page.select_option('#cycle',index=1)
        page.click('#next')
        page.click('#prev')
        page.click('#finish')
        assert '3 / 3' in view('return') and 'changed' not in view('return')
        page.locator('#budget').press('Home')
        assert 'resist' in view('decision')
        page.locator('#budget').press('End')
        assert 'possible' in view('decision')
        assert 'sign bit 1' in view('read')
        page.select_option('#arm','weak')
        assert 'sign bit 0' in view('read')
        page.locator('#choices button').first.click()
        assert 'Target 0' in view('read')
        page.select_option('#arm','reset')
        assert 'baseline' in view('read')
        page.locator('#index').press('Home')
        assert 'Gate 1 ' in view('tap')
        assert not errors,errors
        page.close()
    b.close()
print('PASS: atlas at 360 / 768 / 1200 px')
