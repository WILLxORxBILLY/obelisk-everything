from playwright.sync_api import sync_playwright
from pathlib import Path
import shutil
with sync_playwright() as api:
    browser=api.chromium.launch(executable_path=shutil.which('chromium'),headless=True)
    page=browser.new_page()
    errors=[]
    page.on('pageerror',lambda e:errors.append(str(e)))
    page.set_content(Path('dimension.html').read_text())
    for width in (350,720,1220):
        page.set_viewport_size(dict(width=width,height=900))
        for n in (3,4,8):
            page.locator('#n').fill(str(n))
            page.select_option('#z',str((1<<n)-4))
            assert page.locator('.miss').count()==(1<<(n-1))-4
            assert page.inner_text('#cost')==('12 turns' if n==3 else '14 turns')
        for r in (3,4,12,24):
            page.locator("#rank").fill(str(r))
            for n in (r,2*r-2,2*r-1,2*r+2):
                page.locator("#axes").fill(str(n))
                assert int(page.inner_text("#sharp"))==6*r-2+2*(n>=2*r-1)
        for sensor in ('Prime','Dyadic'):
            page.select_option('#sensor',sensor)
            page.select_option('#order','Exchange')
            page.locator('#s').fill(str(page.evaluate("plans['"+sensor+"Exchange'].witness")))
            assert page.inner_text('#turns')=='22'
            page.check('#omit')
            assert page.inner_text('#restored')=='32 / 64'
            assert 'failed' in page.inner_text('#read')
            page.select_option('#order','Reverse')
            assert page.inner_text('#turns')=='20' and page.inner_text('#restored')=='64 / 64'
            page.locator('#walk button').nth(2).click()
            assert 'expected' in page.inner_text('#read')
        assert page.evaluate('document.documentElement.scrollWidth<=innerWidth')
    assert not errors,errors
    browser.close()
