"""Independent checks of the four-origin, offline Being demonstration."""
import shutil
from pathlib import Path
from itertools import product
from playwright.sync_api import sync_playwright

base=Path(__file__).resolve().parent
def birth():
    return [set(x) for x in ['ab','abc','abd','abcd']]
def label(s):
    return 0 if not s else 1+int('c' in s)+2*int('d' in s)
def simulate(w):
    states=birth()
    tapes=['1']*4
    for a in w:
        states=[x^{a} if {'a':'b','c':'d','d':'c'}[a] in x else set() for x in states]
        tapes=[t+str(int('b' in x)) for x,t in zip(states,tapes)]
    return [[name,'+'.join(sorted(x)) or '0',f'{i+1} → {label(x)}',tapes[i]]
            for i,(name,x) in enumerate(zip('pqrs',states))]

def layout(page):
    assert page.evaluate('document.documentElement.scrollWidth<=innerWidth')
    assert page.evaluate('Array.from(document.querySelectorAll("td,th")).every(c=>c.scrollWidth<=c.clientWidth)')

with sync_playwright() as pw:
    browser=pw.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
    for width in (360,1120):
        page=browser.new_page(offline=True,viewport=dict(width=width,height=1000))
        errors=[]
        page.on('pageerror',lambda e:errors.append(str(e)))
        page.set_content((base/'index.html').read_text())
        layout(page)
        assert page.locator('.card code').all_text_contents()==['00','01','10','11']
        words=[''.join(w) for n in range(7) for w in product('acd',repeat=n)]+['a'*128,'a'*128+'cda','a'*128+'dca']
        values=page.evaluate("""words=>words.map(w=>{
          start();for(const a of w)act(a);
          return Array.from(document.querySelectorAll('#results tr')).map(r=>Array.from(r.cells).map(t=>t.textContent))
        })""",words)
        for w,v in zip(words,values):
            assert v==simulate(w),w
        layout(page)
        for w in ['aa','acda','addc','adc','acd']:
            page.click('#reset')
            for a in w:page.click(f'[data-call="{a}"]')
            rows=simulate(w)
            assert page.locator('td').all_text_contents()==sum(rows,[])
            assert page.inner_text('#score').startswith(str(len({r[-1] for r in rows})))
            assert page.inner_text('#changes').startswith('4' if w=='aa' else '0')
            layout(page)
        assert not errors,errors
        print(width,'PASS.',len(words),'words on four births, including 128 positive calls, separate futures, reset, controls and layout.')
        page.close()
    browser.close()
