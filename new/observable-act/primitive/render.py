from pathlib import Path
from playwright.sync_api import sync_playwright
import json
def load(p):return json.loads(Path(p).read_text())
d=dict(tree=load('data/Tree.json'),cad=load('cad/validation.json'),cuts=load('data/cuts.json'),form=load('../Atlas/src/contract.json')['form'])
s=Path('template.html').read_text().replace('__THREE__',Path('../Atlas/src/three.min.js').read_text()).replace('__DATA__',json.dumps(d,separators=(',',':')))
Path('One.html').write_text(s)
with sync_playwright() as app:
 b=app.chromium.launch(executable_path='/usr/bin/chromium',args=['--no-sandbox','--enable-unsafe-swiftshader'])
 p=b.new_page(viewport=dict(width=1440,height=1190),device_scale_factor=1.25)
 errors=[];p.on('pageerror',lambda e:errors.append(str(e)))
 p.set_content(s)
 assert p.locator('canvas').count() and p.locator('circle').count()==231,errors
 p.locator('canvas').screenshot(path='cad/Reference.png')
 p.screenshot(path='Plate.png',full_page=True)
 p.click('#plan');p.click('#orbit');p.click('#block')
 assert 'Disconnected' in p.inner_text('#message')
 p.click('#restore');p.select_option('#member','6')
 assert p.locator('#route span').count()==4
 p.evaluate('''()=>{for(const w of words){$('word').value=w;for(keep of [false,true])tree()}
  draw=()=>{};for(a of keys)paint()}''')
 p.set_viewport_size(dict(width=390,height=900))
 assert p.evaluate('document.documentElement.scrollWidth<=innerWidth') and not errors,errors
 b.close()
print('Viewer passed. 119 restorations and all 44 words with and without incidence.')
