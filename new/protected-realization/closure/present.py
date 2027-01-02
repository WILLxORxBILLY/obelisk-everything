from group import *
from nine import short
from flag import order
from compiler import counts
import json
from playwright.sync_api import sync_playwright
out=Path(sys.argv[1])
def read(n):return json.loads((out/(n+'.json')).read_text())
gates=read('gates')
data=dict(rows=ROWS,order=order,g=g,short=short,nine=read('nine'),catalog=read('catalog'),
    slots={a:sum(counts(gates[str(a)]).values()) for a in A})
html=Path('explorer.in').read_text().replace('PAYLOAD',json.dumps(data,separators=(',',':')))
(out/'explorer.html').write_text(html)
with sync_playwright() as p:
    browser=p.chromium.launch(executable_path='/usr/bin/chromium',args=['--no-sandbox'])
    for w in (375,1250):
        page=browser.new_page(viewport={'width':w,'height':850})
        errors=[]
        page.on('pageerror',lambda e:errors.append(str(e)))
        page.set_content(html)
        assert page.evaluate('file.slots')==11632*7
        page.click('#flip')
        assert page.evaluate('file.word.length')==84
        for lib,a in [('nine',4),('catalog',112)]:
            page.select_option('#lib',lib)
            page.click('#single')
            assert page.evaluate('file.slots')==(11632 if a==4 else 19088)*7
            assert page.evaluate("""A.filter(a=>{$('x').value=a;trace();return $('result').textContent.includes('−1')})""")==[a]
            page.click('#near')
            assert '1 × 1 × 0' in page.locator('#result').text_content()
            assert page.evaluate('document.documentElement.scrollWidth<=innerWidth')
        page.uncheck('#flag')
        assert 'survives' in page.locator('#repair').text_content()
        page.click('#clear')
        with page.expect_download() as d:page.click('#save')
        assert json.loads(d.value.path().read_text())['word']==[]
        assert not errors
        page.close()
    browser.close()
print('offline Chromium 375 and 1250, 480 selector cases, costs, flag, complement and JSON export passed')
