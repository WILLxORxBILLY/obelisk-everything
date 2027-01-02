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
                click('Transient trap')
                contains('one','6 + 6')
                click('Perfect score')
                contains('one','8 + 8')
                page.locator('#es').fill('250')
                contains('one','Impossible')
                click('Exact crossing')
                contains('one','0.9375000')
            if i==1:
                for j,n in enumerate([14,42,29,15,1]):
                    page.locator('#lv').fill(str(j))
                    assert page.locator('#plot2 circle').count()==n
                contains('two','Forced')
                click('One step short')
                contains('two','Still open')
            if i==2:
                for j in range(page.locator('#chosen option').count()):
                    page.select_option('#chosen',str(j))
                    assert page.evaluate('document.body.scrollWidth<=innerWidth')
                    assert 'NaN' not in page.inner_text('#three')
                page.select_option('#chosen',label='tie')
                contains('three','1.03476e-50')
            if i==3:
                for k in 'UE':
                    click(k+' chart')
                    page.locator('#grd').fill('1')
                    contains('four','No frame')
                    page.locator('#grd').fill('0')
                    contains('four','Every frame')
                    click('First twin')
                    contains('four','15/127')
            if i==4:
                click('Ten signs')
                contains('five','910')
                click('Six signs')
                contains('five','57')
                click('Seven signs')
                contains('five','113')
            if i==5:
                click('Sharp attack')
                contains('six','100.0000%')
                click('Always deliver')
                contains('six','0.0000%')
                click('95% service')
                contains('six','0.0470%')
            if i==6:
                click('Clamp the wire')
                contains('seven','1 / 256')
                click('Delayed actor')
                contains('seven','1 / 4')
            if i==7:
                page.locator('#query').fill('The whole-run risk')
                contains('target','The whole-run risk')
                page.locator('#target button').first.click()
                assert page.inner_text('#target h2')!='The whole-run risk'
                page.locator('#query').fill('zzzzzzzz')
                contains('filter','0 results')
            assert not errors,errors
        print(width,'crossing, rank growth, budgets, frames, joint risk, selection, latch, proof navigation PASS')
    page.emulate_media(media='print')
    files=[]
    for i in range(7):
        page.evaluate(f'tab({i})')
        page.eval_on_selector('#plate',"(e,x)=>e.innerText='MASTER XI    /    PLATE 0'+x",i+1)
        f=d+f'/plate{i}.pdf'
        page.pdf(path=f,width='1180px',height='958px',print_background=True,margin=dict(top='30px',bottom='20px',left='25px',right='25px'))
        files.append(f)
    run(['pdfunite',*files,'plates.pdf'],check=True)
    assert 'Pages:           7' in run(['pdfinfo','plates.pdf'],capture_output=True,text=True).stdout
    print('Seven plates PASS')
    browser.close()
