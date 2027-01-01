import json,base64
from pathlib import Path
from playwright.sync_api import sync_playwright
folder=Path('figures')
def read(p):return json.loads(Path(p+'.json').read_text())
d={i:read('data/schedule'+str(i)) for i in (1,20)}
d.update(cad=read('figures/cad'),mesh=read('figures/mesh'),ctx=read('data/context-map'),price=read('data/packing')['frontier'])
template=(folder/'template.html').read_text().replace('__DATA__',json.dumps(d,separators=(',',':'))).replace('__THREE__',Path('../Atlas/src/three.min.js').read_text())
with sync_playwright() as s:
 b=s.chromium.launch(executable_path='/usr/bin/chromium',args=['--no-sandbox','--enable-unsafe-swiftshader'])
 p=b.new_page(viewport=dict(width=1470,height=1100),device_scale_factor=1.25)
 errors=[];p.on('pageerror',lambda e:errors.append(str(e)))
 p.set_content(template)
 assert p.evaluate('!!gl') and not errors,errors
 p.locator('#stage').screenshot(path='figures/projection.png')
 html=template.replace('__STILL__','data:image/png;base64,'+base64.b64encode(Path('figures/projection.png').read_bytes()).decode())
 Path('Laboratory.html').write_text(html)
 p.screenshot(path='figures/Plate.png',full_page=True)
 for id in ['chart','cost']:
  Path('figures/'+id+'.svg').write_text(p.locator('#'+id).inner_html())
 for i in range(3):p.select_option('#model',index=i)
 assert p.locator('#nums b').last.inner_text()=='0'
 p.locator('#hide').check();p.locator('#plan').click();p.locator('#reset').click()
 for i in range(4):p.locator('#lanes button').nth(i).click()
 for i in range(2):
  p.select_option('#budget',index=i);p.select_option('#word',index=819)
  assert p.locator('#panel .ok').count()==1
 p.set_viewport_size(dict(width=390,height=940));assert p.evaluate('document.documentElement.scrollWidth<=innerWidth')
 q=b.new_page();q.evaluate("HTMLCanvasElement.prototype.getContext=()=>null")
 q.set_content(html);assert q.evaluate("document.getElementById('stage').style.background.includes('data:image/png')")
 assert not errors,errors
 print('CAD, 3 domains, 4 lanes, 2 budgets, 390 px, static fallback passed')
 b.close()
