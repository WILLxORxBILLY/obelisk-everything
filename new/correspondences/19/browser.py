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
    for i,name in enumerate(['link','tape','orbit','ring']):
        pg.locator('nav button').nth(i).click()
        svg=pg.locator('svg')
        assert svg.count()==1,errors
        src=svg.evaluate('e=>e.outerHTML')+'\n'
        svgs.append(src)
        f=Path(name+'.svg')
        if '--write' in sys.argv:f.write_text(src)
        assert f.read_text()==src
        if '--inspect' in sys.argv:svg.screenshot(path='/tmp/19-'+name+'.png')
        for width in [360,1160]:
            pg.set_viewport_size({'width':width,'height':1120})
            assert pg.evaluate('document.documentElement.scrollWidth<=innerWidth')
        for opt in range(pg.locator('option').count()):
            pg.select_option('#trial',str(opt))
            pg.evaluate('()=>{for(let i=0;i<=+sl.max;i+=view==3?17:1){sl.value=i;draw()}}')
        if i==0:
            assert 'DEADLOCK' in svg.text_content()
            pg.locator('#play').click()
            pg.wait_for_function('t===1')
            pg.locator('#play').click()
        if i==1:assert pg.evaluate('d.branch[1][1][0]==1&&d.branch[2][1][0]==10')
        if i==2:assert pg.evaluate('d.orbit[1].length==18')
        if i==3:
            assert pg.evaluate('d.trials.every((a,x)=>a.length==540&&d.tags[a[270][0]][2]==x%4&&d.tags[a[270][8]][3]%2==((x>>2)^(x%4==3)))')
    assert not errors,errors
    pg.set_content('<style>@page{size:1120px 680px;margin:0}body{margin:0}svg{display:block;break-after:page}</style>'+''.join(svgs))
    if '--write'in sys.argv:pg.pdf(path='Plates.pdf',prefer_css_page_size=True,print_background=True)
    b.close()
print('PASS 4 plates, all trial menus, playback, deadlock, branch, orbit, 8 gate traces, 360/1160 widths')
