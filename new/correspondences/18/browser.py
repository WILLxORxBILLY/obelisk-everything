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
    for i,name in enumerate(['trace','feedback','cuts','contacts']):
        pg.locator('nav button').nth(i).click()
        svg=pg.locator('svg')
        assert svg.count()==1,errors
        src=svg.evaluate('e=>e.outerHTML')+'\n'
        svgs.append(src)
        f=Path(name+'.svg')
        if '--write' in sys.argv:f.write_text(src)
        assert f.read_text()==src
        if '--inspect' in sys.argv:svg.screenshot(path='/tmp/18-'+name+'.png')
        for width in [360,1160]:
            pg.set_viewport_size({'width':width,'height':1120})
            assert pg.evaluate('document.documentElement.scrollWidth<=innerWidth')
        if i==0:
            assert pg.evaluate('tables.every((t,x)=>t.states[34][0]==(t.states[0][0]^((x&5)==5?320:0))&&t.states[34][1]==2)')
            assert pg.evaluate('d.deletions.every((v,i)=>v===sum(tables.map((t,x)=>+(run(x,i).states[34].join()!=t.states[34].join()))))')
            pg.select_option('#omit','17')
            assert 'altered' in svg.text_content()
            pg.locator('#play').click()
            pg.wait_for_function('document.querySelector("#turn").value>16')
            pg.locator('#play').click()
        if i==1:
            pg.select_option('#edge','1')
            assert 'removed' in svg.text_content()
        if i==2:
            assert pg.evaluate('d.standard.length==528&&sum(d.standard)==788&&sum(d.optimized)==526')
        if i==3:assert pg.locator('ellipse').count()==320
    assert not errors,errors
    pg.set_content('<style>@page{size:1120px 654px;margin:0}body{margin:0}svg{display:block;break-after:page}</style>'+''.join(svgs))
    if '--write'in sys.argv:pg.pdf(path='Plates.pdf',prefer_css_page_size=True,print_background=True)
    b.close()
print('PASS 4 plates, 32 states, 1088 omissions, 528 cuts, 320 holes, 360/1160 widths')
