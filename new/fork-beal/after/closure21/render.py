"""Deterministic static plates and offline interaction checks, adapted from Reports 12 and 20."""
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
    page.locator('#'+name).select_option(index=v)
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
    for i,name in enumerate(["closure","five","colors","sign","orbit","tape","prefix"]):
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
    cases=[[('omit',[0,1,2,3])],[('mode',[1,2,0,1]),('signal',[0,1,2,3,4])],
           [('level',range(6)),('clique',[0,6,8,729])],[('undo',[1,0]),('block',[11,0]),('mask',[1,2,3])],
           [('focus',[0,12,63,51]),('policy',[2,1,0])],[('reg',[125,127,0]),('degree',range(7)),('bank',range(4))],[('position',[0,4,38,230]),('view',range(4))]]
    for width in [1200,360]:
        page.set_viewport_size(dict(width=width,height=820))
        for i,controls in enumerate(cases):
            tab(i)
            for key,values in controls:
                for v in values:
                    select(key,v)
                    assert page.evaluate('st.'+key)==v,(width,i,key,v,page.evaluate('st'))
            if i==0:
                select('omit',0)
                assert page.locator('.stat strong').first.inner_text()=='5'
            if i==1:
                select('signal',0)
                assert '0 ↔ 1' in page.inner_text('#page')
                select('signal',2)
                assert 'passes' in page.inner_text('#page')
            if i==4:
                page.locator('.tile').nth(12).click()
                assert page.evaluate('st.focus')==12
                select('policy',2)
                assert page.locator('.stat strong').first.inner_text()=='32'
            if i==6:
                select('position',4)
                select('view',1)
                assert page.locator('.stat strong').last.inner_text()=='2'
                select('view',2)
                assert page.locator('.stat strong').last.inner_text()=='1'
            if i==5:
                select('degree',4)
                assert page.locator('.stat strong').nth(1).inner_text()=='124'
                select('degree',5)
                assert page.locator('.stat strong').nth(1).inner_text()=='128'
            check()
        print('Interactive states and overflow PASS at',width)
    browser.close()
