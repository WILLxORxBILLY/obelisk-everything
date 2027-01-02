"""Cross-check the embedded simulator, narrow screen and print output."""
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
        assert page.evaluate("""() => Object.keys(M.actions).every(k=>M.cases.every(
            (s,i)=>trace(s,M.programs[k]).z.at(-1).join()==M.cases[M.actions[k][i]].join()))""")
        assert page.evaluate("""() => M.cases.filter(s=>{
            let z=trace(s,M.programs.K).z
            return z[572][1]!==z.at(-1)[1]
        }).length===24""")
        tabs=page.locator('nav button')
        def slide(id,value):
            page.eval_on_selector('#'+id,"(e,n)=>{e.value=n;e.dispatchEvent(new Event('input'))}",value)
        for i in range(5):
            tabs.nth(i).click()
            assert page.evaluate('document.body.scrollWidth<=innerWidth'),i
            if i==0:
                assert 'Correction required' in page.inner_text('#compare'),page.inner_text('#compare')
                slide('cut',1384)
                assert 'Marker 7' in page.inner_text('#cursor')
                for cmd in 'ACK':page.select_option('#cmd',cmd)
            if i==1:
                assert '2, 1, 7' in page.inner_text('#now')
                slide('mcut',3825)
                assert '2, 3, 1' in page.inner_text('#now')
                page.select_option('#right','2')
                assert 'B = 0' in page.inner_text('#witness')
                page.select_option('#right','1')
                slide('mcut',1912)
            if i==2:
                buttons=page.locator('.actions button')
                for j in (4,0):buttons.nth(j).click()
                assert 'Refuse' in page.inner_text('#public')
                buttons.nth(5).click()
                assert 'Safe · 304 / 304' in page.inner_text('#public')
                assert page.evaluate('el("word").textContent==="AKCK".repeat(4)')
            if i==3:
                assert 'Guaranteed' in page.inner_text('#d64')
                assert 'Ambiguous' in page.inner_text('#d36')
                page.fill('#noise','0')
                assert 'Guaranteed' in page.inner_text('#d36')
                page.fill('#er','10')
                page.fill('#noise','4')
                assert 'Ambiguous' in page.inner_text('#d64') # equality
                page.fill('#er','2')
            if i==4:
                page.fill('#search','prot3')
                page.locator('#list button').first.click()
                assert page.inner_text('#proof h2')=='Silent quartet'
                page.locator('.link').first.click()
                assert page.inner_text('#proof h2')!='Silent quartet'
            assert not errors,errors
        print(width,'all 1520 images, 24 sign errors, meter, public return, threshold and graph PASS')
    files=[]
    page.emulate_media(media='print')
    for i in range(4):
        tabs.nth(i).evaluate('(e)=>e.click()')
        page.eval_on_selector('#heading',"(e,x)=>e.innerText='MASTER III    /    PLATE 0'+x",i+1)
        f=d+f'/plate{i}.pdf'
        page.pdf(path=f,width='1180px',height='850px',print_background=True,margin=dict(top='36px',bottom='24px',left='26px',right='26px'))
        files.append(f)
    run(['pdfunite',*files,'plates.pdf'],check=True)
    assert 'Pages:           4' in run(['pdfinfo','plates.pdf'],capture_output=True,text=True).stdout
    print('Four plates PASS')
    browser.close()
