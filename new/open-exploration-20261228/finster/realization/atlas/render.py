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
    page.set_content(Path('Realization.html').read_text())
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
        ('84-bias',['first13','second13','slice13']),('85-angles',['inv13','angle13']),('86-split',['pair13']),
        ('87-depth',['n13']),('88-panel',['g13']),('89-reference',['percent13']),('90-rate',['budget13','rot13']),('91-radius',['ell13'])]):
        tab(i);snap(name)
        for q in ids:
            q+='12'
            last=int(page.locator('#'+q).get_attribute('max'))
            for v in [0,1,last//2,last-1,last]:
                slider(q,v);check()
        if i==0:
            for k in [0,1]:
                pick('side1312',k)
                for t in range(101):slider('slice1312',t);check()
        if i==4:
            for j in range(168):slider('g1312',j);check()
        if i==5:
            for j in range(4):pick('waveCase1312',j);check()
    tab(14)
    page.locator('#map12').click(position=dict(x=2,y=3))
    page.locator('#last12').click()
    assert '269394' in page.locator('#trace12').inner_text()
    tab(22)
    for name,v in [('weak','267754'),('hole','Open'),('full','Certified')]:
        page.locator('#'+name+'11').click()
        assert v in page.locator('#cell11').inner_text()
    page.locator('#map11').click(position=dict(x=2,y=3))
    check()
    assert page.evaluate("()=>mask11.length===269745 && range(734).every(i=>range(734).filter(j=>mask11.charCodeAt(id11(i,j))===0).length===ledger11.debit[i][0])")
    tab(23)
    for i in range(15):slider("dim11",i);check()
    for i in range(8,76):
        tab(i);check()
    for i in (76,77,78):
        tab(i)
        fr=page.frame_locator('iframe')
        page.wait_for_function("i=>document.querySelector('iframe').contentDocument?.body?.innerText.length>200 && document.querySelector('iframe').contentDocument.querySelector(i)",arg=['h1','#weak','h1'][i-76])
        if i==77:
            fr.locator('#weak').click()
            assert fr.locator('#pair').inner_text()=='Pair 267404'
        if i==78:fr.locator('h1').filter(has_text='gap').first.wait_for()
        print(i,fr.locator('h1').first.inner_text())
    page.set_viewport_size(dict(width=385,height=750))
    for i in range(76):
        tab(i);check()
    browser.close()
    print("PASS 79 offline views, 76 mobile layouts, sliders, all 168 configurations, both proof slices, audit picks and prior controls.")
