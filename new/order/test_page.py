"""Test offline controls and all 36 witness pairs against the independent audit."""
from pathlib import Path
from playwright.sync_api import sync_playwright
import json,sys,shutil

base=Path(__file__).resolve().parent
info=json.loads((base/'evidence/audit.json').read_text())['4']['example']
expected=[''.join(map(str,v['answers'])) for v in info['eight']]+['—']
with sync_playwright() as pw:
    browser=pw.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
    for width in [360,1120]:
        errors=[]
        p=browser.new_page(offline=True,viewport=dict(width=width,height=1000))
        p.on('pageerror',lambda e:errors.append(str(e)))
        p.set_default_timeout(3000)
        p.set_content((base/'index.html').read_text())
        if len(sys.argv)>1:
            p.screenshot(path=str(Path(sys.argv[1])/f'order-{width}.png'),full_page=True)
        assert p.locator('#history strong').all_text_contents()==expected
        for k in (1,2,5,8):
            p.click(f'#pool [value="{k}"]')
            assert p.inner_text('#passive').endswith(str(int(k==8)))
            assert (p.inner_text('#active')=='No nonzero profile')==(k==8)
        seen=set()
        for i in range(36):
            m,n=sorted([int(p.input_value('#left')),int(p.input_value('#right'))])
            assert m!=n
            seen.add((m,n))
            row=p.locator('tbody tr').all_text_contents()
            assert row[2].split('final')[1]==row[3].split('final')[1]
            text=p.inner_text('#answer')
            assert '1 versus 0' in text or '0 versus 1' in text
            assert p.evaluate('document.documentElement.scrollWidth <= innerWidth')
            p.locator('#next').evaluate('(b)=>b.click()')
        assert len(seen)==36
        p.select_option('#left','13')
        p.select_option('#right','9')
        assert p.input_value('#right')=='9' and p.input_value('#left')=='13'
        p.click('#history button[value="8"]')
        assert p.input_value('#right')=='8'
        assert not errors,errors
        print(width,'PASS. Four marks, eight codes and all 36 collisions.')
        p.close()
    browser.close()
