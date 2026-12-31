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
    page.set_content(Path('Closure.html').read_text())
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
    snap('67-sharp-cost')
    for j in range(3):
        pick('fam10',j)
        for k in range(3):
            pick('amp10',k)
            check()
            assert 'lower endpoint' in page.locator('#sample10').inner_text()
    tab(1);snap('63-forced-graph')
    for i in range(16):
        pick('anchor10',i)
        assert page.locator('#code10 option').count()==10
        pick('code10',i%10)
        assert page.locator('#graph10 circle').count()==16
        check()
    tab(2);snap('64-two-sided')
    assert '3.2150e-17' in page.locator('#band10').inner_text()
    for j in (0,7,16):
        slider('split10',j)
        for i in (0,20,45,60):
            slider('mark10',i);check()
    tab(3);snap('65-determinant')
    for i in (0,69):
        slider('bin10',i)
        for j in (0,69,70,93):
            slider('bin2x10',j);check()
    for i in (0,60):
        slider('g10',i)
        for j in (0,100):slider('chi10',j);check()
    tab(4);snap('66-moving-contacts')
    for i in (0,1,20,38):
        slider('r10',i)
        for j in (0,50,100):slider('t10',j);check()
    assert page.evaluate("""()=>range(39).every(i=>Math.abs(sample10(i,0).d-45*i*1e-5/32)<1e-13 &&
        range(101).every(j=>{let a=sample10(i,j-50);return a.d>=a.lower-1e-14}))""")
    for i in range(5,52):
        tab(i);check()
    for i in (52,53,54):
        tab(i)
        fr=page.frame_locator('iframe')
        page.wait_for_function("i=>document.querySelector('iframe').contentDocument?.body?.innerText.length>200 && document.querySelector('iframe').contentDocument.querySelector(i)",arg=['h1','#weak','h1'][i-52])
        if i==53:
            fr.locator('#weak').click()
            assert fr.locator('#pair').inner_text()=='Pair 267404'
        if i==54:fr.locator('h1').filter(has_text='gap').first.wait_for()
        print(i,fr.locator('h1').first.inner_text())
    page.set_viewport_size(dict(width=385,height=750))
    for i in range(52):
        tab(i);check()
    browser.close()
    print('PASS 55 offline views, 52 mobile layouts, 16 anchors, 3939 price samples and mixed spectral boundaries.')
