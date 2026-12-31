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
    for i,name in enumerate(["eliminate","grids","covers","choose","decode","necessity","custody","order","force","cube","scope"]):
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
        for i in range(11):tab(i)
        print("PASS responsive",width)
    def click(name):
        page.get_by_role('button',name=name,exact=True).click()
        check()
    tab(0)
    click("190-bit reply input")
    select("step",189)
    click("52-bit reply input")
    select("step",6)
    assert "Exact sum" in page.locator("#page").text_content()
    tab(1)
    for i,n in enumerate((27,123,291)):
        page.evaluate("v=>pick('side',v)",i)
        select("level",n-1)
        select("level",3)
    tab(2)
    tryall("scale",12)
    tab(3)
    tryall("mask",32)
    tryall("banks",2)
    tab(4)
    tryall("shot",18)
    tryall("tick",5)
    for i in [5,6]:
        tab(i)
        for plan in range(4):
            select("plan",plan)
            for slot in range(10):
                select("slot",slot)
                if i==6:
                    for kind in range(3):
                        page.evaluate("v=>pick('kind',v)",kind)
                        check()
                        assert page.locator(".stat strong").last.inner_text()==("Accept" if kind==2 else "Reject")
    tab(7)
    tryall("stream",6)
    tab(8)
    tryall("model",5)
    tab(9)
    tryall("block",10)
    for t in range(3):
        page.evaluate("t=>pick('topic',t)",t)
        tryall("sw",16)
    click("Constant")
    click("Signs 1100")
    assert 'All four words occur oddly' in page.locator('#page').inner_text()
    click("First pair = 00")
    assert 'Full support survives' in page.locator('#page').inner_text()
    click("First AND")
    assert 'omits' in page.locator('#page').inner_text()
    tab(10)
    print('PASS mobile interactions, 32 masks, 18 decodes, 40 neighbours, 120 guards, 5 CNFs, 48 record tests')
    browser.close()
