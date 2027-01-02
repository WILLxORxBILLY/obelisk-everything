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
        for i in range(6):
            page.locator('nav button').nth(i).click()
            assert page.evaluate('document.body.scrollWidth<=innerWidth'),i
            if i==0:
                assert '0.3200' in page.inner_text('#gain')
                page.get_by_text('Axis pair',exact=True).click()
                assert '1.0000' in page.inner_text('#gain')
                page.select_option('#choice','0')
                assert 'collision' in page.inner_text('#gain')
                page.get_by_text('Equal weights',exact=True).click()
            if i==1:
                page.get_by_text('Swap at base',exact=True).click()
                assert '−1' in page.inner_text('#sign') and '14 turns' in page.inner_text('#path')
                assert page.input_value('#pos')=='0'
                page.evaluate('jump(12095)')
                assert page.input_value('#pos')=='12095'
                page.evaluate('jump(0)')
            if i==2:
                for j,n in enumerate([66,16,16,16]):
                    page.locator('#probe button').nth(j).click()
                    assert page.inner_text('#remain').startswith(str(n))
                    page.locator('#probe button').nth(j).click()
                assert page.inner_text('#remain').startswith('1 ')
            if i==3:
                page.evaluate('()=>{for(err=0;err<13;err++)fault();err=9;fault()}')
                assert '143' in page.inner_text('#fix')
            if i==4:
                page.evaluate('()=>{$(\'steps\').value=8;trend()}')
                assert 'k = 8' in page.inner_text('#means')
            if i==5:
                page.fill('#search','transfer5')
                page.locator('#list button').first.click()
                assert 'pentagon' in page.inner_text('#detail')
                page.locator('#detail button').first.click()
                assert page.inner_text('#detail h2')!='Mixed scalar pentagon'
            assert not errors,errors
        print(width,'tomography, exchange, chart path, probe deletions, all error sites, entropy, graph PASS')
    page.emulate_media(media='print')
    files=[]
    for i in range(5):
        page.evaluate(f'tab({i})')
        page.eval_on_selector('#plate',"(e,x)=>e.innerText='MASTER V    /    PLATE 0'+x",i+1)
        f=d+f'/plate{i}.pdf'
        page.pdf(path=f,width='1180px',height='880px',print_background=True,margin=dict(top='30px',bottom='20px',left='25px',right='25px'))
        files.append(f)
    run(['pdfunite',*files,'plates.pdf'],check=True)
    assert 'Pages:           5' in run(['pdfinfo','plates.pdf'],capture_output=True,text=True).stdout
    print('Five plates PASS')
    browser.close()
