"""Exercise local, static HTML offline. No web or authenticated browser."""
from pathlib import Path
from playwright.sync_api import sync_playwright
import csv, shutil
with sync_playwright() as pw:
    browser=pw.chromium.launch(executable_path=shutil.which('chromium'))
    print('Chromium',browser.version)
    rows=list(csv.DictReader(open('evidence/k3.csv')))
    for width,height in ((1220,860),(390,844)):
        page=browser.new_page(viewport={'width':width,'height':height},offline=True)
        errors=[]
        page.on('pageerror',lambda exc:errors.append(str(exc)))
        page.set_content(Path('index.html').read_text())
        def get(sel):return page.locator(sel)
        def click(sel):get(sel).click()
        def snap(n):
            assert page.evaluate('document.documentElement.scrollWidth')==width
            assert not errors,errors
            page.mouse.move(2,2)
            page.screenshot(path=f'evidence/view{n}-{width}.png',full_page=True)
        snap(2)
        for i in range(51):
            page.eval_on_selector('#bias','(e,v)=>{e.value=v;e.dispatchEvent(new Event("input"))}',str((i-25)/25))
            assert get('.bar').all_text_contents()==['25%']*12
            assert get('#possible').inner_text()==('4 / 8' if i in (0,50) else '8 / 8')
            if i in (0,25,50):assert get('#jointH').inner_text()==('3.000 bits' if i==25 else '2.000 bits')
        click('[data-tab="1"]')
        snap(1)
        for edge in ['any','0','1']:
            click(f'#edge [data-v="{edge}"]')
            for a in ['any','a','b']:
                click(f'#anchor [data-v="{a}"]')
                assert get('.duo.yes').count()==2**((edge=='any')+(a=='any'))
                if edge!='any' and a!='any':
                    assert get('#right').inner_text()=='ab'['ab'.index(a)^int(edge)]
        click('[data-tab="3"]')
        assert page.evaluate('lists')==[[int(row[w]) for row in rows] for w in ('plus','minus')]
        for r in range(1,8):
            click(f'#steps [data-v="{r}"]')
            for sel,w in [('#totalA','plus'),('#totalB','minus')]:
                assert get(sel).inner_text()==f'{sum(int(row[w])**r for row in rows):,}'
            assert get('#diff').inner_text()==('0' if r<7 else '645,120')
        snap(3)
        print(width,'3 tabs, 9 anchor conditions, 51 weights, 7 powers and both population lists passed, no page errors')
        page.close()
    browser.close()
