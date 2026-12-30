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
    page.set_content(Path('Third-draw.html').read_text())
    assert not errors,errors
    def tab(i):
        page.locator('nav button').nth(i+1).click()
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
    snap('46-high-side')
    for j in range(64):
        page.locator('[data-hi="'+str(j)+'"]').dispatch_event('click')
        check()
    page.locator('#qOnlyD').click()
    snap('47-double-root')
    slider('qH1',800);slider('qH2',800);slider('qHM',1000);check()
    tab(0)
    snap('39-simplex')
    for j in range(201):slider('qMark',j)
    for k,n in enumerate([16,10]):
        pick('qLaw',k)
        for j in range(n):page.locator('[data-atom="'+str(j)+'"]').first.dispatch_event('click')
        slider('qSpin',0)
        check()
    slider('qMark',0)
    snap('40-opposite')
    tab(1);snap('41-radii')
    for j in range(7):
        slider('qThird',j)
        assert page.locator('[data-blk]').count()==49
        page.locator('[data-blk="36"]').dispatch_event('click')
        check()
    for k in (0,80,280,330):
        slider('qI',k);slider('qJ',k);check()
    page.locator('#qWeak3').click()
    tab(2)
    page.locator('#qWorst').click()
    assert '333033000303000000012' in page.inner_text('#qTiles')
    snap('42-remainder')
    page.locator('#qPickCell').click()
    for j in [0,15831]:slider('qCell',j);check()
    tab(3);snap('43-stability')
    for k in range(4):
        pick('qBound',k)
        for j in range(6):
            pick('qWedge',j);slider('qEps',j*120);check()
    pick('qBound',1);pick('qWedge',3);slider('qEps',250);snap('44-damping')
    tab(4);pick('qBase',2);snap('45-rank')
    for k in range(2):
        pick('qCenter',k)
        for j in range(5):pick('qBase',j);slider('qMix',25*j);check()
    for i in range(5,32):
        tab(i);check()
    for i in (32,33,34):
        tab(i)
        fr=page.frame_locator('iframe')
        page.wait_for_function("i=>document.querySelector('iframe').contentDocument?.body?.innerText.length>200 && document.querySelector('iframe').contentDocument.querySelector(i)",arg=['h1','#weak','h1'][i-32])
        if i==33:
            fr.locator('#weak').click()
            assert fr.locator('#pair').inner_text()=='Pair 267404'
        if i==34:fr.locator('h1').filter(has_text='gap').first.wait_for()
        print(i,fr.locator('h1').first.inner_text())
    page.set_viewport_size(dict(width=385,height=750))
    for i in range(-1,32):
        tab(i)
        check()
    assert not errors,errors
    b.close()
    print('PASS 36 offline views, 64 angular blocks, 201 cap rows, 26 anchors, 7 radius slices, weakest branch, 24 split settings, 10 eigenbasis settings, 33 mobile layouts')
