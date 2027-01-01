"""Deterministic static plates and offline interaction checks, adapted from 12."""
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
    page.set_default_timeout(4500)
    page.set_content((root/'atlas.html').read_text())
    page.evaluate('document.fonts.ready')
    check()
    for i,name in enumerate(["parents","matrix","probes","returns","clock","cost"]):
        tab(i)
        assert page.evaluate("() => [...document.querySelectorAll('select')].every(x=>Number(x.value)===st[x.id])")
        page.evaluate('document.activeElement.blur();scrollTo(0,0)')
        page.mouse.move(1,1)
        png=page.screenshot(full_page=True,animations='disabled')
        path=fig/(name+'.png')
        if write:path.write_bytes(png)
        assert path.read_bytes()==png,name
        print(name,len(png),'bytes')
# Interaction and responsive tests.
    tab(0)
    for i in range(6):
        select('mark',i)
        select('signs',i)
    select('mark',5)
    select('signs',0)
    s=page.locator('.stat strong').last.inner_text()
    select('signs',1)
    assert page.locator('.stat strong').last.inner_text()!=s
    for k in range(2):
        tab(1)
        select('rank',k)
        for i in range(16):
            page.locator('.tile').nth(i).click()
            assert page.evaluate('st.m')==i
            assert ('Refuse' in page.locator('.stat strong').last.inner_text())==(0<i<15)
            check()
        tab(2)
        page.get_by_text('Test the retained dual').click()
        assert 'answers differ' in page.locator('.note').inner_text()
        select('probe',7)
        assert 'answers agree' in page.locator('.note').inner_text()
    tab(3)
    page.get_by_text('Try the invisible reversal').click()
    assert 'reverses' in page.locator('.note').first.inner_text()
    select('root',1)
    tab(4)
    select('phase',511)
    page.get_by_text('Next phase →').click()
    assert page.evaluate('st.phase')==0
    for i in range(17):select('record',i)
    for width in [375,768]:
        page.set_viewport_size(dict(width=width,height=800))
        for i in range(6):tab(i)
        tab(2)
        if write and len(sys.argv)>2:page.screenshot(path=str(Path(sys.argv[-1])/("probe"+str(width)+".png")),full_page=True)
    browser.close()
    print('PASS six plates, 32 matrix selections, alias, visit, retained dual, clock wrap, 17 records, two mobile sizes')
