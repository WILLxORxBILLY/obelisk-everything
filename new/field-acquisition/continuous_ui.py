from pathlib import Path
from playwright.sync_api import sync_playwright
import shutil
with sync_playwright() as api:
    b=api.chromium.launch(executable_path=shutil.which('chromium'))
    p=b.new_page()
    errors=[]
    p.on('pageerror',lambda e:errors.append(str(e)))
    p.set_content(Path('continuous.html').read_text())
    for width in (350,760,1280):
        p.set_viewport_size(dict(width=width,height=920))
        for k in (1,2,6,24):
            p.locator('#k').fill(str(k))
            for i,peak in enumerate([1,k,min(k,2)]):
                p.click(['#close','#all','#zig'][i])
                assert p.evaluate('draw()')==peak
                p.locator('#cut').fill(str(2*k))
                assert '0 open' in p.inner_text('#pos')
            p.click('#close')
            if k>1:
                for i in [1,2]:p.locator('#edges button').nth(i).click()
                assert p.evaluate('draw()')==2
            assert p.evaluate('document.documentElement.scrollWidth<=innerWidth')
        for k in (1,3,100,1000):
            p.locator('#rank').fill(str(k))
            for m in (3*k+2,max(3*k+2,4*k),4*k+1):
                p.locator('#m').fill(str(m))
                assert p.evaluate('budget(false)')==(4*k+2-m)//2
    assert not errors
    b.close()
