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
        for i in range(9):
            page.locator('nav button').nth(i).click()
            assert page.evaluate('document.body.scrollWidth<=innerWidth'),i
            if i==0:
                contains('frames','5.86%')
                click('Frame 0')
                contains('frames','0.00%')
                click('Frame 0')
            if i==1:
                contains('result','65')
                page.locator('#chart').select_option('U')
                page.locator('#sequence').select_option('2')
                contains('result','38')
                page.locator('#sequence').select_option('5')
                contains('result','184')
            if i==2:
                click('Linear control')
                contains('valid','Biased')
                page.locator('#seed').fill('8')
                contains('valid','Balanced')
                page.locator('#seed').fill('5')
                click('Reversible rule')
            if i==3:
                contains('odds','1 / 1,024')
                page.locator('#shares').fill('1')
                contains('odds','Excluded')
                page.locator('#shares').fill('2')
            if i==4:
                click('Two levels')
                contains('linked','missing residues')
                click('Conjugate tag')
                contains('mass','30.00%')
            if i==5:
                assert page.locator('#arc polyline').evaluate('(e)=>Math.abs(e.getBBox().height-190)<.01 && e.points.length===241')
                page.locator('#pass').fill('10')
                contains('spin','100.00%')
                page.locator('#pass').fill('100')
                contains('spin','80.00%')
                page.locator('#pass').fill('65')
            if i==6:
                contains('reuse','12.50%')
                page.locator('#mode').select_option('1')
                assert '12.50%' not in page.locator('#reuse .coral').inner_text()
                page.locator('#mode').select_option('0')
            if i==7:
                contains('distance','4.97%')
                assert page.locator('#critical polyline').count()==3
                page.locator('#errorr').fill('0')
                contains('distance','0.00%')
                page.locator('#errorr').fill('50')
            if i==8:
                page.locator('#query').fill('Nine null cells')
                contains('target','Nine null cells')
                page.locator('#target button').first.click()
                assert page.inner_text('#target h2')!='Nine null cells certify occurrence'
                page.locator('#query').fill('zzzzzzzz')
                contains('filter','0 results')
        assert not errors,errors
        print(width,'access, packet, audit, return, coherent tag, spin, reuse, third share, proof navigation PASS')
    page.emulate_media(media='print')
    files=[]
    for i in range(8):
        page.evaluate(f'tab({i})')
        page.eval_on_selector('#plate',"(e,x)=>e.innerText='MASTER XIII    /    PLATE 0'+x",i+1)
        f=d+f'/plate{i}.pdf'
        page.pdf(path=f,width='1180px',height='958px',print_background=True,margin=dict(top='30px',bottom='20px',left='25px',right='25px'))
        files.append(f)
    run(['pdfunite',*files,'plates.pdf'],check=True)
    assert 'Pages:           8' in run(['pdfinfo','plates.pdf'],capture_output=True,text=True).stdout
    print('Eight plates PASS')
    browser.close()
