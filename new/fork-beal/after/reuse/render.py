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
    for i,name in enumerate(["challenge","custody","split","cost","eliminate","four","cnf","forgery","audit","collision","excess","receiver","fold"]):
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
        for i in range(13):tab(i)
        print("PASS responsive",width)
    def click(name):
        page.get_by_role('button',name=name,exact=True).click()
        check()
    tab(0)
    tryall('n',2)
    tryall('panel',2)
    tryall('model',2)
    tab(1)
    tryall('test',14)
    tab(2)
    for i in range(9):
        select('sample',i)
        select('step',page.locator('#step option').count()-1)
    tab(3)
    select('rank',125)
    tab(4)
    tryall('ctrl',37)
    tab(5)
    tryall('face',2)
    tab(6)
    tryall('cn',3)
    tryall('variant',2)
    tab(7)
    tryall('n',2)
    tryall('who',2)
    print('PASS native routes, split traces, inference panels, fourth moments and literal SAT controls')
    tab(8)
    tryall('gap',6)
    tryall('mode',2)
    tryall('trials',15)
    tab(9)
    tryall('gap',6)
    tryall('gx',32)
    tab(10)
    tryall('twin',3)
    tryall('seed',64)
    tryall('second',64)
    tab(11)
    for i in range(4):
        select('bank',i)
        select('calls',page.locator('#calls option').count()-1)
    tab(12)
    tryall('sz',5)
    print('PASS rejection rates, collision fibres, 64 launch masks in both legs, 4 receivers and 5 cut sizes')
    browser.close()
