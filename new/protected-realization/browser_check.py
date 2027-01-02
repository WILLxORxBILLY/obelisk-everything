from playwright.sync_api import sync_playwright
from pathlib import Path
import sys
from bank import A,P
with sync_playwright() as p:
    browser=p.chromium.launch(executable_path='/usr/bin/chromium',args=['--no-sandbox'])
    for w in (375,1240):
        page=browser.new_page(viewport={'width':w,'height':900})
        errors=[]
        page.on('pageerror',lambda e:errors.append(str(e)))
        page.set_content(Path(sys.argv[1]).read_text())
        assert page.locator('#a option').count()==120
        assert page.evaluate('document.documentElement.scrollWidth <= innerWidth')
        for a in [1,7,128,A[-1]]:
            page.select_option('#a',str(a))
            for m in range(1,9):
                page.select_option('#m',str(m))
                g=2
                for _ in range(m):g=P(a,g)
                assert page.locator('#tape').text_content()==f'{g&255:08b}{g>>8}'
        page.select_option('#l','6')
        page.check('#o')
        assert page.locator('.val').first.text_content()==f'{129*7**6:,}'
        page.click('#pair')
        assert 'logical X' in page.locator('#response').text_content()
        for x in range(1,8):
            page.click('#clear')
            page.click(f'#f{x}')
            assert 'restored' in page.locator('#response').text_content()
        assert page.evaluate('document.documentElement.scrollWidth <= innerWidth')
        assert not errors
        print('Chromium',browser.version,'width',w,'PASS')
        page.close()
    browser.close()
