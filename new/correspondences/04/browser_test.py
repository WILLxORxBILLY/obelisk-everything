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
    for i,name in enumerate(['trace','graph','decode']):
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
    assert pg.evaluate('''()=>{for(let d of code.valid.concat(code.false))for(let i=0;i<10;i++){
      $('cand').value=d;$('flip').value=i;if(!trace())return false}return true}''')
    assert pg.evaluate('''()=>{for(let name of ['cycle','panel'])for(let k=0;k<6;k++)for(let i=0;i<32;i++){
      $('layer').value=name;$('erase').value=k;$('msg').value=i;if(!decode())return false}return true}''')
    pg.check('#hide')
    assert 'Sign mismatch' in pg.locator('section:visible output').text_content()
    click('Next arm');click('Undo')
    go(1)
    for i,rank in enumerate([5,4,4]):
        click(['Cycle','Star','Two groups'][i])
        pg.locator('#toggles button').first.click()
        assert pg.evaluate('graph()')==rank
    go(0);click('Jump to a false twin')
    assert 'Refuse' in title()
    assert not errors,errors
    b.close()
print('PASS 3 plates, 360 / 1080 px, 520 paths, 384 decoded states, reflection, cuts, refusal')
