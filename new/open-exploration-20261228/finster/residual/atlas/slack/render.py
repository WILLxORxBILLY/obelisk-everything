from pathlib import Path
from shutil import which
from playwright.sync_api import sync_playwright

assert __debug__
here=Path(__file__).resolve().parent
with sync_playwright() as engine:
    browser=engine.chromium.launch(executable_path=which('chromium'))
    p=browser.new_page(viewport=dict(width=1440,height=780),offline=True)
    errors=[]
    p.on('pageerror',lambda e:errors.append(str(e)))
    p.set_content((here/'index.html').read_text())
    assert not errors,errors
    p.screenshot(path=here/'slack.png',full_page=True)
    for name in ('repeated','nearplot','faceplot'):
        assert p.locator('#'+name+' g').count()==(66 if name=='nearplot' else 126)
    for v in ('middle','singular'): p.select_option('#face',v)
    for v in ('left','right','split'): p.select_option('#near',v)
    for v in ('Aligned','Opposed','Transverse'):
        p.select_option('#mode',v)
        p.select_option('#panel','0')
        p.locator('#index').evaluate('(e)=>{e.value=29;e.dispatchEvent(new Event("input"))}')
        assert 'exactly' in p.locator('#gap').inner_text()
    p.locator('#nearplot g').last.click()
    assert '≥' in p.locator('#gap').inner_text()
    p.set_viewport_size(dict(width=390,height=760))
    assert p.evaluate('document.body.scrollWidth')<=390
    assert not errors,errors
    browser.close()
print('PASS offline charts, all orientation contacts, selectors, marker click, mobile width')
