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
                contains('scores','7 / 8')
                click('Repeat the same axis')
                contains('scores','8 / 8')
                page.select_option('#chart','1')
                contains('scores','Collision')
                click('Matched ports')
                contains('scores','7 / 8')
                page.select_option('#chart','0')
            if i==1:
                click('Shared sign')
                contains('defect','1.0000')
                contains('defect','0.0000')
                click('Dephasing')
                contains('defect','1.0000')
                click('Unitary')
                assert '1.0000' not in page.inner_text('#defect')
            if i==2:
                click('Exclude one')
                contains('price','1.0000')
                click('Isolated')
                contains('price','0.0800')
                click('Small leak')
            if i==3:
                click('Two levels')
                assert page.inner_text('#holes').count('Permitted')==2
                click('Three shares')
                assert page.inner_text('#holes').count('Excluded')==3
                click('Native 16')
                assert page.inner_text('#holes').count('Permitted')==1
            if i==4:
                contains('signvalue','0.019900')
                page.locator('#power').fill('-7')
                assert 'NaN' not in page.inner_text('#signvalue')
                page.locator('#power').fill('-4')
            if i==5:
                contains('rangeout','0.7500 – 0.8536')
                click('Escaped')
                contains('rangeout','0.5000 – 0.5000')
                click('Retained')
                contains('rangeout','1.0000 – 1.0000')
                page.locator('#mu').fill('0.5')
                assert 'NaN' not in page.inner_text('#rangeout')
                click('Half and half')
            if i==6:
                contains('tagout','0.0048790')
                page.locator('#nshares').fill('3')
                contains('tagout','0.2968750')
                page.locator('#nshares').fill('9')
            if i==7:
                page.locator('#query').fill('A shared conjugate')
                contains('target','A shared conjugate')
                page.locator('#target button').first.click()
                assert page.inner_text('#target h2')!='A shared conjugate'
                page.locator('#query').fill('zzzzzzzz')
                contains('filter','0 results')
            assert not errors,errors
        print(width,'port twins, Gram drift, leak extremes, action thresholds, signed stability, recovery interval, spectator substitution, graph PASS')
    page.emulate_media(media='print')
    files=[]
    for i in range(7):
        page.evaluate(f'tab({i})')
        page.eval_on_selector('#plate',"(e,x)=>e.innerText='MASTER VII    /    PLATE 0'+x",i+1)
        f=d+f'/plate{i}.pdf'
        page.pdf(path=f,width='1180px',height='958px',print_background=True,margin=dict(top='30px',bottom='20px',left='25px',right='25px'))
        files.append(f)
    run(['pdfunite',*files,'plates.pdf'],check=True)
    assert 'Pages:           7' in run(['pdfinfo','plates.pdf'],capture_output=True,text=True).stdout
    print('Seven plates PASS')
    browser.close()
