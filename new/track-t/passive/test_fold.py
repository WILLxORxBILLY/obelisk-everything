from pathlib import Path
from shutil import which
from playwright.sync_api import sync_playwright
with sync_playwright() as pw:
    b=pw.chromium.launch(executable_path=which('chromium'))
    p=b.new_page()
    errors=[]
    p.on('pageerror',lambda e:errors.append(str(e)))
    p.set_content(Path(__file__).with_name('fold.html').read_text())
    for width in (1200,360):
        p.set_viewport_size(dict(width=width,height=900))
        p.click('#witness')
        assert '8 / 8' in p.text_content('#out')
        p.click('#slow')
        assert '7 / 8' in p.text_content('#out')
        p.click('#grid button:nth-child(3)')
        assert 'Output 0 1' in p.text_content('#out')
        p.click('#reset')
        assert '0 0 0 0 0 0 0 0' in p.text_content('#out')
        p.click('#wall')
        assert 'Deliberate error' in p.inner_text('#explain')
        assert '8 / 8' in p.text_content('#out')
        assert p.evaluate('document.body.scrollWidth<=innerWidth')
    assert not errors
    b.close()
    print('Desktop and mobile interactions passed')
