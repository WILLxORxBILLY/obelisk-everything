"""Standalone offline UI regression against the independently computed table."""
from pathlib import Path
import json,shutil
from playwright.sync_api import sync_playwright
here=Path(__file__).resolve().parent
data=json.loads((here/'evidence/audit.json').read_text())
with sync_playwright() as p:
    browser=p.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
    page=browser.new_page()
    errors=[]
    page.on('pageerror',lambda err:errors.append(str(err)))
    page.set_content((here/'index.html').read_text())
    assert page.evaluate('names')==data['refinement'][-1]
    for s,cols in data['steps'].items():
        for a,v in cols.items(): assert page.evaluate('p=>step(...p)',[s,a])==v
    for width in (375,1100):
        page.set_viewport_size(dict(width=width,height=860))
        page.click('#reset')
        original=page.inner_text('#rows')
        page.click('#pause')
        assert page.inner_text('#rows')==original and page.is_disabled('#opQC')
        page.click('#pause')
        for a in ('QC','CQ','QD','DE','EA'):
            page.click('#op'+a)
            assert page.evaluate('document.documentElement.scrollWidth<=innerWidth')
            if a=='CQ': assert page.evaluate("load('AQ').s")=='AQ'
        assert page.evaluate("load('AQ').denied && load('BQ').s==='BA'")
        assert page.locator('#acts button:enabled').count()==0
    assert not errors,errors
    print('PASS',browser.version,'45 state/action pairs, classes, pause, return, refusal and end at 375 and 1100px')
    browser.close()
