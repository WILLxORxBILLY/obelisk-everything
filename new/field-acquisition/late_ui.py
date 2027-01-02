from pathlib import Path
from playwright.sync_api import sync_playwright
from late import bill
import shutil
with sync_playwright() as api:
    b=api.chromium.launch(executable_path=shutil.which('chromium'))
    p=b.new_page()
    errors=[]
    p.on('pageerror',lambda e:errors.append(str(e)))
    p.set_content(Path('late.html').read_text())
    for width in (350,760,1280):
        p.set_viewport_size(dict(width=width,height=920))
        for k in (1,9,10,100,999,1000,5000,100000,10**6,10**9,10**12):
            p.fill('#k',str(k))
            v=bill(k)
            assert p.evaluate('calc()')==v['observations']
            assert p.evaluate('stages.slice(0,-1)')==v['stages']
            p.locator('#stages button').last.click()
            assert p.evaluate('document.documentElement.scrollWidth<=innerWidth')
        p.fill('#k','2.3')
        assert p.inner_text('#err')
    for c in range(25):
        for r in (1,2):
            assert p.evaluate("([c,r])=>{$('c').value=c;$('mode').value=r;return potential()}",[c,r])<=1
    assert not errors
    b.close()
