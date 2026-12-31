"""Deterministic static plates and offline interaction checks, adapted from 10."""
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
    for i,name in enumerate(['recognition','access','votes','overlap','triples','cost','bases','limits']):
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
        for i in range(8):tab(i)
        print("PASS responsive",width)
    tab(0)
    for name in ['Contradiction','Satisfiable']:
        page.get_by_role("button",name=name).click()
        tryall('witness',10)
        select('witness',4)
        assert ('Rare error' in page.locator('#page').inner_text())==(name=='Satisfiable')
    print("PASS both gate settings and 20 saved models")
    tab(1)
    for i in range(5):
        select('syntax',i)
        tryall('tapes',5)
    tryall('slice',4)
    print("PASS 25 resource settings and 4 slice dimensions")
    tab(2)
    for i in range(2):
        select('rotation',i)
        for j in range(4):
            select('disclose',j)
            tryall('seed',16)
    print('PASS 128 vote and witness states')
    tab(3)
    tryall('phase',9)
    page.get_by_role("button",name="Reverse overlap").click()
    check()
    assert "768" in page.locator('#page').inner_text()
    tab(4)
    page.get_by_role("button",name="Suffix 111111").click()
    check()
    tryall('point',64)
    print('PASS chart history, veto and 64 XOR counts')
    tab(5)
    tryall('scale',8)
    page.get_by_role("button",name="Eight-bit audit").click()
    tryall('degree',9)
    print('PASS 8 population sizes and 9 exact degree ranks')
    tab(6)
    tryall('step',24)
    assert 'Safe exclusion of 1' in page.locator('#page').inner_text()
    page.get_by_role("button",name="Ten-error reversal").click()
    tryall('badstep',10)
    assert 'Wrong exclusion' in page.locator('#page').inner_text()
    page.get_by_role("button",name="Call 3",exact=True).click()
    check()
    print('PASS 34 field basis calls, safe exclusion and reversal')
    browser.close()
