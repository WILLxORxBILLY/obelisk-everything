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
    for i,name in enumerate(['cross','timing','relations']):
        go(i)
        svg=pg.locator('section:visible svg')
        assert svg.count()==1,errors
        src=svg.evaluate('e=>e.outerHTML')+'\n'
        f=Path(name+'.svg')
        if '--write' in sys.argv:f.write_text(src)
        assert f.read_text()==src
        if '--inspect' in sys.argv:svg.screenshot(path=name+'.png')
        for width in (360,1080):
            pg.set_viewport_size({'width':width,'height':1150})
            assert pg.evaluate('document.documentElement.scrollWidth<=innerWidth')
    assert pg.evaluate("""()=>seq(16).every(m=>{let [r,d]=paint(m);return (r==1)==[1,2,3,4,5,8,10,12,15].includes(m)&&d==[2,6,6,4,6,4,4,6,6,4,4,6,4,6,6,2][m]})""")
    assert pg.evaluate("""()=>seq(512).every(i=>phase(i).every((a,j)=>a==menus[i][j])&&(menus[i][3]^menus[i][4])==3)""")
    assert pg.evaluate("""()=>seq(247).every(i=>relation(i+1).length==4)""")
    pg.locator('#flip').uncheck()
    assert '+1' in title(),errors
    go(0);click('Silent');click('Complement')
    assert 'Mask 15 ' in title()
    assert not errors,errors
    b.close()
print('PASS 3 SVG exports, widths 360/1080, 16 cross patterns, 512 repairs, 247 reversals, sign and complement')
