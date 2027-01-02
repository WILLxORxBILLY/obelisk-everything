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
        def view():
            return page.locator('#codes').inner_text()
        prev=view()
        assert 'p = 0' in prev
        if width==1200 and '--capture' in sys.argv:
            page.screenshot(path='review.png',full_page=True)
        page.click('[data-turn="3"]')
        assert "p = 0" in view()
        page.click('#undo')
        page.click('[data-turn="1"]')
        assert view()!=prev
        page.click("#undo")
        assert view()==prev
        page.click("#zero")
        page.click('[data-turn="3"]')
        assert "p = 1" in view()
        page.click("#collision")
        assert view()==prev
        for i in range(6):
            page.click('#next')
        assert view()==prev
        page.select_option('#context','1')
        assert '-0.1155' in page.locator('#signal').inner_text()
        page.select_option('#control',index=2)
        assert '-0.1155' not in page.locator('#signal').inner_text()
        page.select_option('#connection','1')
        assert 'Error 0.0000' in page.locator('#error').inner_text()
        page.locator('#bits').press('End')
        assert 'MSE 0.0000' in page.locator('#loss').inner_text()
        page.locator('#scale').press('Home')
        assert '0.0350' in page.locator('#units').inner_text()
        page.click('#zero')
        page.click('[data-pos="0"]')
        assert 'p = 0' in view() and view()!=prev
        assert not errors,errors
        page.close()
        print(width,'pass')
    b.close()
