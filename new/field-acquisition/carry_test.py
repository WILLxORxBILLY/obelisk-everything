import shutil
from pathlib import Path
from playwright.sync_api import sync_playwright
with sync_playwright() as p:
    b=p.chromium.launch(executable_path=shutil.which('chromium'),headless=True)
    page=b.new_page()
    errors=[]
    page.on('pageerror',lambda e:errors.append(str(e)))
    page.set_content(Path('carry.html').read_text())
    for width in (360,720,1250):
        page.set_viewport_size(dict(width=width,height=900))
        for i in ('0','1'):
            page.select_option('#b',i)
            page.click('#example')
            assert 'restored state (0, 1)' in page.inner_text('#result')
            assert page.evaluate('document.documentElement.scrollWidth<=innerWidth')
    assert page.evaluate('plans.every(p=>arr(64).every(s=>arr(p.turns+1).every(i=>run(p,s,i-1,false))))')
    assert not errors,errors
    b.close()
