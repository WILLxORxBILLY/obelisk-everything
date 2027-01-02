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
        def txt(id):return page.locator('#'+id).inner_text()
        if width==1200 and '--capture' in sys.argv:
            page.screenshot(path='review.png',full_page=True)
        a=txt('slots')
        page.click('#swap')
        assert 'Resident 0' in txt('slots')
        page.click('#swap')
        assert a==txt('slots')
        page.locator('#z').press('Home')
        assert 'second sign' in txt('basintext')
        assert '0.1376' in txt('readtext'),(txt('readtext'),errors)
        page.click('#end')
        assert '−' in txt('readtext') or '-1.171' in txt('readtext')
        page.select_option('#trial',index=1)
        assert 'final 1.171' in txt('readtext')
        page.click('#at')
        assert 'at tap' in txt('readtext')
        page.click('#first')
        assert 'undecided' in txt('log')
        page.click('#all')
        assert '60 signs' in txt('log') and 'decision 0' in txt('log')
        page.select_option('#gate','0')
        assert '22 signs' in txt('log')
        assert '0.4652' in txt('risk')
        page.locator('#k').press('Home')
        assert '100.0000000%' in txt('risk')
        assert page.evaluate('document.documentElement.scrollWidth <= innerWidth')
        assert not errors,errors
        page.close()
    b.close()
print('PASS: interactive replay at 360 / 768 / 1200 px')
