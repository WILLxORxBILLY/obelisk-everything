from playwright.sync_api import sync_playwright
from pathlib import Path
import sys,shutil
with sync_playwright() as pw:
    b=pw.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
    pg=b.new_page(viewport={'width':1080,'height':1180})
    errors=[]
    pg.on('pageerror',lambda e:errors.append(str(e)))
    pg.set_content(Path('atlas.html').read_text())
    def go(i):pg.locator('nav button').nth(i).click()
    def title():return pg.locator('section:visible svg').text_content()
    def click(name):pg.get_by_text(name,exact=True).click()
    for i,name in enumerate(['audit','certificate','receipt']):
        go(i)
        svg=pg.locator('section:visible svg')
        assert svg.count()==1,errors
        src=svg.evaluate('e=>e.outerHTML')+'\n'
        f=Path(name+'.svg')
        if '--write' in sys.argv:f.write_text(src)
        assert f.read_text()==src
        if '--inspect' in sys.argv:svg.screenshot(path='/workspace/scratch/can/'+name+'.png')
        for width in (360,1080):
            pg.set_viewport_size({'width':width,'height':1150})
            assert pg.evaluate('document.documentElement.scrollWidth<=innerWidth')
    assert pg.evaluate('''()=>{for(let i=0;i<256;i++){setRoute(i);if(receipt()!==(i===0))return false}setRoute(-1);return receipt()}''')
    go(1)
    assert pg.evaluate('''()=>Object.keys(data).filter(k=>data[k].slots).every(k=>{
        $('case').value=k;return seq(62).every(i=>{choose(i+1);return certificate()===(data[k].good.includes(i+1)?(data[k].pairs&&!(k==='656'?[11,52]:[7,56]).includes(i+1)?2:0):1)})
    })''')
    go(0)
    pg.uncheck('#cond')
    assert '1728 / 4096' in title()
    pg.select_option('#rack','75')
    assert '0 / 4096' in title()
    assert not errors,errors
    b.close()
print('PASS 3 plates, widths 360 / 1080, 257 routes, 248 splits and both sampling rules')
