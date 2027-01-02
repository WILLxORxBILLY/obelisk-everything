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
                contains('cols','23 · 61')
                click('Next')
                click('Previous')
                page.locator('#angle').fill('4480')
                contains('idx','4480 / 4480')
                click('Original action')
            if i==1:
                click('History A')
                contains('repair','−J₁₀')
                click('Remove pulses')
                contains('read','Unresolved')
                click('Insert pulses')
                click('History B')
                contains('read','History B')
            if i==2:
                click('Missing one share')
                contains('res','0.00%')
                click('All eight')
                contains('res','99.61%')
            if i==3:
                click('U chart')
                page.locator('#reply').fill('2')
                contains('next','32')
                click('E chart')
                contains('next','176')
                page.locator('#reply').fill('0')
            if i==4:
                page.locator('#menu').select_option('7')
                contains('record','short by 2')
                page.locator('#menu').select_option('8')
                contains('record','short by 3')
                click('Linear control')
                contains('fees','Biased')
                contains('legend','Rust')
                page.locator('#seed').fill('8')
                contains('fees','Exact')
                page.locator('#seed').fill('5')
                click('Reversible recoding')
                contains('legend','17 majority')
            if i==5:
                page.locator('#success').fill('1')
                contains('costs','100.00%')
                page.locator('#success').fill('600')
                contains('costs','1.09%')
            if i==6:
                click('Symmetric 6')
                contains('helper','Frame 0')
                click('Skew 1')
                contains('helper','75.00%')
            if i==7:
                contains('walklabel','270 ordered pairs')
                page.locator('#walk').fill('4')
                contains('walklabel','17,280 ordered pairs')
                page.locator('#walk').fill('8')
            if i==8:
                page.locator('#query').fill('Five fresh signs')
                contains('target','Five fresh signs')
                page.locator('#target button').first.click()
                assert page.inner_text('#target h2')!='Five fresh signs and three products'
                page.locator('#query').fill('zzzzzzzz')
                contains('filter','0 results')
        print(width,'paired lifts, meter, selection, weighted oracle, recoding, guard, real helper, closed walk, proof navigation PASS')
    page.emulate_media(media='print')
    files=[]
    for i in range(8):
        page.evaluate(f'tab({i})')
        page.eval_on_selector('#plate',"(e,x)=>e.innerText='MASTER XII    /    PLATE 0'+x",i+1)
        if i==4:click('Linear control')
        f=d+f'/plate{i}.pdf'
        page.pdf(path=f,width='1180px',height='958px',print_background=True,margin=dict(top='30px',bottom='20px',left='25px',right='25px'))
        files.append(f)
    run(['pdfunite',*files,'plates.pdf'],check=True)
    assert 'Pages:           8' in run(['pdfinfo','plates.pdf'],capture_output=True,text=True).stdout
    print('Eight plates PASS')
    browser.close()
