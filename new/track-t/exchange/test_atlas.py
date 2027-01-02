"""Offline DOM regression, including independent matrix-exponential references."""
from pathlib import Path
from shutil import which
from playwright.sync_api import sync_playwright
import json
here=Path(__file__).parent
cases=json.loads((here/'switch_inputs.json').read_text())['readings']
with sync_playwright() as pw:
    browser=pw.chromium.launch(executable_path=which('chromium'))
    page=browser.new_page()
    errors=[]
    page.on('pageerror',lambda e:errors.append(str(e)))
    page.set_content((here/'atlas.html').read_text())
    assert not errors,errors
    read=page.inner_text
    assert '0.1896545246' in read('#rank') and '7,965' in read('#noise')
    for sel in ('#ratio','#strength','#spacing'):
        for key in ['Home','End']:
            page.press(sel,key)
            assert 'NaN' not in read('body')
            assert 'NaN' not in page.inner_html('section')
    for mode,value in [('stay','0.0000000'),('zero','-0.0035911'),('four','0.0232040')]:
        page.click('#'+mode)
        assert value in read('#contrast')
    page.click('#cert');page.click('#grid')
    assert '0.1896545246' in read('#rank') and '7,965' in read('#noise')
    for i,(p,q,c,*abc) in enumerate(cases):
        page.locator('#codes button').nth(i).click()
        assert f'p = {p}' in read('#passive') and f'q = {q}' in read('#passive')
        assert format(7-i,'03b')==read('.twin')
        page.click('#reveal')
        assert read('#repair').endswith(''.join(map(str,abc))) and f'Release {c}' in read('#repair')
    for width in (360,768,1280):
        page.set_viewport_size(dict(width=width,height=960))
        assert page.evaluate('document.documentElement.scrollWidth<=innerWidth')
    assert not errors,errors
    browser.close()
print('Exchange atlas passed three widths, two reference contrasts, eight native cases and controls')
