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
    page.set_content((root/'atlas.html').read_text())
    page.evaluate('document.fonts.ready')
    check()
    for i,name in enumerate(['budget','prices','weights','graphs','matching','contact','sparse','cube','limits','boost']):
        tab(i)
        assert page.evaluate("() => [...document.querySelectorAll('select')].every(x=>Number(x.value)===st[x.id])")
        page.evaluate('document.activeElement.blur();scrollTo(0,0)')
        page.mouse.move(1,1)
        png=page.screenshot(full_page=True,animations='disabled')
        path=fig/(name+'.png')
        if write:path.write_bytes(png)
        assert path.read_bytes()==png,name
        print(name,len(png),'bytes')
    def tryall(key,n):
        for v in range(n):
            page.evaluate("([k,v])=>pick(k,v)",[key,v])
            check()
    for width in [810,768,390,320]:
        page.set_viewport_size(dict(width=width,height=820))
        for i in range(10):tab(i)
        print("PASS responsive",width)
    def click(name):
        page.get_by_role('button',name=name,exact=True).click()
        check()
    tab(0)
    select('charge',2)
    select('run',1)
    select('step',189)
    select('charge',1)
    assert 'Over' in page.locator('#page').inner_text()
    tab(1)
    tryall('poly',3)
    tryall('sub',2)
    tab(2)
    click('Inspect 00000000')
    click('Parent')
    click('Root')
    click('Child 1')
    tab(3)
    tab(4)
    tryall('rank',9)
    tryall('sample',32)
    tryall('packet',2)
    tab(5)
    tryall('rails',16)
    tryall('mode',3)
    select('site',62)
    tab(6)
    tryall('cube',6)
    tryall('stream',7)
    tab(7)
    tryall('topic',4)
    tab(8)
    tryall('topic',4)
    print('PASS branch changes, free leaf, 32 packet patterns, 16 installed circuits, sparse reversals and cube')
    tab(9)
    tryall('walk',3)
    tryall('round',6)
    print('PASS all six cuts and three arities')
    browser.close()
