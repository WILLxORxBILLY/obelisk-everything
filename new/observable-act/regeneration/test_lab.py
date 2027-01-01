from pathlib import Path
from playwright.sync_api import sync_playwright
import os
with sync_playwright() as s:
 b=s.chromium.launch(executable_path=os.getenv('CHROMIUM','/usr/bin/chromium'),args=['--no-sandbox'])
 p=b.new_page(viewport=dict(width=1460,height=1050),device_scale_factor=1.4)
 errors=[];p.on('pageerror',lambda e:errors.append(str(e)))
 p.set_content(Path('Lab.html').read_text())
 p.screenshot(path='Plate.png',full_page=True)
 for mode in ['early','random','latest']:
  p.locator('[data-mode='+mode+']').click()
  assert p.locator('#count').inner_text()=='9'
  print(mode,p.locator('#act').inner_text())
  p.evaluate("()=>{for(let i=0;i<=N;i++){$('step').value=i;update()}}")
 for i,n in enumerate(['stays high','207','79','35']):
  p.locator('#noise').select_option(index=i);assert n in p.locator('#loss').inner_text()
 p.set_viewport_size(dict(width=390,height=844))
 p.locator('#prev').click()
 assert p.evaluate('document.body.scrollWidth<=390')
 assert not errors,errors
 print('All prefixes and disturbances passed.')
 b.close()
