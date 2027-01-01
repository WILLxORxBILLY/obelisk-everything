"""Render offline, check addressing, every face, deletions, downloads and narrow layouts."""
from pathlib import Path
from playwright.sync_api import sync_playwright
import ast,json,shutil,sys
out=Path(sys.argv[1])
h=[]
for row in Path('lower.log').read_text().splitlines()[4:]:
 d=ast.literal_eval(row[row.index('{'):]);h.append([int(row.split()[1])]+[d.get(i,0)for i in range(3)])
html=Path('studio.html').read_text()
for k,f in zip(('DATASET','WITNESS','CASEHIST'),('upper.json','residue.json',None)):
 html=html.replace(k,Path(f).read_text().strip() if f else json.dumps(h))
Path('Lab.html').write_text(html)
with sync_playwright()as w:
 b=w.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox','--disable-webgl'])
 p=b.new_page(viewport={'width':1200,'height':950})
 p.set_default_timeout(5000);errors=[]
 p.on('pageerror',lambda e:errors.append(str(e)))
 p.set_content(html)
 assert p.evaluate('replay()')==[19120,0],errors
 for i,name in enumerate(['Exchange','Witness','Exclusion']):
    p.locator('nav button').nth(i).click()
    src=p.locator('svg').evaluate('e=>e.outerHTML')
    Path(name+'.svg').write_text(src)
    p.locator('svg').screenshot(path=out/(name+'.png'))
    for action in ('save','csv'):
        with p.expect_download()as info:p.locator('#'+action).click()
        assert info.value.path().stat().st_size>50
    if i==0:
        p.select_option('#t','0');assert 'no hits' in p.inner_text('#info')
        for j in range(7):
            p.select_option('#j',str(j));p.select_option('#t','6')
            p.select_option('#p','7');p.select_option('#s','1')
            assert 'opposite signs'in p.text_content('svg')
        p.select_option('#del','1');assert 'removed'in p.inner_text('#info')
    if i==1:
        for l in range(29):
            p.select_option('#wi',str(l));p.select_option('#off','1')
            assert 'broken'in p.text_content('svg')
            p.select_option('#off','0');assert 'mod 2π'in p.text_content('svg')
    if i==2:
        for l in range(10):p.select_option('#which',str(l))
    p.set_viewport_size({'width':380,'height':820})
    assert p.evaluate('document.body.scrollWidth<=380')
    p.set_viewport_size({'width':1200,'height':950})
 b.close();assert not errors,errors
print('Three offline plates, 19,120 faces, seven filters, 29 deletions, ten refinements and six downloads passed.')
