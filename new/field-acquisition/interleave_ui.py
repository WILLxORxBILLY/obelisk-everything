from playwright.sync_api import sync_playwright
from pathlib import Path
from interleave import bill
import shutil
with sync_playwright() as api:
    browser=api.chromium.launch(executable_path=shutil.which('chromium'),headless=True)
    page=browser.new_page()
    errors=[]
    page.on('pageerror',lambda e:errors.append(str(e)))
    page.set_content(Path('interleave.html').read_text())
    for width in (350,760,1280):
        page.set_viewport_size(dict(width=width,height=920))
        for k in (1,12,13,32,100,1000):
            page.locator('#k').fill(str(k))
            assert page.evaluate('scale()')==bill(k)['observations']
            page.locator('#blocks button').last.click()
        page.click('#high')
        page.check('#special')
        page.click('#escape')
        assert page.evaluate('draw()')==[14,15]
        page.uncheck('#special')
        assert page.evaluate('draw()')==[14,14]
        page.check('#special')
        assert page.evaluate('document.documentElement.scrollWidth<=innerWidth')
        page.click('#low')
        page.click('#alt')
        assert 'selector 1' in page.inner_text('#status')
    assert page.evaluate("""()=>{for(let q=1;q<=8191;q++){$('q').value=q;if(draw()[0]!==15)return false}
    high=true;for(w=0;w<128;w++)for(v=0;v<128;v++)if(draw()[0]===15)return false;return true}""")
    assert not errors
    browser.close()
