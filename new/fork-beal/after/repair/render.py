"""Deterministic static plates and offline interaction checks, adapted from 11."""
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
    for i,name in enumerate(['repair','features','blocks','groups','precision','growth','menu','limits']):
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
    def click(name):
        page.get_by_role('button',name=name,exact=True).click()
        check()
    tab(0)
    for i in range(8):
        select('policy',i)
        select('move',92 if i%2 else 0)
        assert page.evaluate("""() => {
          const r=R[st.policy],[x,y]=r.moves[st.move],imgs=document.querySelectorAll('#page svg')
          return imgs.length===2 && imgs[0].getBoundingClientRect().top===imgs[1].getBoundingClientRect().top &&
            document.querySelector('#page .word').textContent.includes(bits(x,10)+' ↔ '+bits(y,10)) &&
            r.permutation[y]===x && marks.every(k=>r.permutation[k]<256)
        }""")
    print('PASS 8 estimates, 16 swap selections and all relocated marks')
    tab(1)
    for i in range(3):
        page.evaluate("pick('terms',"+str(i)+")")
        tryall('shift',4)
        click('Shift by 1')
        assert 'eight terms' in page.locator('#page .note').first.inner_text()
    print('PASS 12 term and translation combinations')
    tab(2)
    for family in ['One leak per group','Two in one group']:
        click(family)
        for b in range(16):
            click('Prefix '+format(b,'04b'))
            assert page.evaluate("""() => {
              let a=(st.example?S.double:S.single).blocks[st.block]
              for(let i=0;i<64;i++){
                pick('seed',i)
                if(document.querySelector('#page article:last-of-type .word').textContent!==a.models[bits(i,6)])return false
              }
              return true
            }""")
        select('seed',0)
    print('PASS 32 actual restrictions and 2048 displayed models')
    tab(3)
    for i in range(4):
        page.evaluate("pick('inspect',"+str(i)+")")
        assert page.evaluate("""() => [...document.querySelectorAll('.matrix button')].every((b,i)=>{
            let B=i%9,J=Math.floor(i/9),t=st.inspect+1
            return b.classList.contains('red')===(4*t<=2*Math.min(B,t+J))})""")
        click("8,5")
        assert "Both colours" in page.locator('.note').first.inner_text()
        click("0,0")
        assert "safe to exclude" in page.locator('.note').first.inner_text()
    tryall('chosen',16)
    print('PASS 216 ambiguity cells and 16 comparator paths')
    tab(4)
    tryall('scale',9)
    for i in range(9):
        select('votes',i)
        tryall('allow',9)
        assert ('Every injection fails' in page.locator('.note').first.inner_text())==(i>5)
    print('PASS 9 sizes and 81 count and spill selections')
    tab(5)
    for i in range(3):
        click('W = '+str(i+1))
        click('Restore all zeros')
        assert page.evaluate("""() => O.chains[st.chain].records.every((r,x)=>{
           pick('mask',x)
           return document.querySelector('.note').classList.contains('warn')!==r.match
        })""")
        click('Restore all zeros')
        click('Flip cell 2')
        assert 'first new disagreement' in page.locator('.note').first.inner_text()
    print('PASS 784 growth tables and three reversals')
    tab(6)
    tryall('flaw',16)
    click('Initial tie')
    click('Change cell 3')
    assert 'despite the blocker' in page.locator('.note').first.inner_text()
    tab(7)
    tryall('topic',3)
    print('PASS 16 blocker states and three hypothesis views')
    browser.close()
