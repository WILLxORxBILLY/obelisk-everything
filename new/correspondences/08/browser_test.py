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
    for i,name in enumerate(['capture','verification','orders']):
        go(i)
        svg=pg.locator('section:visible svg')
        assert svg.count()==1,errors
        src=svg.evaluate('e=>e.outerHTML')+'\n'
        f=Path(name+'.svg')
        if '--write' in sys.argv:f.write_text(src)
        assert f.read_text()==src
        if '--inspect' in sys.argv:svg.screenshot(path='/workspace/scratch/q8/'+name+'.png')
        for width in (360,1080):
            pg.set_viewport_size({'width':width,'height':1150})
            assert pg.evaluate('document.documentElement.scrollWidth<=innerWidth')
    assert pg.evaluate('''()=>seq(4).every(i=>[true,false].every(v=>{
       $('case').selectedIndex=i;$('truth').checked=v;
       return String(capture())===['8,3','4,6','0,8',v?'2,5':'0,8'][i]
    }))''')
    assert pg.evaluate('''()=>seq(16).every(i=>{setClaim(i);return verify()===(i===6)})''')
    assert pg.evaluate('''()=>seq(7).every(i=>{ $('k').value=i+3;threshold();return orders()[0]===[4,10,26,56,120,246,502][i]})''')
    assert not errors,errors
    b.close()
print('PASS 3 SVG exports, widths 360/1080, 8 capture, 16 MMV and 7 threshold cases')
