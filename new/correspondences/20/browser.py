from playwright.sync_api import sync_playwright
from pathlib import Path
import sys,shutil
with sync_playwright() as pw:
    b=pw.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
    pg=b.new_page(viewport={'width':1160,'height':1120})
    errors=[]
    pg.on('pageerror',lambda e:errors.append(str(e)))
    pg.set_content(Path('atlas.html').read_text())
    svgs=[]
    for i,name in enumerate(['transfer','twins','scanner','signal']):
        pg.locator('nav button').nth(i).click()
        svg=pg.locator('svg')
        assert svg.count()==1,errors
        src=svg.evaluate('e=>e.outerHTML')+'\n'
        svgs.append(src)
        f=Path(name+'.svg')
        if '--write' in sys.argv:f.write_text(src)
        assert f.read_text()==src
        if '--inspect' in sys.argv:svg.screenshot(path='/tmp/20-'+name+'.png')
        for width in [360,1160]:
            pg.set_viewport_size({'width':width,'height':1120})
            assert pg.evaluate('document.documentElement.scrollWidth<=innerWidth')
        if i==0:
            pg.evaluate('()=>{for(let j=0;j<32;j++){tr.value=j;reset(2)}}')
            pg.locator('#play').click();pg.wait_for_function('t===3')
        if i==1:
            assert 'Separated'in svg.text_content()
            pg.locator('#prev').click()
            assert 'indistinguishable'in svg.text_content()
        if i==2:
            assert pg.locator('option').count()==1848
            pg.evaluate('()=>{for(let j of [0,1,123,1847]){tr.value=j;reset(45)}}')
            assert '1 remaining'in svg.text_content()
        if i==3:
            assert 'Sustained'in svg.text_content()
            pg.evaluate('()=>{tr.value=0;reset(100)}')
            assert 'No guarantee'in svg.text_content()
    assert not errors,errors
    pg.set_content('<style>@page{size:1120px 680px;margin:0}body{margin:0}svg{display:block;break-after:page}</style>'+''.join(svgs))
    if '--write'in sys.argv:pg.pdf(path='Plates.pdf',prefer_css_page_size=True,print_background=True)
    b.close()
print('PASS four plates, 32 pairs, collision, 1848 menu, stress threshold, 360 and 1160 widths')
