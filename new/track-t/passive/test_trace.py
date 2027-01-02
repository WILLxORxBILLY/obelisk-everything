from pathlib import Path
from shutil import which
from playwright.sync_api import sync_playwright
with sync_playwright() as pw:
    b=pw.chromium.launch(executable_path=which('chromium'))
    p=b.new_page()
    errors=[]
    p.on('pageerror',lambda e:errors.append(str(e)))
    p.set_content(Path(__file__).with_name('trace.html').read_text())
    for width in (1200,360):
        p.set_viewport_size(dict(width=width,height=900))
        p.click('#load')
        assert 'collision' in p.inner_text('#oa')
        assert '101' in p.inner_text('#ob')
        p.click('#clear')
        assert 'zero input' in p.inner_text('#ob')
        p.click('#bits button')
        assert '86' in p.inner_text('#oa') and '89' in p.inner_text('#ob')
        print(width,p.evaluate("[document.body.scrollWidth,innerWidth,...[...document.querySelectorAll('body,main,section,.mat')].map(el=>[el.tagName,el.offsetWidth,el.scrollWidth])]"))
        assert p.evaluate('document.body.scrollWidth<=innerWidth')
    assert not errors
    b.close()
    print('Both layouts passed')
