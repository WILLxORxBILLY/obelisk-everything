"""Regression of every panel. No server or network needed."""
from pathlib import Path
from shutil import which
from playwright.sync_api import sync_playwright
import json
if not __debug__:raise SystemExit(2)
with sync_playwright() as e:
    browser=e.chromium.launch(executable_path=which('chromium'),args=['--disable-dev-shm-usage'])
    page=browser.new_page(device_scale_factor=1.5,offline=True,viewport=dict(width=1340,height=790))
    errors=[]
    page.on('pageerror',lambda v:errors.append(str(v)))
    page.set_default_timeout(5000)
    page.set_content(Path('Consistency.html').read_text())
    assert not errors,errors
    def tab(i):
        page.locator('nav button').nth(i).click()
    def check():
        assert not errors,errors
        assert not page.locator('main svg [fill=""], main svg [fill="undefined"]').count()
        assert page.evaluate('()=>document.body.scrollWidth<=innerWidth+1')
        text=page.locator('main').inner_text()
        assert all(x not in text for x in ['NaN','undefined','Infinity']),text[:500]
    def snap(name):
        check()
        print(name,page.evaluate('()=>[innerWidth,document.body.scrollHeight]'))
        style=page.add_style_tag(content='header nav, #h9fix {display:none}header .row{margin:0}')
        page.screenshot(full_page=True,path=name+'.png')
        style.evaluate('el=>el.remove()')
    def pick(sel,j): page.locator('#'+sel).select_option(str(j))
    def slider(sel,j):page.locator('#'+sel).evaluate("(el,n)=>{el.value=n;el.dispatchEvent(new Event('input'))}",j)
    for i,(name,ids) in enumerate([
        ('75-depth',[]),('76-signs',[]),('77-frame',['slotsB12']),('78-shared',['ratio12']),('79-mixed',['both12','mean12']),('80-finite',['mult12','cells12']),('81-upper',['pick12'])]):
        tab(i);snap(name)
        if i<3:
            for j in range([8,4,4][i]):
                pick(['depth12','slots12','bias12'][i],j); check()
        for q in ids:
            top=int(page.locator('#'+q).get_attribute('max'))
            for v in [0,1,top//2,top-1,top]:
                slider(q,v);check()
    page.locator('#map12').click(position=dict(x=2,y=3))
    page.locator('#last12').click()
    assert '269394' in page.locator('#trace12').inner_text()
    tab(7);snap('82-packing')
    for q in ['out12','radial12']:
        for j in [0,100,400]:slider(q,j);check()
    tab(8);snap('83-phase')
    for j in range(4):pick('priceK12',j);check()
    tab(14)
    for name,v in [('weak','267754'),('hole','Open'),('full','Certified')]:
        page.locator('#'+name+'11').click()
        assert v in page.locator('#cell11').inner_text()
    page.locator('#map11').click(position=dict(x=2,y=3))
    check()
    assert page.evaluate("()=>mask11.length===269745 && range(734).every(i=>range(734).filter(j=>mask11.charCodeAt(id11(i,j))===0).length===ledger11.debit[i][0])")
    tab(15)
    for i in range(15):slider("dim11",i);check()
    for i in range(9,68):
        tab(i);check()
    for i in (68,69,70):
        tab(i)
        fr=page.frame_locator('iframe')
        page.wait_for_function("i=>document.querySelector('iframe').contentDocument?.body?.innerText.length>200 && document.querySelector('iframe').contentDocument.querySelector(i)",arg=['h1','#weak','h1'][i-68])
        if i==69:
            fr.locator('#weak').click()
            assert fr.locator('#pair').inner_text()=='Pair 267404'
        if i==70:fr.locator('h1').filter(has_text='gap').first.wait_for()
        print(i,fr.locator('h1').first.inner_text())
    page.set_viewport_size(dict(width=385,height=750))
    for i in range(68):
        tab(i);check()
    browser.close()
    print("PASS 71 offline views, 68 mobile layouts, sliders, all row degrees, audit picks and prior controls.")
