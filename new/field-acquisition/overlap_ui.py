from pathlib import Path
import shutil
from playwright.sync_api import sync_playwright
with sync_playwright() as api:
    browser=api.chromium.launch(executable_path=shutil.which('chromium'))
    p=browser.new_page()
    errors=[]
    p.on('pageerror',lambda e:errors.append(str(e)))
    p.set_content(Path('overlap.html').read_text())
    for width in (350,760,1280):
        p.set_viewport_size(dict(width=width,height=860))
        for j in range(7):
            p.evaluate("j=>{$('step').value=j;draw()}",j)
            assert f'working {51-2*j}' in p.inner_text('#numbers')
        p.click('#zero')
        p.click('#bit2')
        p.click('#bit5')
        assert p.evaluate('draw()')==2
        p.click('#fill')
        for x in range(64):
            k=p.evaluate("x=>{for(let i=0;i<6;i++)bits[i]=(x>>i)&1;return draw()}",x)
            assert k==(2 if (x&7) and (x>>3) else 3)
        assert p.evaluate('document.documentElement.scrollWidth<=innerWidth')
    assert not errors
    browser.close()
