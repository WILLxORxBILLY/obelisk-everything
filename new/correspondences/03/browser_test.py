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
    for i,name in enumerate(['aperture','pivot','states','exchange']):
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
    assert 'Sign hidden' in title()
    pg.check('#reveal')
    for w in range(1,8):
        pg.locator('#weight').fill(str(w))
        for _ in range(2):
            click('Exchange factors')
            numbers=pg.locator('section:visible svg text').all_text_contents()[6:54]
            assert numbers[:16]==numbers[-16:],numbers
    go(2)
    for k,idx in enumerate([[1,5],[1,2],range(1,6),range(1,6)]):
        pg.select_option('#op',index=k)
        for i in range(1,6):
            assert ('is forced' in title())==(i in idx)
            click('Next arm')
    click('Undo');assert 'Arm 5 is forced' in title()
    go(1)
    for i in range(6):
        pg.select_option('#start',index=i)
        assert 'Exact recovery' in title()
        numbers=pg.locator('section:visible svg text').all_text_contents()[5:77]
        assert numbers[:36]==numbers[-36:],numbers
    pg.select_option('#start',index=0)
    pg.check('#zero');assert 'No live witness' in title()
    pg.select_option('#start',index=1);assert 'Exact recovery' in title()
    go(0)
    for i,expected in enumerate([[2,2,5],[5,4,5],[3,4,5]]):
        pg.select_option('#support',index=i)
        for j,name in enumerate(['Roll 1','Two triples','Pivot star']):
            click(name)
            assert str(expected[j])+' / 5' in title(),title()
    assert not errors,errors
    b.close()
print('PASS 4 SVG plates, widths 360 and 1080, 14 exchange tables, 20 stops, 6 pivots, 9 support graphs')
