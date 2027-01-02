from playwright.sync_api import sync_playwright
from pathlib import Path
import nine as w
import json
hits=json.loads(Path('Boundary.receipt.json').read_text())['payload']['result']['values']['hit']
with sync_playwright() as pw:
    browser=pw.chromium.launch(executable_path='/usr/bin/chromium',args=['--no-sandbox'])
    for width in (375,1280):
        p=browser.new_page(viewport={'width':width,'height':900})
        errors=[]
        p.on('pageerror',lambda e:errors.append(str(e)))
        p.set_content(Path('nine.html').read_text())
        for i,expected in enumerate(['Pair projectors','Individual pair','undefined']):
            p.locator('[data-w]').nth(i).click()
            assert expected in p.inner_text('#explain'),(errors,p.inner_text('#out'))
            assert p.locator('#test span').count()==9
            if i==2:
                assert not p.locator('#cuts').is_visible()
            else:
                for j in range(16):
                    answer=p.evaluate('j=>{renderCuts(j);return document.getElementById("answer").textContent}',j)
                    assert ('Common point exists' in answer)==bool(hits[j])
                    if hits[j]:assert answer.endswith('dimension '+str(3-j.bit_count())+'.')
                p.click('#both')
                p.locator('[data-mask="8"]').click()
                assert p.inner_text('#answer').startswith('0111 · Common')
                p.click('#rowOnly')
                assert p.inner_text('#answer').startswith('1000 · Common')
        for tail in [(),(3,3),(3,-2,3,3,2,-3),(-3,2,2,3)*6]:
            b=w.cable((4,2,3)+tail)
            p.fill('#word',' '.join(map(str,b)))
            p.click('#run')
            assert p.locator('.value').all_text_contents()==[', '.join(map(str,w.real(x))) for x in w.measure(b)[2]]
            assert p.evaluate('document.documentElement.scrollWidth<=innerWidth')
        for text,h in [('1 2','Different endpoints'),('3 0','Check the word'),('1 '*97,'Check the word')]:
            p.fill('#word',text)
            p.click('#run')
            assert p.inner_text('#headline')==h
            assert not p.locator('#panel').is_visible()
        assert not errors,errors
        p.close()
    browser.close()
print('Nine-strand browser verification at 375 and 1280 px: inclusion, endpoint, 16 boundary masks, exact weights and input guards passed.')
