"""Offline behavioral tests of the rendered instrument."""
from pathlib import Path
import os,json
from importlib.metadata import version
from playwright.sync_api import sync_playwright
assert __debug__
with sync_playwright() as pw:
    b=pw.chromium.launch(executable_path=os.environ.get('CHROMIUM','/usr/bin/chromium'),args=['--no-sandbox'])
    print('Chromium',b.version,'Playwright',version('playwright'))
    p=b.new_page(offline=True)
    p.set_default_timeout(5000)
    errors=[];p.on('pageerror',lambda e:errors.append(str(e)))
    p.set_content(Path('index.html').read_text())
    ev=p.evaluate
    def tab(s):p.locator('[data-tab='+s+']').click()
    assert not errors,errors
    for w in [320,390,755,1180]:
        p.set_viewport_size(dict(width=w,height=1050))
        for c in ('light','dark'):
            p.emulate_media(color_scheme=c)
            for k in ['defect','routes','panels','law']:
                tab(k)
                assert ev('document.documentElement.scrollWidth<=innerWidth'),(w,c,k)
    p.locator('#survivor').click()
    assert ev('active().code===656 && e("sample").textContent.endsWith("Scalar 1")')
    assert ev('''()=>trials.every(t=>{
        show(t.code)
        if(e('graph').querySelectorAll('line').length!==(t.fail?9:0))return false
        return arr(64).every(x=>{
          let failed=arr(6).some(i=>{let r=compute(x,1<<i);return r!==compute(x,r)})
          return failed===t.bad.includes(x)&&failed===e("tests").children[x].classList.contains('bad')
        })
    })''')
    tab('panels')
    for n in range(6,10):
        p.locator('#n').select_option(str(n))
        assert ev('cover()')
        p.locator('#pairs button[aria-pressed=true]').first.click()
        assert ev('!cover() && e("missing").querySelectorAll("line").length===9')
        p.locator('#optimal').click()
    tab('routes')
    from routing import modes,run
    for size,n in [('six',6),('eight',8)]:
        p.locator('#size').select_option(size)
        for name,(F,G,W) in modes(n).items():
            p.locator('#mode').select_option(name)
            for x,y in [(3,1),(7,12),(1,3),(2**n-1,31),(0,11)]:
                v=ev('''([x,y])=>{e('selector').value=x;e('input').value=y;return route()}''',[x,y])
                def f(a,b):return run(F,G,W,a,b)
                a=f(x,y);u=(1<<n)-1
                assert v==[f(u,y),a,f(x,a),f(x^u,y)^a^f(u,y)]
        if n==8:
            p.locator('#mode').select_option('extra')
            assert [t.split()[-1] for t in p.locator('#challenge button').all_text_contents()]==['Pass','Pass','Fail']
            p.locator('#challenge button').last.click()
            assert ev('num("selector")===71')
        p.locator('#mode').select_option('clone')
        assert 'copy' in p.locator('#explain').inner_text()
    assert not errors,errors
    b.close()
print('Offline UI. 52 products × 64 selectors, 4 panel deletions, 2 banks × 7 wirings and a copy. Light/dark at 320/390/755/1180.')
