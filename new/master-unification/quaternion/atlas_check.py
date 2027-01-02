"""Exercise each reader and print the scientific plates."""
from pathlib import Path
from playwright.sync_api import sync_playwright
from tempfile import TemporaryDirectory
from subprocess import run
with sync_playwright() as p, TemporaryDirectory() as d:
    browser=p.chromium.launch(executable_path='/usr/bin/chromium')
    errors=[]
    for width in [390,1300]:
        page=browser.new_page(viewport={'width':width,'height':950})
        page.set_default_timeout(3000)
        page.on('pageerror',lambda e:errors.append(str(e)))
        page.set_content(Path('atlas.html').read_text())
        assert not errors,errors
        tabs=page.locator('nav button')
        def expect(id,s):
            actual=page.inner_text('#'+id)
            assert s in actual,(id,actual,s)
        for i in range(6):
            tabs.nth(i).click()
            assert page.evaluate('document.body.scrollWidth<=innerWidth'),i
            if i==0:
                for key,n in [('ten',10),('six',6),('five',5),('clean',5)]:
                    page.select_option('#plan',key)
                    expect('coverage','100 / 100')
                    assert page.locator('#settings button').count()==n
                    if key=='clean':expect('budget','110,372 F18')
                    page.click('#settings button:first-child')
                    assert not page.inner_text('#coverage').startswith('100')
                    page.click('#settings button:first-child')
                page.locator('g[data-g="59"]').click()
                expect('decode','J59')
            if i==1:
                page.select_option('#a','7')
                page.select_option('#omit','3')
                expect('cycletext','open')
                page.select_option('#omit','-1')
                page.select_option('#a','1')
                assert page.inner_text('#pairing').count('−1')>=2
                assert page.evaluate("""()=>planes.every(([a,b,c])=>[cur,old].every(f=>{
                    let x=[0,a,b,c]
                    return M.cycle.reduce((s,[w,i,j,k])=>s^f(x[i&3],x[j&3],x[k&3]),0)===1
                }))""")
            if i==2:
                expect('correction','Wrong sign')
                page.select_option('#case','0')
                expect('correction','Already correct')
                page.select_option('#case','6')
                expect('state','384 / 480')
                page.locator('#prefix').press('End')
                expect('state','480 / 480')
            if i==3:
                page.select_option('#tag','1')
                page.uncheck('#clean')
                expect('repair','−J192')
                page.check('#clean')
                for j,n in enumerate([16,10,8,6,4]):
                    page.select_option('#leak',index=j);expect('ret',str(n)+' / 16')
                page.select_option('#leak',index=2)
            if i==4:
                expect('planeCount','1120 / 1120')
                for b in range(7):
                    page.locator('#roster button').nth(b).click()
                    expect('planeCount','1072 / 1120')
                    page.locator('#roster button').nth(b).click()
                page.locator('#roster button').last.click()
            if i==5:
                page.fill('#search','joint4')
                page.locator('#list button').first.click()
                expect('proof','8,192')
                page.locator('#proof button').first.click()
                assert page.inner_text('#proof h2')!='One reference'
            assert not errors,errors
        print(width,'all six tabs, 4 rosters, signed decoders, 1120 cycles, repair, 5 leakage profiles, all 7 omissions and graph PASS')
    files=[]
    page.emulate_media(media='print')
    for i in range(5):
        tabs.nth(i).evaluate('(e)=>e.click()')
        page.eval_on_selector('#plate',"(e,x)=>e.innerText='MASTER IV    /    PLATE 0'+x",i+1)
        f=d+f'/plate{i}.pdf'
        page.pdf(path=f,width='1180px',height='860px',print_background=True,margin=dict(top='32px',bottom='20px',left='26px',right='26px'))
        files.append(f)
    run(['pdfunite',*files,'plates.pdf'],check=True)
    assert 'Pages:           5' in run(['pdfinfo','plates.pdf'],capture_output=True,text=True).stdout
    print('Five plates PASS')
    browser.close()
