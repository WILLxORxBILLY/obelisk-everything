"""Headless regression. Requires Playwright with a Chromium executable."""
from pathlib import Path
from shutil import which
from playwright.sync_api import sync_playwright
with sync_playwright() as pw:
    browser=pw.chromium.launch(executable_path=which('chromium'))
    page=browser.new_page()
    errors=[]
    page.on('pageerror',lambda e:errors.append(str(e)))
    page.set_content(Path(__file__).with_name('atlas.html').read_text())
    assert not errors,errors
    assert '19 of 20' in page.inner_text('#stat')
    assert 'gap 0.00' in page.inner_text('#rates')
    assert '1.101' in page.inner_text('#metric')
    page.click('#hide')
    assert '∞' in page.inner_text('#metric')
    page.click('#near')
    assert '∞' not in page.inner_text('#metric')
    for sel in ['#size','#ratio','#time','#taper','#theta','#order']:
        for key in ['Home','End']:
            page.press(sel,key)
            assert 'NaN' not in page.inner_text('body')
    for i in range(10):
        page.select_option('#host',index=i)
        assert page.locator('svg').count()==4
        assert not page.locator('svg').evaluate_all("xs=>xs.some(x=>/NaN|undefined|Infinity/.test(x.outerHTML))")
    for w in (360,768,1280):
        page.set_viewport_size(dict(width=w,height=900))
        assert page.evaluate('document.documentElement.scrollWidth<=innerWidth')
    assert not errors,errors
    browser.close()
    print('Atlas passed all ten host choices, extremes and three viewport widths.')
