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
    for i,name in enumerate(['binding','batches','tile']):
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
    assert pg.evaluate('''()=>{for(let i=0;i<64;i++)for(let k=0;k<2;k++){
        $('keep').selectedIndex=k;$('p').value=i;$('q').value=(i*13+3)%64;$('amp').value=k?-24:24;if(!tile())return false
    }return true}''')
    pg.check('#wrong')
    go(1)
    assert pg.evaluate("""()=>runs.every(r=>{ $('rank').value=r.r;$('model').value=r.mode;return batches()===(r.mode==='burst')})""")
    pg.select_option('#model',value='burst')
    pg.fill('#more','1')
    assert 'Outside' in pg.locator('section:visible output').text_content()
    go(0)
    assert pg.evaluate('''()=>[0,1,2,3].every(r=>{ $('route').selectedIndex=r;return seq(6).every(i=>{$('lane').value=i;return binding().some(Boolean)===(r%2===0)})})''')
    assert not errors,errors
    b.close()
print('PASS 3 plates, widths 360 / 1080, 128 tile cases, 8 measured runs and 24 wiring cases')
