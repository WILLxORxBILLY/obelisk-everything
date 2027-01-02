from pathlib import Path
from playwright.sync_api import sync_playwright
from tempfile import TemporaryDirectory
from subprocess import run
with sync_playwright() as p, TemporaryDirectory() as d:
    browser=p.chromium.launch(executable_path='/usr/bin/chromium')
    errors=[]
    for width in (390,1300):
        page=browser.new_page(viewport={'width':width,'height':960})
        page.set_default_timeout(3000)
        page.on('pageerror',lambda e:errors.append(str(e)))
        page.set_content(Path('atlas.html').read_text())
        assert not errors,errors
        def click(s):page.get_by_role('button',name=s,exact=True).click()
        def contains(k,t):assert t in page.inner_text('#'+k),page.inner_text('#'+k)
        for i in range(8):
            page.locator('nav button').nth(i).click()
            assert page.evaluate('document.body.scrollWidth<=innerWidth'),i
            if i==0:
                click('Identical tags')
                contains('verdict','Unattainable')
                click('Before the jump')
                contains('verdict','Forgetting forced')
                click('Transient trap')
                contains('verdict','Bit can persist')
                contains('verdict','0.9309493')
                page.locator('#e').fill('199')
                contains('verdict','Forgetting forced')
                click('Transient trap')
            if i==1:
                click('Left neighbor')
                contains('effect','8, 9')
                click('Right neighbor')
                contains('effect','0, 7')
                click('Middle rank')
                contains('effect','0 of 16')
                contains('weights','1.0000')
            if i==2:
                page.locator('#lg').fill('-600')
                contains('exps','4.00000')
                page.locator('#lg').fill('-300')
            if i==3:
                for j in range(13):
                    page.select_option('#box',str(j))
                    assert page.evaluate('document.body.scrollWidth<=innerWidth'),j
                    assert 'NaN' not in page.locator('#paths').inner_html()
                page.select_option('#box','1')
                contains('prices','—')
                page.select_option('#box','4')
                contains('prices','306,178')
                contains('prices','516')
            if i==4:
                for j in range(1,16):
                    page.locator('#mask').fill(str(j))
                    for b in (1,0):
                        click('Return '+str(b))
                        contains('ret','4 / 8')
                        assert page.inner_text('#ret .coords').count('→')==8
                page.locator('#mask').fill('5')
            if i==5:
                click('U chart')
                page.locator('#pn').fill('1')
                contains('miss','17')
                click('E chart')
                contains('miss','18')
                page.locator('#pn').fill('7')
                contains('miss','Mixed')
            if i==6:
                for name,passes in [('One less pair',False),('One less clean',False),('Minimum split',True)]:
                    click(name)
                    assert (float(page.locator('#chance .stat').first.inner_text()[:-1])<5)==passes
                contains('chance','106')
            if i==7:
                page.locator('#query').fill('Weighted oscillation')
                contains('target','Weighted oscillation')
                page.locator('#target button').first.click()
                assert page.inner_text('#target h2')!='Weighted oscillation'
                page.locator('#query').fill('zzzzzzzz')
                contains('filter','0 results')
            assert not errors,errors
        print(width,'threshold, cuts, exponents, contacts, leakage, bias, risk, proof navigation PASS')
    page.emulate_media(media='print')
    files=[]
    for i in range(7):
        page.evaluate(f'tab({i})')
        page.eval_on_selector('#plate',"(e,x)=>e.innerText='MASTER X    /    PLATE 0'+x",i+1)
        f=d+f'/plate{i}.pdf'
        page.pdf(path=f,width='1180px',height='958px',print_background=True,margin=dict(top='30px',bottom='20px',left='25px',right='25px'))
        files.append(f)
    run(['pdfunite',*files,'plates.pdf'],check=True)
    assert 'Pages:           7' in run(['pdfinfo','plates.pdf'],capture_output=True,text=True).stdout
    print('Seven plates PASS')
    browser.close()
