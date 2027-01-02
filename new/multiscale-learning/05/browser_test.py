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
        assert 'r 0' in txt('status'),(txt('status'),errors)
        page.click('#n')
        assert 'n 1' in txt('status') and 'd blank' in txt('status')
        page.click('#d')
        assert 'd 1' in txt('status') and 'r blank' in txt('status')
        page.select_option('#word','7')
        page.click('#r')
        assert 'r 1' in txt('status')
        for j in range(3):
            page.select_option('#selected',str(j))
            page.click('#clear')
            assert 'blank' in txt('erased')
            page.click('#restore')
            assert 'blank' not in txt('erased')
        assert 'Stalled' in txt('forced')
        page.select_option('#design','hub')
        assert 'Complete' in txt('forced') and '186' in txt('forced')
        page.locator('#inputs button').first.click()
        page.locator('#row').press('Home')
        assert '0000' in txt('forced')
        page.click('#reset')
        assert 'Stalled' in txt('forced')
        page.select_option('#design','wide')
        assert '516' in txt('forced') and 'Complete' in txt('forced')
        page.locator('#moment').press('Home')
        assert 'Before' in txt('read')
        page.select_option('#command','7')
        page.locator('#moment').press('End')
        assert 'answer 0' in txt('read')
        assert page.evaluate('document.documentElement.scrollWidth <= innerWidth')
        assert not errors, errors
        page.close()
    b.close()
    print('PASS local charge atlas 360, 768, 1200')
