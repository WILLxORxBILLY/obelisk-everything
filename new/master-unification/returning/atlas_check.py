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
                click('Perfect obstruction')
                contains('coh','Sector can survive')
                click('Tangent case')
                contains('coh','Sector can survive')
                contains('coh','0.980000')
                page.locator('#f').fill('911')
                contains('coh','Mixing forced')
                click('Force mixing')
                contains('coh','0.937500')
                page.locator('#f').fill('920')
            if i==1:
                click('Copy')
                contains('routeStats','16')
                click('Path')
                assert page.inner_text('#routeStats').count('Mixing forced')==1
                click('Private')
                assert page.inner_text('#routeStats').count('Mixing forced')==2
                click('Omit one')
                contains('routeWhy','G = 0.00000')
            if i==2:
                click('Always shift')
                contains('price','Sector can survive')
                click('No shift')
                contains('price','0.093109')
                click('Fair bit')
                contains('price','0.966667')
            if i==3:
                click('Affine')
                contains('maskstats','1.00')
                click('Three')
                contains('maskstats','5/8')
                click('Two')
                contains('maskstats','6/8')
                click('One product')
                contains('maskstats','0.25')
            if i==4:
                click('Sealed level')
                contains('budget','No bound')
                click('Perfect')
                contains('budget','208 calls')
                click('Near threshold')
                contains('clo','0.975000')
                page.locator('#cl').fill('1580')
            if i==5:
                click('Shared period')
                contains('pkstats','9 packets')
                click('Inherited')
                contains('pkstats','Never')
                click('Fast')
                contains('pkstats','7 packets')
            if i==6:
                click('One fewer score')
                contains('trStats','Fails at 5%')
                click('One fewer pair')
                contains('trStats','Fails at 5%')
                click('Minimum split')
                contains('trStats','Below 5%')
                contains('trStats','73')
            if i==7:
                page.locator('#query').fill('Two pure tags')
                contains('target','Two pure tags')
                page.locator('#target button').first.click()
                assert page.inner_text('#target h2')!='Two pure tags'
                page.locator('#query').fill('zzzzzzzz')
                contains('filter','0 results')
            assert not errors,errors
        print(width,'coherent, routes, exclusion, mask spectrum, contacts, packets, calibration, proof navigation PASS')
    page.emulate_media(media='print')
    files=[]
    for i in range(7):
        page.evaluate(f'tab({i})')
        page.eval_on_selector('#plate',"(e,x)=>e.innerText='MASTER IX    /    PLATE 0'+x",i+1)
        f=d+f'/plate{i}.pdf'
        page.pdf(path=f,width='1180px',height='958px',print_background=True,margin=dict(top='30px',bottom='20px',left='25px',right='25px'))
        files.append(f)
    run(['pdfunite',*files,'plates.pdf'],check=True)
    assert 'Pages:           7' in run(['pdfinfo','plates.pdf'],capture_output=True,text=True).stdout
    print('Seven plates PASS')
    browser.close()
