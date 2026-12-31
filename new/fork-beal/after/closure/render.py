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
    for i,name in enumerate(["sign","eliminate","walk","price","orbits","width","cube","taps","guard","mass","cnf","scope"]):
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
        for i in range(12):tab(i)
        print("PASS responsive",width)
    def click(name):
        page.get_by_role('button',name=name,exact=True).click()
        check()
    tab(0)
    tryall('p',9)
    tab(1)
    for k,n in enumerate([2,6,12]):
        page.evaluate("i=>pick('side',i)",k)
        select('depth',n-1)
    tab(2)
    for k,n in enumerate([66,168,412]):
        page.evaluate("i=>pick('side',i)",k)
        select('step',n-1)
        click('Jump to first 1')
        assert page.evaluate("N[st.side].seed[st.step]==='1'")
    tab(4)
    tryall("orbit",20)
    tryall("sw",5)
    tab(5)
    tryall("ordering",3)
    select("stage",129)
    assert page.evaluate('G.hard[0].paths.every(x=>x.children.reduce((a,b)=>a+b,0)===x.parent && x.children[x.accept]>0)')
    tab(6)
    tryall("la",16)
    tryall("lb",16)
    tryall("w",4)
    tab(7)
    tryall("square",10)
    tab(8)
    tryall("kind",13)
    tab(9)
    tryall("mass",19)
    click("Use optimum 1")
    assert page.evaluate("st.subset===1023")
    click("Slot 1")
    assert 'indistinguishable' in page.locator("#page").text_content()
    tab(10)
    tryall("cn",3)
    assert "Two extendible" in page.locator("#page").text_content()
    tab(11)
    print("PASS sign, derivative, G1 jump, ranks, 130 graph splits, affine controls, 10 squares, 13 faults, 19 mass thresholds and CNFs")
    browser.close()
