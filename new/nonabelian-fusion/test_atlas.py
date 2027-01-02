from pathlib import Path
from playwright.sync_api import sync_playwright
from random import Random
import replay as w
with sync_playwright() as api:
    browser=api.chromium.launch(executable_path='/usr/bin/chromium',args=['--no-sandbox'])
    page=browser.new_page()
    errors=[]
    page.on("pageerror",lambda e:errors.append(str(e)))
    html=Path('atlas.html').read_text()
    for width in (1280,375):
        page.goto('about:blank')
        page.set_viewport_size(dict(width=width,height=900))
        page.set_content(html)
        assert 'Index 6' in page.inner_text('#match')
        assert page.evaluate("document.documentElement.scrollWidth<=innerWidth")
        page.click('[data-r="7827"]')
        assert page.inner_text('#verdict').startswith('Feasible')
        page.click('[data-r="7828"]')
        assert page.inner_text('#verdict').startswith('Infeasible')
        page.click('#swap')
        assert '10' in page.inner_text('#one')
        page.click('#repair')
        assert ' | 0' in page.inner_text('#one')
        page.fill('#word','3 0')
        assert page.is_hidden('#out')
        page.click('#undo')
        assert not page.is_hidden('#out')
        page.click('[data-w="3 2 1 1 2 3"]')
        assert '0 exact' in page.inner_text('#leak')
        rng=Random(22)
        for n in (0,1,3,15,32,128):
            word=tuple(rng.choices(list(w.G),k=n))
            B=w.mat(word)
            vals=w.labels(B[0])
            p,l,L=w.verify(word,B,True)
            expected=list(map(w.real,vals))+[l,L,w.real(w.mul((4,0,0,0),w.mul(vals[-1],w.sub(w.I,vals[-1]))))]
            page.fill('#word',' '.join(map(str,word)))
            got=page.locator('#exact').text_content().splitlines()[1:9]
            assert len(got)==8
            assert all(line.endswith(f'{a}, {b}') for line,(a,b) in zip(got,expected))
            assert page.evaluate("document.documentElement.scrollWidth<=innerWidth")
        assert not errors,errors
    print('Atlas passes at 375 and 1280 px, including exact comparisons up to 128 letters.')
    browser.close()
