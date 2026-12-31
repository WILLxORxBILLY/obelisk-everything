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
    for i,name in enumerate(['moments','roots','cost']):
        go(i)
        svg=pg.locator('section:visible svg')
        assert svg.count()==1,errors
        src=svg.evaluate('e=>e.outerHTML')+'\n'
        f=Path(name+'.svg')
        if '--write' in sys.argv:f.write_text(src)
        assert f.read_text()==src
        if '--inspect' in sys.argv:svg.screenshot(path='/workspace/scratch/q7/'+name+'.png')
        for width in (360,1080):
            pg.set_viewport_size({'width':width,'height':1150})
            assert pg.evaluate('document.documentElement.scrollWidth<=innerWidth')
    assert pg.evaluate('''()=>[0,1].every(a=>{ $('model').selectedIndex=a;return seq(5).every(i=>{setOrder(i+1);return moments()===[8,4,2,1,1][i]})})''')
    assert pg.evaluate('''()=>seq(9).every(i=>seq(9).every(j=>{
      $('extra').value=i;$('h').value=j;let [bounded,safe]=roots();return bounded===(i%2===0&&i%(j+1)===0)&&safe===(i===0)
    }))''')
    assert pg.evaluate('''()=>[1,2,3].every(i=>{$('history').selectedIndex=i;return roots().every(q=>q===(i===3))})''')
    assert pg.evaluate('''()=>seq(5).every(i=>seq(4).every(j=>{
       $('rank').selectedIndex=i;$('batch').selectedIndex=j;let [a,b,c]=cost();return a>=b&&b>=c
    }))''')
    assert not errors,errors
    b.close()
print('PASS 3 exported plates, 360 and 1080 widths, 10 moment, 84 receipt, 20 cost settings')
