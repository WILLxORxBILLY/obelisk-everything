"""Optional offline browser verification, run alongside port.html."""
from pathlib import Path
from playwright.sync_api import sync_playwright
from bank import actors, B, rows
from fractions import Fraction as F
from contacts import count

with sync_playwright() as p:
    browser=p.chromium.launch(executable_path='/usr/bin/chromium',args=['--no-sandbox'])
    page=browser.new_page()
    errors=[]
    page.on('pageerror',lambda e:errors.append(str(e)))
    page.set_content(Path('port.html').read_text())
    assert page.evaluate('rows')==rows
    assert page.evaluate('Q')==actors
    assert page.evaluate('Q.map(a=>Q.filter(b=>B(a,b)))')==[[b for b in actors if B(a,b)] for a in actors]
    assert page.evaluate('''() => Q.every(a=>Q.filter(b=>B(a,b)).every(b=>{
        function sign(w){let t=0,x=0;for(let g of w){t^=mul(g,x);x^=g}return t}
        return sign([a,b,a^b])!==sign([a,a^b,b])}))''')
    for width in [1260,375]:
        page.set_viewport_size({'width':width,'height':940})
        for i in range(4):
            page.locator('nav button').nth(i).click()
            assert page.evaluate('document.documentElement.scrollWidth<=innerWidth')
            if i==0:
                page.select_option('#a','128')
                page.select_option('#device',index=1)
                page.click('#fresh')
                assert '50%' in page.inner_text('#score')
                page.select_option('#device',index=0)
                assert 'PASS' in page.inner_text('#result')
            if i==1:
                assert '14.' in page.inner_text('#limit')
                page.select_option('#budget','1')
                assert '5.' in page.inner_text('#limit')
                page.select_option('#budget','4096')
            if i==2:
                for j,den in enumerate([496,495,1023]):
                    page.select_option('#field',index=j)
                    assert str(den) in page.inner_text('#cap')
            if i==3:
                for single in (False,True):
                    page.select_option('#kind',index=int(single))
                    values=page.evaluate('''() => Array.from({length:101}, (_,i)=>{
                      E('failure').value=i;contacts();return parseInt(E('completed').textContent)
                    })''')
                    assert values==[count(100,m,single,'mix',F(0)) for m in range(101)]
            assert page.evaluate('document.documentElement.scrollWidth<=innerWidth')
    browser.close()
    assert not errors,errors
    print('6720 closed pairs, three fields, 202 contact bounds, two viewport sizes passed')
