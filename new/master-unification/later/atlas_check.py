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
        for i in range(6):
            page.locator('nav button').nth(i).click()
            assert page.evaluate('document.body.scrollWidth<=innerWidth'),i
            if i==0:
                contains('possible','already fails')
                page.locator('#l').fill('3')
                contains('possible','No 64')
                page.locator('#chart').select_option('U')
                page.locator('#l').fill('1')
                contains('orbit','255')
                page.locator('#chart').select_option('E')
            if i==1:
                contains('sharp','4.95%')
                assert page.locator('#curve polyline').count()==2
                page.locator('#n').fill('100')
                contains('sharp','100.00%')
                page.locator('#n').fill('10')
            if i==2:
                contains('signals','0.00%')
                page.locator('#b').fill('12')
                contains('signals','100.00%')
                page.locator('#b').fill('11')
            if i==3:
                contains('rank','28.00%')
                page.locator('#t').fill('100')
                contains('rank','30.00%')
                page.locator('#t').fill('90')
            if i==4:
                contains('floor','576')
                page.locator('#pairchart').select_option('U')
                contains('floor','864')
                page.locator('#pairchart').select_option('E')
            if i==5:
                page.locator('#query').fill('Late channel test')
                contains('target','Late channel test')
                page.locator('#target button').first.click()
                assert page.inner_text('#target h2')!='Late channel test'
                page.locator('#query').fill('zzzzzzzz')
                contains('filter','0 results')
        assert not errors,errors
        print(width,'reuse, sharp curve, retries, companion, two slots, proof navigation PASS')
    page.emulate_media(media='print')
    files=[]
    for i in range(5):
        page.evaluate(f'tab({i})')
        page.eval_on_selector('#plate',"(e,x)=>e.innerText='MASTER XIV    /    PLATE 0'+x",i+1)
        f=d+f'/plate{i}.pdf'
        page.pdf(path=f,width='1180px',height='958px',print_background=True,margin=dict(top='30px',bottom='20px',left='25px',right='25px'))
        files.append(f)
    run(['pdfunite',*files,'plates.pdf'],check=True)
    assert 'Pages:           5' in run(['pdfinfo','plates.pdf'],capture_output=True,text=True).stdout
    print('Five plates PASS')
    browser.close()
