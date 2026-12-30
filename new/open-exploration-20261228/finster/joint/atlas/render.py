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
    page.set_content(Path('Joint.html').read_text())
    assert not errors,errors
    def tab(i):
        page.locator('nav button').nth(i+9).click()
    def check():
        assert not errors,errors
        assert page.evaluate('()=>document.body.scrollWidth<=innerWidth+1')
        text=page.locator('main').inner_text()
        assert all(x not in text for x in ['NaN','undefined','Infinity']),text[:500]
    def snap(name):
        check()
        print(name,page.evaluate('()=>[innerWidth,document.body.scrollHeight]'))
        page.screenshot(full_page=True,path=name+'.png')
    def pick(sel,j): page.locator('#'+sel).select_option(str(j))
    def slider(sel,j):page.locator('#'+sel).evaluate("(el,n)=>{el.value=n;el.dispatchEvent(new Event('input'))}",j)
    snap('14-law')
    for i in range(201):
        slider('fourlevel',i)
        assert ('sampling fails' in page.inner_text('#fbox'))==(0<i<200)
    for i in range(101):slider('massd',i)
    tab(-8)
    snap('15-split')
    for j in range(33):
        page.locator(f'[data-box="{j}"]').click()
        assert page.input_value('#cell22')==str(j)
    for k in range(2):
        pick('meet25',k)
        for j in range(81):slider('ell25',j)
        check()
    tab(-7)
    snap('16-index')
    for j in range(91):slider('pindex',j)
    for j in range(201):slider('detg',j)
    for j in [0,1,37,85,100]:slider('splg',j);check()
    tab(-6)
    snap('18-cutoffs')
    for i in range(9):pick('rcap',i);check()
    for i in (0,50,200):
        slider('sep26',i)
        for j in range(101):slider('spr26',j)
        check()
    tab(-5)
    snap('17-marks')
    for j in range(7):pick('bias24',j);check()
    for j in range(2):pick('witness24',j);check()
    tab(-4)
    snap('01-triples')
    for i in range(201):
        slider('level',i)
        assert ('Impossible' in page.locator('#triangle').inner_text()) == (0<i<200)
    for j in ('left','right'):page.locator('#'+j).click()
    tab(-3)
    snap('02-radii')
    for k in (0,1,49,51,53,54,90,100):
        for i in (0,65,100):
            slider('ta',k);slider('tb',i);check()
    tab(-2)
    for i in (0,1):
        pick('support',i)
        for j in range(10+6*i):
            page.locator(f'[data-node="{j}"]').click()
            assert int(page.locator('#anchor').input_value())==j
            check()
        snap(['03-words','04-demicube'][i])
    tab(-1)
    for i in range(4):
        pick('markm',i)
        for j in range(3+i):
            slider('jj',j);check()
    pick('markm',2);slider('jj',1)
    snap('05-selector')
    tab(0)
    snap('06-frame')
    pick('kind',1);pick('set',1);pick('actor',1);page.locator('#apply').click()
    page.locator('[data-idx="5"]').dispatch_event('click')
    snap('07-complement')
    for j in range(16):
        pick('actor',j);page.locator('#apply').click();check()
    for j in range(6):page.locator(f'[data-vertex="{j}"]').click()
    tab(1);snap('08-global')
    for i in range(9):
        pick('price',i);check()
        if i==2:assert 'W and D tie' in page.inner_text('#priceTab')
    for j in range(2):
        pick('zoom',j)
        for k in (0,80,470,1000):slider('budget',k);check()
    slider('slide',100)
    pick('price',2);slider('budget',238);snap('09-crossing')
    tab(2);snap('10-transport')
    for i in range(4):
        for j in range(2):
            pick('sel',i);pick('radius',j)
            for k in range(2):
                pick('sign',k);slider('lag',i*8);check()
    pick('sel',1);slider('lag',1);snap('11-held')
    tab(3);snap('12-higher')
    for j in range(15):slider('dim',j);check()
    tab(4);snap('13-stability')
    for k in (0,1000):slider('ell',k);check()
    for i in (5,6,7):
        tab(i)
        fr=page.frame_locator('iframe')
        page.wait_for_function("i=>document.querySelector('iframe').contentDocument?.body?.innerText.length>200 && document.querySelector('iframe').contentDocument.querySelector(i)",arg=['h1','#weak','h1'][i-5])
        if i==6:
            fr.locator('#weak').click()
            assert fr.locator('#pair').inner_text()=='Pair 267404'
        if i==7:fr.locator('h1').filter(has_text='gap').first.wait_for()
        print(i,fr.locator('h1').first.inner_text())
    page.set_viewport_size(dict(width=385,height=750))
    for i in range(-9,5):
        tab(i)
        check()
    assert not errors,errors
    b.close()
    print('PASS 17 offline views, 9 cap choices, 303 split fractions, 201 four-point laws, 101 mixtures, 33 cells, 162 split cases, 91 indices, 201 determinant means, 2 marked clocks, 16 actors, 6 centers, 9 multipliers, 2 scales, 16 clock combinations, 15 ranks, 14 mobile layouts, 201 thresholds, 26 vertices, 4 selector pairs, 24 radial samples')
