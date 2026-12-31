import shutil,sys
from pathlib import Path
from playwright.sync_api import sync_playwright
with sync_playwright() as pw:
    b=pw.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
    p=b.new_page()
    errors=[]
    p.on('pageerror',lambda e:errors.append(str(e)))
    p.set_content(Path('atlas.html').read_text())
    for i,name in enumerate(['loop','reference','ports','contacts']):
        p.locator('nav button').nth(i).click()
        for w in (360,1100):
            p.set_viewport_size({'width':w,'height':1100})
            assert p.evaluate('document.documentElement.scrollWidth<=innerWidth')
        svg=p.locator('section:visible svg')
        s=svg.evaluate('e=>e.outerHTML')+'\n'
        if '--write' in sys.argv:
            Path(name+'.svg').write_text(s)
            svg.screenshot(path='/tmp/'+name+'.png')
        assert s==Path(name+'.svg').read_text()
    assert p.evaluate("""()=>A(8).every(t=>A(4).every(j=>A(10).every(k=>{$('gauge').value=k;return loop(t,j)==7*G(t,j)})))""")
    assert p.evaluate("""()=>A(8).every(t=>pairs.every(s=>{$('active').value=s;return scan(t)==(t?1:6)}))""")
    assert p.evaluate("""()=>A(101).every(i=>{$('pop').value=i;return Math.abs(pulse(1,0)-4*i*(100-i)/10000)<1e-10})""")
    assert p.evaluate("""()=>A(16).every(m=>A(4).every(k=>{$('cross').value=m;$('link').value=k;return contact()==(k==1?32:0)}))""")
    assert p.evaluate("""()=>{$('rank').selectedIndex=1;return contact()==0}""")
    assert not errors,errors
    b.close()
print('PASS 4 plates, desktop/mobile, 320 gauge cases, 48 installations and 101 splitter settings, 65 chart settings')
