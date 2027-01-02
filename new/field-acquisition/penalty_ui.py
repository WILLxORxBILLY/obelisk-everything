from playwright.sync_api import sync_playwright
from pathlib import Path
from penalty import price
import shutil
with sync_playwright() as api:
    browser=api.chromium.launch(executable_path=shutil.which('chromium'),headless=True)
    page=browser.new_page()
    errors=[]
    page.on('pageerror',lambda e:errors.append(str(e)))
    page.set_content(Path('penalty.html').read_text())
    for width in (350,730,1280):
        page.set_viewport_size(dict(width=width,height=970))
        for k,t in [(1,1),(8,8),(22,7),(32,32)]:
            page.locator('#k').fill(str(k))
            page.locator('#t').fill(str(t))
            for n in (k+t+1,2*k+2,2*k+t+1,2*k+t+4):
                page.locator('#n').fill(str(n))
                assert int(page.inner_text('#cost'))==price(k,t,n)
            page.locator('#bars button').first.click()
            assert page.inner_text('#gain')=='0'
            assert page.evaluate('document.documentElement.scrollWidth<=innerWidth')
        for name in page.evaluate('Object.keys(plans)'):
            page.select_option('#which',name)
            page.uncheck('#omit')
            a,b=map(int,page.inner_text('#restored').split('/'))
            assert a==b
            page.locator('#walk button').nth(1).click()
            assert 'expected' in page.inner_text('#read')
            if page.is_enabled('#omit'):
                page.check('#omit')
                assert int(page.inner_text('#restored').split('/')[0])==b//2
    assert not errors,errors
    browser.close()
