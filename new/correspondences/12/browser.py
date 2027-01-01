import shutil,sys
from pathlib import Path
from playwright.sync_api import sync_playwright
sys.path.insert(0,str(Path(__file__).resolve().parent))
from models import *
with sync_playwright() as pw:
    c=pw.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
    p=c.new_page();errors=[]
    p.on('pageerror',lambda e:errors.append(str(e)))
    p.set_content(Path('atlas.html').read_text())
    for i,name in enumerate(['routes','meter','shift']):
        p.locator('nav button').nth(i).click()
        for width in [360,1100]:
            p.set_viewport_size({'width':width,'height':1000})
            assert p.evaluate('document.documentElement.scrollWidth<=innerWidth')
        svg=p.locator('section:visible svg')
        s=svg.evaluate('e=>e.outerHTML')+'\n'
        if '--write' in sys.argv:
            Path(name+'.svg').write_text(s)
            svg.screenshot(path='/tmp/twelve'+name+'.png')
        assert s==Path(name+'.svg').read_text()
    r=p.evaluate('data.plans.map((q,i)=>data.words.map(w=>run(i,w).map(x=>[x.after[7],x.p])))')
    for trial in r:
        for (w,g,s),rows in zip(words(),trial):
            assert [r[0] for r in rows]==g[1:5]+g[4:] and rows[-1][1]==s
    for i,V in enumerate([[2,8,16,128],[13,11,16,128]]):
        assert p.evaluate("i=>{$('tag').selectedIndex=i;return shifts.map(z=>{$('shift').value=z;return shifted()})}",i)==[[b(z,x) for x in V] for z in range(256) if not any(b(z,h) for h in H)]
    p.locator('nav button').first.click();p.locator('#fault').check()
    assert 'observations differ: no' in p.locator('#p0').inner_text()
    p.locator('#twin').check();assert 'replacement' in p.locator('#o0').inner_text()
    assert not errors,errors
    c.close()
print('PASS plates, widths, 440 histories, 32 shifts, phase and identity controls')
