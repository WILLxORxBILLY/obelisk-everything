"""Interaction, narrow-screen and vector print tests. Outputs four PDF plates."""
from pathlib import Path
from playwright.sync_api import sync_playwright
from tempfile import TemporaryDirectory
from subprocess import run
with sync_playwright() as p, TemporaryDirectory() as d:
    browser=p.chromium.launch(executable_path='/usr/bin/chromium')
    errors=[]
    for width in [390,1300]:
        page=browser.new_page(viewport={'width':width,'height':920})
        page.on('pageerror',lambda e:errors.append(str(e)))
        page.set_content(Path('atlas.html').read_text())
        assert not errors,errors
        tabs=page.locator('nav button')
        for i in range(5):
            tabs.nth(i).click()
            assert page.evaluate('document.body.scrollWidth<=innerWidth'),i
            if i==0:
                assert page.locator('#contrast strong').inner_text()=='9'
                page.select_option('#pair','0')
                assert page.locator('#contrast strong').inner_text()=='1'
                page.select_option('#pair','5')
                page.fill('#n','50')
                assert '1,125,899,906,842,622' in page.inner_text('#costs')
                page.fill('#n','8')
            if i==1:
                for j,x in enumerate([8,20,68,120,255]):
                    page.select_option('#depth',index=j)
                    page.locator('#tiles button').nth(6).click()
                    assert '/ '+str(x) in page.inner_text('#metric')
                page.select_option('#depth',index=3)
            if i==2:
                for x in ['1','2','34','7']:
                    page.select_option('#grade',x)
                    for s in range(2):
                        r=page.locator('#order .price').all_text_contents()
                        assert len(set(r))==2
                        page.click('#sheet')
                page.select_option('#grade','1')
                page.check('#inside')
                page.uncheck('#inside')
            if i==3:
                for j,v in [(0,120),(1,425)]:
                    page.select_option('#service',index=j)
                    assert str(v) in page.inner_text('#champ')
            if i==4:
                page.fill('#search','seventeen')
                assert page.locator('#list button').count()
                page.fill('#search','')
                page.locator('.edge').first.click()
                assert page.inner_text('#proof h2')!='Universal menu'
            assert not errors,errors
        print(width,'five tabs, paired contacts, 50-bit price, all depths, orientation, both spectra and graph PASS')
    files=[]
    page.emulate_media(media='print')
    for i in range(4):
        tabs.nth(i).evaluate('(e)=>e.click()')
        page.eval_on_selector('#plate',"(e,x)=>e.innerText='RECORDED CONTACT    /    PLATE 0'+x",i+1)
        f=d+f'/plate{i}.pdf'
        page.pdf(path=f,width='1180px',height='865px',print_background=True,margin=dict(top='36px',bottom='24px',left='26px',right='26px'))
        files.append(f)
    run(['pdfunite',*files,'plates.pdf'],check=True)
    assert 'Pages:           4' in run(['pdfinfo','plates.pdf'],capture_output=True,text=True).stdout
    print('Four plates PASS')
    browser.close()
