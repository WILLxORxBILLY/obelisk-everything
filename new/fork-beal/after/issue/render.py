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
    for i,name in enumerate(['policy','schedules','witness','query','capacity','alignment','turns','cover','scope']):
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
        for i in range(9):tab(i)
        print("PASS responsive",width)
    def click(name):
        page.get_by_role('button',name=name,exact=True).click()
        check()
    tab(0)
    tryall('history',28)
    click('Request 20')
    assert page.locator('.tile.bad').count()==5
    tab(1)
    assert page.evaluate("""() => O.batch.table.every((r,i)=>{
        pick('batch',i)
        if(!r)return document.querySelector('.note').textContent.includes('cannot occur')
        return r.answers.every((h,j)=>{
            pick('last',j)
            return document.querySelector('.note').textContent.includes('law '+h+' ')
        })
    })""")
    click('Reset to 1')
    click('Reply 1')
    assert 'cannot occur' in page.locator('.note').inner_text()
    print('PASS 28 real instructions, 424 decodes, 22 infeasible branches')
    tab(2)
    tryall('variant',16)
    click('Empty')
    assert 'Infeasible' in page.locator('.note').inner_text()
    click('Entry 10')
    assert 'word 10' in page.locator('.note').inner_text()
    tab(3)
    click('Remove the second')
    assert 'Both colours' in page.locator('.note').inner_text()
    for i,name in enumerate(['Binary','Ternary']):
        click(name)
        tryall('call',3+i)
    print('PASS 16 predicates, short-query reversal and 7 full-size calls')
    tab(4)
    for i,n in enumerate([10,18,28,54]):
        select('scale',i)
        tryall('step',n)
        click('Final decision')
        assert 'Choose 1' in page.locator('.note').inner_text()
    tab(5)
    for i in range(4):
        select('arm',i)
        tryall('shear',i+2)
        assert 'involution' in page.locator('.note').first.inner_text()
    print('PASS 110 charged capacity steps and 14 matching controls')
    tab(6)
    for name,n in [('NOT',7),('AND',14),('NAND',20)]:
        click(name)
        tryall('frame',n)
    tab(7)
    for i in range(6):
        select('kind',i)
        tryall('depth',4)
    tab(8)
    tryall('topic',4)
    print('PASS 41 schedule cuts, 24 inspections and 4 dependency views')
    browser.close()
