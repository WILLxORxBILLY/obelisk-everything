from playwright.sync_api import sync_playwright
from pathlib import Path
import sys,shutil
with sync_playwright() as pw:
    b=pw.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
    p=b.new_page(viewport={'width':1100,'height':1100});errors=[]
    p.on('pageerror',lambda e:errors.append(str(e)))
    p.set_content(Path('atlas.html').read_text())
    for i,name in enumerate(['intervals','centre','readout','papers']):
        p.locator('nav button').nth(i).click()
        assert not errors,errors
        for w in (360,1100):
            p.set_viewport_size({'width':w,'height':1100})
            assert p.evaluate('document.documentElement.scrollWidth<=innerWidth')
        if i==3:continue
        svg=p.locator('section:visible svg')
        assert svg.count()==1
        s=svg.evaluate('e=>e.outerHTML')+'\n'
        if '--write' in sys.argv:Path(name+'.svg').write_text(s)
        assert s==Path(name+'.svg').read_text()
        if '--inspect' in sys.argv:svg.screenshot(path='/workspace/scratch/'+name+'.png')
    assert p.locator('article').count()==70
    p.locator('#filter').fill('2612.35998')
    assert p.locator('article').count()==1
    p.locator('#filter').fill('')
    p.locator('#scope').select_option(label='record')
    assert p.locator('article').count()==2
    assert p.evaluate("""()=>arr(4).every(i=>{$('case').selectedIndex=i>>1;$('damage').checked=i%2;return intervals()===i%2})""")
    assert p.evaluate("""()=>arr(16).every(i=>{['b','u','v','names'].forEach((x,j)=>$(x).checked=!!(i&(1<<j)));let w=(i&6)?2:4*(i&1);return ''+lift()===[w,7-3*w,40-6*w].join()})""")
    assert p.evaluate("""()=>{let z=game();$('ref').checked=false;return Math.abs(z-.8535533905932737)<1e-12 && game()==.5}""")
    assert p.evaluate("""()=>arr(14).every(i=>{$('row7').selectedIndex=i%2;$('mult7').value=i>>1;return test7()===(i%2?0:4*(i>>1)%7)})""")
    assert not errors,errors
    b.close()
print('PASS three SVGs, four tabs, 360/1100 widths, 4 interval, 16 centre, 2 game cases, 14 seventh-root settings and paper filters')
