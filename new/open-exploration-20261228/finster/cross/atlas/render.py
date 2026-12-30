"""Regression of every panel. No server or network needed."""
from pathlib import Path
from shutil import which
from playwright.sync_api import sync_playwright
import json
if not __debug__:raise SystemExit(2)
with sync_playwright() as e:
    b=e.chromium.launch(executable_path=which('chromium'),args=['--disable-dev-shm-usage'])
    page=b.new_page(offline=True,viewport=dict(width=1340,height=790))
    errors=[]
    page.on('pageerror',lambda v:errors.append(str(v)))
    page.set_default_timeout(5000)
    page.set_content(Path('Across.html').read_text())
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
        page.screenshot(full_page=True,path=name+'.png')
    def pick(sel,j): page.locator('#'+sel).select_option(str(j))
    def slider(sel,j):page.locator('#'+sel).evaluate("(el,n)=>{el.value=n;el.dispatchEvent(new Event('input'))}",j)
    snap('48-mixed-band')
    for j in [0,420,840]:
        page.locator('[data-g8="'+str(j)+'"]').dispatch_event('click');check()
    page.locator('#w8d').click()
    pick('w8view',1);snap('49-contact')
    pick('w8view',2);check()
    tab(1);snap('50-signed-modes')
    for j in range(2):
        pick('m8mode',j)
        for v in [0,50,100]:
            slider('m8corr',v);slider('m8amp',v//4);check()
    tab(2);snap('51-completion')
    for j in range(40):pick('qCO8',j);check()
    tab(3);snap('52-two-tests')
    tab(4);snap('53-singular')
    for j in range(4):
        pick('s8preset',j);slider('s8share',j*25);check()
    tab(5);snap('54-all-marks')
    for j in range(2):
        pick('h8type',j)
        for slot in [0,77,143]:page.locator('[data-h8="'+str(slot)+'"]').dispatch_event('click');check()
    tab(6); snap('55-sharpness')
    for j in range(2):
        pick('i8base',j);slider('i8mass',10);check()
    tab(7); snap('56-selector')
    for i in range(26):slider('e8amp',i);check()
    for i in range(8,41):
        tab(i);check()
    for i in (41,42,43):
        tab(i)
        fr=page.frame_locator('iframe')
        page.wait_for_function("i=>document.querySelector('iframe').contentDocument?.body?.innerText.length>200 && document.querySelector('iframe').contentDocument.querySelector(i)",arg=['h1','#weak','h1'][i-41])
        if i==42:
            fr.locator('#weak').click()
            assert fr.locator('#pair').inner_text()=='Pair 267404'
        if i==43:fr.locator('h1').filter(has_text='gap').first.wait_for()
        print(i,fr.locator('h1').first.inner_text())
    page.set_viewport_size(dict(width=385,height=750))
    for i in range(41):
        tab(i);check()
    b.close()
    print('PASS 44 offline views, 41 mobile layouts, 40 omitted pairs, 3 mixed angular views, both modes, four split presets and both all-radius ledgers, 26 selector amplitudes')
