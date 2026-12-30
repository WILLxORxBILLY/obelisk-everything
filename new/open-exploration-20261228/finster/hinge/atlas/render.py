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
    page.set_content(Path('Hinge.html').read_text())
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
    snap('57-two-fixtures')
    for i in range(26):
        slider('h9step',i);check()
        if i:
            a,b=page.evaluate("n=>[calc9(n,0),calc9(n,1)]",i)
            assert a['price']>a['bound']>0 and b['price']>0>b['bound']
    page.locator('#h9fix').click()
    assert 4e-5<page.evaluate('calc9(10,1).price')<4.1e-5
    tab(1);snap('58-payment')
    for q in ['0,0','40,0','0,40','20,20','40,40']:
        page.locator('[data-ij="'+q+'"]').dispatch_event('click')
        for j in (0,1):
            pick('s9view',j)
            for t in (0,50,100):slider('s9m',t);check()
    tab(2);snap('59-closure')
    for j in range(2):
        pick('o9n',j);pick('o9s',j)
        for i in range(5):
            pick('o9k',i);slider('o9h',25*i);check()
            assert page.locator('#o9cube circle').count()==8
    tab(3);snap('60-isolation')
    for i in (0,1):
        pick('w9alt',i)
        for j in (0,1,2):
            slider('w9x',30*j);slider('w9e',50*j);slider('w9cost',75*j);check()
    tab(4);snap('61-records')
    for i,n in enumerate((66,69,64,66)):
        pick('p9sel',i)
        assert str(n)+' states' in page.locator('#p9graph').inner_text()
        for j in range(25):slider('p9amp',j);check()
    tab(5);snap('62-free-masses')
    for i in range(26):
        slider('l9amp',i);check()
        x=page.locator('#l9cost tr.mark td').last.inner_text()
        assert abs(float(x)*float(page.locator('#l9diag tr td').nth(1).inner_text())-1)<2e-8
    for i in range(6,47):
        tab(i);check()
    for i in (47,48,49):
        tab(i)
        fr=page.frame_locator('iframe')
        page.wait_for_function("i=>document.querySelector('iframe').contentDocument?.body?.innerText.length>200 && document.querySelector('iframe').contentDocument.querySelector(i)",arg=['h1','#weak','h1'][i-47])
        if i==48:
            fr.locator('#weak').click()
            assert fr.locator('#pair').inner_text()=='Pair 267404'
        if i==49:fr.locator('h1').filter(has_text='gap').first.wait_for()
        print(i,fr.locator('h1').first.inner_text())
    page.set_viewport_size(dict(width=385,height=750))
    for i in range(47):
        tab(i);check()
    browser.close()
    print('PASS 50 offline views, 47 mobile layouts, 26 opposing cases, 10 octets, 2 spectral widths, 4 selectors at 25 amplitudes')
