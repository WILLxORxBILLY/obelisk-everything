"""Optional UI checks against the native Pairs receipt. Headless local Chromium."""
import json, shutil
from pathlib import Path
from playwright.sync_api import sync_playwright
here=Path(__file__).resolve().parent
j=json.loads((here/'evidence'/'Pairs.json').read_text())['payload']['result']['judgments']
with sync_playwright() as p:
    browser=p.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
    page=browser.new_page()
    errors=[]
    page.on('pageerror',lambda exc: errors.append(str(exc)))
    html=(here/'index.html').read_text()
    page.set_content(html)
    for i in range(8):
        for k in range(8):
            idx=24+3*(i*8+k)
            good=page.evaluate(f'!solve([{2*i},{2*k}],"all").bad')
            assert good==(j[idx]['mode']=='prove') and j[idx]['satisfied'],(i,k,j[idx])
    for width in [375,1100]:
        page.set_viewport_size(dict(width=width,height=860))
        page.goto("about:blank")
        page.set_content(html)
        view=page.locator('#keep')
        def verdict(ok):
            assert page.locator('#answer').inner_text()==('XY is determined' if ok else 'Still ambiguous')
            assert page.evaluate('document.documentElement.scrollWidth<=innerWidth')
        verdict(True)
        assert page.locator('tbody tr').all_inner_texts()==['a\t0\t1\t1\t0','xz\t0\t1\t0\t1']
        view.select_option('last')
        verdict(False)
        page.get_by_text('x → a → y',exact=True).first.click()
        verdict(True)
        page.get_by_text('z → xyz',exact=True).first.click()
        verdict(False)
        view.select_option('ends')
        verdict(True)
        view.select_option('later')
        verdict(False)
        page.locator('#reset').click()
        for a in ['x','xy','x']:
            page.get_by_role('button',name='+ '+a,exact=True).click()
        verdict(True)
        page.locator('#undo').click()
        verdict(False)
        page.locator('#show').click()
        assert page.locator('tbody tr').count()==16
    assert not errors,errors
    print(browser.version,'PASS 64 pair verdicts, controls at 375 and 1100 px')
    browser.close()
