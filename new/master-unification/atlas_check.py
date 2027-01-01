"""Headless rendering and interaction checks. Use --pdf for the three static plates."""
from playwright.sync_api import sync_playwright
from pathlib import Path
import sys
with sync_playwright() as pw:
    browser=pw.chromium.launch(executable_path='/usr/bin/chromium',headless=True)
    errors=[]
    for width in [390,1250]:
        page=browser.new_page()
        page.on("pageerror",lambda e:errors.append(str(e)))
        page.set_viewport_size(dict(width=width,height=940))
        page.set_content(Path('atlas.html').read_text())
        assert not errors,errors
        nav=page.locator('nav button')
        assert page.locator('.value').all_text_contents()==['D = 20','D = 28']
        page.locator('#sign').uncheck()
        assert page.locator('.value').all_text_contents()==['D = 28','D = 28']
        page.locator('#sign').check()
        for i in range(4):
            nav.nth(i).click()
            assert page.evaluate('document.body.scrollWidth <= innerWidth')
            if i==1:
                for j,d in enumerate([2,6,8]):
                    page.locator('select').select_option(index=j)
                    assert page.locator('#prices strong').inner_text()==str(d)
                page.locator('select').select_option(index=1)
            if i==2:
                page.locator('#order').fill('20')
                assert '11 distinct' in page.locator('#settings').inner_text()
                page.locator('#order').fill('8')
            if i==3:
                page.locator('#search').fill('Gauss')
                assert page.locator('#list button').count()>=1
                page.locator('#search').fill('')
                page.locator('#proof button').first.click()
                assert page.locator('#proof h2').inner_text()!='Orbit and carrier theorem'
            assert not errors,errors
        print(width,'four tabs, both twists, three menus, scaling, search and edge traversal PASS')
    if '--pdf' in sys.argv:
        nav.nth(0).click()
        page.evaluate("""() => {
            document.querySelectorAll('section').forEach((s,i)=>{
                let h=document.querySelector('header').cloneNode(true)
                h.querySelector('span').textContent='Shift, sign & memory    /    Research plate 0'+(i+1)
                s.prepend(h)
            })
            document.querySelector('#why').textContent='5 of 16 assignments accept. The total dimension determines the accepting count exactly. Evaluating it is #P-complete for this circuit family.'
        }""")
        page.add_style_tag(content="""@media print{
            main>header,main>h1,main>.lead{display:none}
            section[hidden]{display:block!important}section:last-of-type{display:none!important}
            section{break-before:page}section:first-of-type{break-before:auto}main{padding:0 22px}
            header{margin-bottom:21px;padding-bottom:10px}h2{font-size:28px;margin:8px 0 12px}
            .grid{grid-template-columns:1fr 1fr;gap:20px}body{font-size:14px}
            input{display:none}figure svg{max-height:294px}
            .strip{margin:6px 0 12px}figcaption,.note{margin:8px 0 12px;font-size:13px}
            p{max-width:104ch;margin:6px 0 10px}h3{margin:5px 0}.value{font-size:32px}
        }""")
        page.pdf(path='plates.pdf',format='A4',landscape=True,print_background=True,margin=dict(top='12mm',bottom='10mm',left='10mm',right='10mm'))
    browser.close()
