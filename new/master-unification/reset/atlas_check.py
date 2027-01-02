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
                contains('sensor','Exact tracial')
                click('Omit read 4')
                contains('sensor','grade 96.')
                page.select_option('#chart','1')
                page.select_option('#omit','1')
                contains('sensor','grade 78.')
                page.select_option('#chart','0')
                click('First four')
                contains('sensor','15')
                click('All eight')
            if i==1:
                click('Expose all')
                contains('risk','0.9375')
                click('Seal record')
                contains('risk','0.0000')
                page.locator('#bits').fill('2')
            if i==2:
                contains('cert','298')
                click('Sealed level')
                contains('cert','No bound')
                click('Perfect score')
                contains('cert','208')
                page.locator('#score').fill('126')
            if i==3:
                contains('power','0.01325429')
                page.locator('#allowed').fill('12')
                contains('power','500')
                page.locator('#allowed').fill('2')
            if i==4:
                click('Fresh coin')
                assert '1.000' not in page.inner_text('#predict')
                click('Balanced')
                contains('predict','0.250')
                click('Written ahead')
                contains('predict','1.000')
                contains('predict','0.000')
            if i==5:
                contains('horizon','15')
                page.locator('#rank').fill('16')
                contains('horizon','31')
                page.locator('#rank').fill('8')
            if i==6:
                contains('yieldstats','0.500000')
                click('One character')
                contains('yieldstats','22 reads')
                click('One-wire audit')
                contains('yieldstats','0.000000')
                contains('yieldstats','27 reads')
                page.locator('#capacity').fill('26')
            if i==7:
                page.locator('#query').fill('One-score mixing theorem')
                contains('target','One-score mixing theorem')
                page.locator('#target button').first.click()
                assert page.inner_text('#target h2')!='One-score mixing theorem'
                page.locator('#query').fill('zzzzzzzz')
                contains('filter','0 results')
            assert not errors,errors
        print(width,'sensor, suffix, gap, binomial bound, sign ambiguity, horizon, joint yield, graph PASS')
    page.emulate_media(media='print')
    files=[]
    for i in range(7):
        page.evaluate(f'tab({i})')
        page.eval_on_selector('#plate',"(e,x)=>e.innerText='MASTER VIII    /    PLATE 0'+x",i+1)
        f=d+f'/plate{i}.pdf'
        page.pdf(path=f,width='1180px',height='958px',print_background=True,margin=dict(top='30px',bottom='20px',left='25px',right='25px'))
        files.append(f)
    run(['pdfunite',*files,'plates.pdf'],check=True)
    assert 'Pages:           7' in run(['pdfinfo','plates.pdf'],capture_output=True,text=True).stdout
    print('Seven plates PASS')
    browser.close()
