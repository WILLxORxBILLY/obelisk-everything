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
    for i,name in enumerate(["atoms","compile","force","cross","width","feedback","panel","holdout","packed"]):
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

    # Return to a reproducible viewport. Exercise all controls and cross-check the live DOM.
    page.set_viewport_size(dict(width=1200,height=800))
    tab(0)
    tryall('atom',8)
    tryall('world',4)
    tab(1)
    assert page.evaluate("""() => D.normal.answers.every((n,i)=>{
       pick('lane',i)
       return parseInt(document.querySelector('tbody tr:last-child td:last-child').textContent,2)===n
    })""")
    click('6 dimensions / reject')
    page.evaluate('document.activeElement.blur();scrollTo(0,0)')
    page.mouse.move(1,1)
    reject=page.screenshot(full_page=True,animations='disabled')
    if write:(fig/'reject.png').write_bytes(reject)
    assert (fig/'reject.png').read_bytes()==reject
    assert 'XOR = 1' in page.locator('#page').inner_text()
    tab(2)
    assert page.evaluate("""() => arr(27).every(i=>{
        st.ap=i%3;st.aq=Math.floor(i/3)%3;pick('ar',Math.floor(i/9))
        const s=[st.ap,st.aq,st.ar], r=S.records.find(o=>o.observe===s.map((x,i)=>x?'pqr'[i]:'').join('')).fibres[s.filter(Boolean).map(x=>x-1).join('')]
        const cells=[...document.querySelectorAll('.stat strong')].map(x=>x.textContent)
        return +cells[0]===r.size && (r.size?+cells[1]===r.extra:cells[1]==='—') && cells[2]===(typeof r.force==='number'?'forced '+r.force:r.force)
    })""")
    tab(3)
    tryall('gate',3)
    tryall('focus',4)
    tab(4)
    tryall('path',8)
    tab(5)
    assert page.evaluate("""() => D.unit.every((u,k)=>{
        pick('unit',k)
        return u.receipts.every((r,i)=>{
            pick('uword',i)
            let [a,b]=r.queries,w=u.tree[1+a][1+b]
            return inner(w,r.s.reduce((t,x,j)=>t|(x<<j),0))===r.bit &&
            document.querySelectorAll('.rule b')[2].textContent.endsWith('→ '+r.bit)
        })
    })""")
    tab(6)
    tryall('probe',7)
    tryall('source',9)
    assert 'agrees with the zero candidate' in page.locator('#page').inner_text()
    tab(7)
    tryall('h',16)
    tryall('trials',17)
    assert page.evaluate("()=>document.querySelector('.panel small').textContent==='0.00%'")
    page.set_viewport_size(dict(width=320,height=830))
    for i in range(9):tab(i)
    tab(8)
    tryall("run",4)
    tryall("par",8)
    print("PASS 10 plates, 68 compiled vectors, 27 fibres, 48 feedback leaves and navigation")
    browser.close()
