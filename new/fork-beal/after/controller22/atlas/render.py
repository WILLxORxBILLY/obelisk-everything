"""Verify displayed transition data, coarse and raw charts and every offer trace."""
import sys, json, hashlib
from pathlib import Path
from playwright.sync_api import sync_playwright
root=Path(__file__).resolve().parent
ds=json.loads((root.parent/'rows.json').read_text())
S,P,F=ds['states'],ds['words'],ds['signed'][-1]
ABC='ABCDE'
errors=[]
with sync_playwright() as pw:
    browser=pw.chromium.launch(executable_path='/usr/bin/chromium')
    print('Chromium',browser.version)
    page=browser.new_page(viewport=dict(width=1380,height=1024))
    page.on('pageerror',lambda e: errors.append(str(e)))
    page.set_content((root/'index.html').read_text())
    page.set_default_timeout(6000)
    page.evaluate('document.fonts.ready')
    assert not errors,errors
    png=page.screenshot(full_page=True,animations='disabled')
    file=root/'plate.png'
    if '--write' in sys.argv:file.write_bytes(png)
    assert file.read_bytes()==png
    print('plate.png',len(png),hashlib.sha256(png).hexdigest())
    assert page.locator('#counts b').all_text_contents()==['425','116','18','309']
    def check():
        bad=page.evaluate('''[...document.querySelectorAll("body,main,section,aside,td,th,button,details,table,footer")].filter(n=>n.scrollWidth>n.clientWidth+1).map(n=>[n.tagName,n.innerText.slice(0,28),n.scrollWidth,n.clientWidth])''')
        assert not bad,bad[:5]
        assert not errors,errors
        ticks=page.evaluate('''Array.from(document.querySelectorAll('.track'),e=>[e.clientWidth,e.firstElementChild.getBoundingClientRect().width,e.getBoundingClientRect().width])''')
        assert len(ticks)==5
        for j,(_,w,v) in enumerate(ticks):
            assert v>0 and abs(w-v*sum(s['next'][j]!=s['id'] for s in S)/85)<.03
    check()
    actual=page.evaluate('''Array.from(document.querySelectorAll('.matrix button'),e=>[e.id,e.className,e.textContent])''')
    expected=[]
    for i,s in enumerate(S):
        for j,d in enumerate(s['next']):
            trap=s['words'][0]+ABC[j] in ds['traps']
            expected.append([f'k{i}-{j}',('trap'if trap else 'refuse') if i==d else 'still' if s['grade']==S[d]['grade'] else 'hit',
                             ('×' if trap else '–') if i==d else str(d)])
    assert actual==expected and len(actual)==425
    # Check every prefix by offer directly against the original row numbers.
    result=page.evaluate('''()=>{
      const out=[]
      for(let m=0;m<231;m++)for(let j=0;j<5;j++){
        choose(m,j)
        const r=el("record").tBodies[0].rows
        const fields=Array.from(r,x=>[x.cells[1].textContent,x.cells[2].textContent])
        const a=+el('state').value,shape=el('proposal').className
        const h=Array.from(el('trail').children,b=>+b.dataset.index)
        applyOffer()
        const last=el("route").tBodies[0].lastElementChild
        out.push([a,+el('state').value,+el('raw').value,shape,h,fields,Array.from(last.cells,x=>x.textContent)])
      }
      return out
    }''')
    def fields(i):
        s=S[F[i]]
        mask=lambda m:' '.join(a for j,a in enumerate('ABCD')if m>>j&1)or'∅'
        return list(map(str,[i,s['grade'],mask(s['o']),mask(s['c']),'yes'if s['e']else'no',s['s'],
            *(f'{x:04b}'for x in s['z']),('negative'if s['sign']else'positive') if s['done']else'pending']))
    assert len(result)==1155
    for t,r in enumerate(result):
        m,j=divmod(t,5)
        h=P[m]+ABC[j]
        n=P.index(h) if h in P else m
        shown=[F[m],F[n],n,expected[5*F[m]+j][1],[k for k,z in enumerate(F) if z==F[m]],
               [list(x) for x in zip(fields(m),fields(n))],
               [str(F[m]),ABC[j],'refused'if n==m else'accepted',str(F[n]),str(n)]]
        assert r==shown,(t,r,shown)
    print('PASS 425 categorical cells, 1155 raw offer outcomes with all fields and path endpoints')
    for dim in [1380,1024,768,360,320]:
        page.set_viewport_size(dict(width=dim,height=820))
        page.locator('#inspect').evaluate('e=>e.open=true')
        page.locator('main>section:last-of-type details').evaluate('e=>e.open=true')
        page.locator('#k3-2').click()
        assert page.locator('#proposal').get_attribute('class')=='trap'
        page.locator('#advance').click()
        assert page.locator('#state').input_value()=='3'
        page.locator('#state').select_option(index=4)
        page.locator('#offer').select_option(index=4)
        page.locator('#trail button').nth(1).click()
        assert page.locator('#raw').input_value()=='119'
        page.locator('#advance').click()
        assert page.locator('#raw').input_value()=='120'
        page.locator('#raw').select_option(index=9)
        assert page.locator('#trail button').count()==28
        check()
        page.locator('#start').click()
        assert page.locator('#raw').input_value()=='0'
        check()
        print('PASS controls, labels, bounds and bar lengths at',dim)
    browser.close()
