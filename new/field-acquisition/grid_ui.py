from playwright.sync_api import sync_playwright
from pathlib import Path
from grid import bill
import shutil
with sync_playwright() as api:
    browser=api.chromium.launch(executable_path=shutil.which('chromium'),headless=True)
    p=browser.new_page()
    errors=[]
    p.on('pageerror',lambda e:errors.append(str(e)))
    p.set_content(Path('grid.html').read_text())
    for width in (350,760,1280):
        p.set_viewport_size(dict(width=width,height=900))
        for k in [1,9,10,13,100,500,1000000]:
            p.fill('#k',str(k))
            assert p.evaluate('calc()')==bill(k)['observations']
            p.locator('#blocks button').last.click()
            assert p.evaluate('document.documentElement.scrollWidth<=innerWidth')
        p.fill('#k','0')
        assert p.inner_text('#msg')
    assert p.evaluate("""()=>{for(let m=0;m<128;m++){
    $('u').checked=m&1;document.querySelectorAll('#bits input').forEach((e,i)=>e.checked=(m>>(i+1))&1)
    if(test()%2!=(m&1))return false}return true}""")
    assert not errors
    browser.close()
