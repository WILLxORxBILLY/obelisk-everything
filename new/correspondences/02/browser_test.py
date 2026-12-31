"""Optional export and interaction tests, using only inline content."""
from playwright.sync_api import sync_playwright
from pathlib import Path
import shutil,sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
import native as n
with sync_playwright() as p:
    b=p.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
    pg=b.new_page(viewport={'width':1040,'height':1120})
    err=[]
    pg.on('pageerror',lambda e:err.append(str(e)))
    pg.set_content(Path('atlas.html').read_text())
    for i,name in enumerate(['glue','surface','sites','spin','joint']):
        pg.locator('nav button').nth(i).click()
        svg=pg.locator('section:visible svg')
        assert svg.count()==1,err
        f=Path(name+'.svg')
        src=svg.evaluate('e=>e.outerHTML')+'\n'
        if '--write' in sys.argv:f.write_text(src)
        assert f.read_text()==src
        if '--inspect' in sys.argv:svg.screenshot(path='/workspace/scratch/lift/'+name+'.png')
        for width in (360,1040):
            pg.set_viewport_size({'width':width,'height':1100})
            assert pg.evaluate('document.documentElement.scrollWidth<=innerWidth')
    def select(x):pg.locator('nav button').nth(x).click()
    def text():return pg.locator('section:visible svg').text_content()
    assert '6 + 16 = 22' in text()
    pg.select_option('#slots',index=1)
    assert '16 + 20 = 36' in text()
    pg.select_option('#sectors','8')
    assert '1 → 2' in text()
    select(3)
    assert '0.08333' in text()
    pg.select_option('#k','9')
    pg.select_option('#radii',index=1)
    assert '0.00556' in text()
    select(2)
    assert 'outputs differ' in pg.locator('section:visible output').inner_text()
    pg.get_by_text('Blind control').click()
    assert 'tied' in pg.locator('section:visible output').inner_text()
    for j,t in enumerate(pg.evaluate('probes')):
        pg.select_option('#triple',str(j))
        assert pg.locator('section:visible svg text').all_text_contents().count('Parity 1')==sum(n.z(F,*t) for F in (n.E,n.U))
        assert [x for x in pg.locator('section:visible svg text').all_text_contents() if x.startswith('Parity')]==['Parity '+str(n.z(F,*t)) for F in (n.E,n.U)]
    select(1)
    assert '(0, 0, 1, 0)' in text()
    pg.get_by_text('Reset',exact=True).click()
    for bits in ['0100','0010','0110','0000']:
        pg.get_by_text('Append',exact=True).click()
        assert '('+', '.join(bits)+')' in text()
    select(0)
    assert 'Obstructed' in text()
    for m in range(3,8):
        pg.select_option('#m',str(m))
        pg.get_by_text('Repair last sign').click()
        assert 'Extends' in text()
        pg.locator('#signs button').first.click()
        assert 'Obstructed' in text()
    assert not err,err
    b.close()
print('PASS five plates and joint prices, widths 360 and 1040, all 56 triple witnesses, four carries, five patch counts and two channel optima')
