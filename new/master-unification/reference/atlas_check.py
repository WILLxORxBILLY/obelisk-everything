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
                contains('orbnum','0.7500')
                click('Second axis')
                contains('orbnum','0.5000')
                click('Largest loss')
            if i==1:
                click('Repeat one matching')
                contains('terms','Collision')
                click('Cross the pairs')
                contains('terms','0.7500')
            if i==2:
                for j,q in enumerate(['27/512','3/128','3/256']):
                    page.select_option('#grp',str(j+1))
                    contains('poolnums',q)
                for m in range(1,9):
                    page.locator('#m').fill(str(m))
                    assert 'NaN' not in page.inner_text('#poolnums')
                page.locator('#m').fill('4')
            if i==3:
                click('Independent')
                contains('costs','0.5000')
                click('In pairs')
                contains('costs','0.5625')
                click('Shared')
                contains('costs','0.6563')
            if i==4:
                click('Full period')
                contains('rec','Collision')
                click('Half-flip')
                contains('rec','0.1922')
                click('First axis')
                contains('rec','Collision')
                contains('rec','1.0000')
                page.locator('#src').fill('32')
                page.evaluate('step(-0.28)')
            if i==5:
                page.locator('#query').fill('Gram determinant')
                contains('target','Conserving continuation')
                page.locator('#target button').first.click()
                assert page.inner_text('#target h2')!='Conserving continuation'
                page.locator('#query').fill('zzzzzzzz')
                contains('filter','0 results')
                page.evaluate("document.getElementById('query').value=''; filter();focusNode('vi6-motion')")
            assert not errors,errors
        print(width,'phase axes, crossed collision, pooling, helper thresholds, full period and graph PASS')
    page.emulate_media(media='print')
    files=[]
    for i in range(5):
        page.evaluate(f'tab({i})')
        page.eval_on_selector('#plate',"(e,x)=>e.innerText='MASTER VI    /    PLATE 0'+x",i+1)
        f=d+f'/plate{i}.pdf'
        page.pdf(path=f,width='1180px',height='925px',print_background=True,margin=dict(top='30px',bottom='20px',left='25px',right='25px'))
        files.append(f)
    run(['pdfunite',*files,'plates.pdf'],check=True)
    assert 'Pages:           5' in run(['pdfinfo','plates.pdf'],capture_output=True,text=True).stdout
    print('Five plates PASS')
    browser.close()
