"""Deterministic static plates and offline interaction checks, adapted from 08."""
from pathlib import Path
from playwright.sync_api import sync_playwright
import sys
root=Path(__file__).resolve().parent
fig=root/'figures'
write='--write' in sys.argv
if write:fig.mkdir(exist_ok=True)
errors=[]
def check():
    assert not errors,errors
    bad=page.evaluate("""[...document.querySelectorAll('body,.box,button,.stat,td,th,select,.bits,.matrix')].filter(x=>x.scrollWidth>x.clientWidth+1).map(x=>[x.tagName,x.textContent.slice(0,35),x.scrollWidth,x.clientWidth])""")
    assert not bad,bad
def tab(i):
    page.locator('nav button').nth(i).click()
    check()
    assert page.evaluate('section')==i
def select(name,v):
    page.locator('#'+name).select_option(str(v))
    check()
with sync_playwright() as pw:
    browser=pw.chromium.launch(executable_path='/usr/bin/chromium')
    print('Chromium',browser.version)
    page=browser.new_page(viewport=dict(width=1200,height=800))
    page.on('pageerror',lambda e:errors.append(str(e)))
    page.set_content((root/'atlas.html').read_text())
    page.evaluate('document.fonts.ready')
    check()
    for i,name in enumerate(['circuit','rank','parity','ports','budget','history','scope']):
        tab(i)
        assert page.evaluate("() => [...document.querySelectorAll('select')].every(x=>Number(x.value)===st[x.id])")
        page.evaluate('document.activeElement.blur();scrollTo(0,0)')
        page.mouse.move(1,1)
        png=page.screenshot(full_page=True,animations='disabled')
        path=fig/(name+'.png')
        if write:path.write_bytes(png)
        assert path.read_bytes()==png,name
        print(name,len(png),'bytes')
    assert page.evaluate("""() => S.rows.reduce((n,t)=>n+(checkModel(t).fail===0),0)""")==256
    assert page.evaluate("""()=> U.cases.every(t=>!t.enabled||checkModel(t).m===t.model)""")
    print('PASS 512 candidate models, all stored positive assignments')
    for w in [768,390,320]:
        page.set_viewport_size(dict(width=w,height=850))
        for i in range(7):tab(i)
        print('PASS 7 views at',w)
    tab(0)
    page.locator('.bits button').last.click()
    page.locator('.trace button').nth(129).click()
    page.get_by_role('button',name='Load branch witness').click()
    assert 'Verified' in page.locator('#page').inner_text()
    page.get_by_role('button',name='Reverse z').click()
    assert 'Rejected' in page.locator('#page').inner_text()
    check()
    tab(1)
    for j in range(8):
        select('route',j)
        for c in range(4):select('cut',c)
    page.locator('summary').click()
    check()
    tab(2)
    select('u',63)
    select('v',63)
    assert 'product sum is 6' in page.locator('#page').inner_text()
    tab(3)
    for j in range(4):select('record',j)
    select('record',1)
    assert 'No enabled' in page.locator('#page').inner_text()
    select('kind',1)
    tab(4)
    select('h',6)
    select('k',0)
    assert 'Impossible' in page.locator('#page').inner_text()
    select('k',16)
    select('p',10)
    select('e',10)
    select('dt',0)
    assert 'recoverable' in page.locator('#page').inner_text()
    tab(5)
    select('steps',4)
    assert 'Every effective' in page.locator('#page').inner_text()
    tab(6)
    select('which',1)
    print('PASS 32 ranked grids, overflow, parity correction, empty port, shared copy, budgets, reserve and suffix controls')
    browser.close()
