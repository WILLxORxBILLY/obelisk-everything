"""Optional browser verification against the independent complete orbits."""
from pathlib import Path
import json,shutil
from playwright.sync_api import sync_playwright
here=Path(__file__).resolve().parent
data=json.loads((here/'evidence/policies.json').read_text())
with sync_playwright() as p:
    browser=p.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
    page=browser.new_page()
    page.set_content((here/'index.html').read_text())
    for width in (375,1120):
        page.set_viewport_size(dict(width=width,height=850))
        for key,x in data['peers'].items():
            page.select_option('#off',key[0])
            page.select_option('#on',key[1])
            a=page.evaluate('k=>audit(k)',key)
            assert (not a.get('bad'))==x['prior_from_tail'],(key,a,x)
            assert a['all']==x['future_from_tape']
            assert [''.join(map(str,t)) for t in a['rows']]==x['tape_through_repeat']
            page.click('#toggle')
            assert page.evaluate('document.documentElement.scrollWidth<=innerWidth')
            page.click('#toggle')
        assert page.locator('tbody tr').count()==6
    print('PASS',browser.version,'9 policies × 6 origins, mobile and desktop')
    browser.close()
