"""Offline functional and numeric tests for handles.html."""
from pathlib import Path
from playwright.sync_api import sync_playwright
from bank import B, V, rows, eta

with sync_playwright() as run:
    browser=run.chromium.launch(executable_path='/usr/bin/chromium',args=['--no-sandbox'])
    page=browser.new_page()
    errors=[]
    page.on('pageerror',lambda err:errors.append(str(err)))
    page.set_content(Path(__file__).with_name('handles.html').read_text())
    assert not errors,errors
    assert page.evaluate('rows')==rows
    assert page.evaluate('V.map(x=>V.map(y=>B(x,y)))')==[[B(x,y) for y in V] for x in V]
    assert page.evaluate('V.map(x=>V.map(y=>eta(x,y)))')==[[eta(x,y) for y in V] for x in V]
    for width in (1260,375):
        page.set_viewport_size({'width':width,'height':900})
        page.locator('nav button').first.click()
        for kind,p,r in [('twist','1/2','128/255'),('partial','5/8','32/85'),('moved','1/2','0'),('same','1','0'),('split','1/256','1')]:
            page.select_option('#case',kind)
            assert page.inner_text('#mean')==r
            assert page.inner_text('#overlap')==p
            assert page.locator('#grid rect').count()==255
            assert page.evaluate('document.documentElement.scrollWidth<=innerWidth')
        page.select_option('#case','twist')
        page.fill('#g','1')
        page.locator('[data-y="2"]').click()
        assert 'Reject 1' in page.inner_text('#details')
        page.fill('#g','2')
        assert 'Reject 0' in page.inner_text('#details')
        page.locator('nav button').last.click()
        for mode in ('grade','central'):
            page.select_option('#mode',mode)
            for length in (3,7,20):
                page.fill('#edges',str(length))
                page.fill('#angle','99')
                assert 'close' in page.inner_text('#status')
                page.click('#exact')
                assert 'Equality' in page.inner_text('#status')
                assert page.evaluate('document.documentElement.scrollWidth<=innerWidth')
        assert '−I' in page.inner_text('#product')
        page.click('#flip')
        assert '+I' in page.inner_text('#product')
        page.click('#flip')
    assert not errors,errors
    browser.close()
print('All 65,536 polar and signed entries, five scenarios, grade and lift cutoffs, desktop and mobile passed')
