"""Deterministic static plates and offline interaction checks, adapted from 09."""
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
    for i,name in enumerate(['witness','pruning','rows','circuit','rank','residues','limits']):
        tab(i)
        assert page.evaluate("() => [...document.querySelectorAll('select')].every(x=>Number(x.value)===st[x.id])")
        page.evaluate('document.activeElement.blur();scrollTo(0,0)')
        page.mouse.move(1,1)
        png=page.screenshot(full_page=True,animations='disabled')
        path=fig/(name+'.png')
        if write:path.write_bytes(png)
        assert path.read_bytes()==png,name
        print(name,len(png),'bytes')
    assert page.evaluate("() => S.rows.filter(x=>!model(x).fail).length")==16
    print('PASS all 32 candidates, 16 full models')
    for w in [768,390,320]:
        page.set_viewport_size(dict(width=w,height=850))
        for i in range(7):tab(i)
        print('PASS all views at',w)
    tab(0)
    select('region',0)
    page.get_by_role('button',name='Reverse z').click()
    assert 'Rejected' in page.locator('#page').inner_text()
    page.get_by_role('button',name='Chosen witness').click()
    assert 'Verified' in page.locator('#page').inner_text()
    page.locator('summary').first.click()
    check()
    tab(1)
    for i in range(11):
        select('level',i)
        for h in range(13):
            page.evaluate('h=>pick("phase",h)',h)
            check()
    print('PASS all 143 threshold groups')
    tab(2)
    for i in range(2):
        select('test',i)
        select('limit',i)
        for j in range(16):
            page.locator('button.cell').nth(j).click()
            check()
    tab(3)
    page.locator('svg g[role=button]').first.click()
    assert page.evaluate('st.graph')==853
    for i in range(14):select('dim',i)
    tab(4)
    for i in range(9):select('order',i)
    select('wrong',1)
    assert '37 false' in page.locator('#page').inner_text()
    tab(5)
    for i in range(8):
        select('sign',i)
        for j in range(2):select('flip',j)
    tab(6)
    select('k',4)
    print('PASS sparse errors, graph sizes, sharp rank, illegal candidates, residue signs and list bounds')
    browser.close()
