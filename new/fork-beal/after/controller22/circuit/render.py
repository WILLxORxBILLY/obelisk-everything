"""Replay every wire against Python and inspect rendered controls."""
import sys,hashlib
from pathlib import Path
from playwright.sync_api import sync_playwright
root=Path(__file__).resolve().parent
sys.path.insert(0,str(root))
import build
S,N,digests=build.read()
errors=[]
with sync_playwright() as pw:
    browser=pw.chromium.launch(executable_path='/usr/bin/chromium')
    print('Chromium',browser.version)
    p=browser.new_page(viewport=dict(width=1380,height=960))
    p.on('pageerror',lambda e:errors.append(str(e)))
    p.set_content((root/'index.html').read_text())
    p.evaluate('document.fonts.ready')
    p.set_default_timeout(3000)
    assert not errors,errors
    png=p.screenshot(full_page=True,animations='disabled')
    plate=root/'plate.png'
    if '--write' in sys.argv:plate.write_bytes(png)
    assert png==plate.read_bytes()
    print('plate.png',len(png),hashlib.sha256(png).hexdigest())
    assert p.evaluate('digests')==digests
    data=p.evaluate('names.map(k=>[k,S.flatMap(s=>[0,1,2,3,4].map(j=>values(N[k],s.id,j).join("")))])')
    assert len(data)==14
    num=0
    for k,rows in data:
        n=N[k]
        assert rows==[f'{build.wirevalues(s,a,n,S):0{35+n["price"]}b}'[::-1] for s in S for a in range(5)]
        num+=sum(map(len,rows))
    print('PASS',num,'wire bits across all 5950 runs')
    def check():
        bad=p.evaluate('''[...document.querySelectorAll("body,main,nav,section,button,details,#inspect,footer,select,p")].filter(n=>n.scrollWidth>n.clientWidth+1).map(n=>[n.tagName,n.innerText.slice(0,28),n.scrollWidth,n.clientWidth])''')
        assert not bad,bad[:5]
        assert not errors,errors
        bars=p.evaluate('''Array.from(document.querySelectorAll(".row"),e=>[e.firstChild.textContent,e.querySelector(".bar").getBoundingClientRect().width,Array.from(e.querySelectorAll(".bar span"),s=>s.getBoundingClientRect().width),+e.lastChild.textContent])''')
        assert len(bars)==14
        for k,w,widths,total in bars:
            n=N[k]
            assert n['price']==total and w>0 and len(widths)==3
            assert all(abs(t*w/70-z)<.03 for t,z in zip([min(len(n['Q']),27),n['rank']-9-min(len(n['Q']),27),sum(n['mixed'])],widths))
    check()
    assert p.locator('#route').inner_text().endswith('Accepted')
    p.locator('#inspect button').nth(4).click()
    assert p.locator('#inspect h3').inner_text().startswith('p43 = 1')
    p.locator('#go').click()
    assert p.locator('#state').input_value()=='5'
    p.locator('#go').click()
    assert p.locator('#state').input_value()=='5'
    p.locator('#state').select_option(index=0)
    p.locator('#offer').select_option(index=0)
    assert p.locator('#route').inner_text().endswith('Accepted')
    for j,(k,rows) in enumerate(data):
        p.locator('.row').nth(j).click()
        shown=p.evaluate('Array.from(document.querySelectorAll(".wire b"),b=>b.textContent).join("")')
        assert shown==rows[0]
        p.locator('#ps button').last.click()
        assert p.locator('#inspect h3').inner_text().startswith('p'+str(N[k]['price']-1)+' =')
    print('PASS landing offer, p43, step and refusal, all design selectors and displayed bits at state 0 offer A')
    for dim in [1380,1024,768,360,320]:
        p.set_viewport_size(dict(width=dim,height=820))
        p.evaluate('document.querySelectorAll("details").forEach(d=>d.open=true)')
        p.locator('#state').select_option(index=9)
        p.locator('#offer').select_option(index=2)
        p.locator('#x2').click()
        check()
        p.locator('#design').select_option(index=0)
        p.locator('#y15').click()
        check()
        print('PASS bar lengths, labels and bounds at',dim)
    browser.close()
