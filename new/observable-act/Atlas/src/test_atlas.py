from playwright.sync_api import sync_playwright
from pathlib import Path
import sys
with sync_playwright() as s:
 b=s.chromium.launch(executable_path='/usr/bin/chromium',args=['--no-sandbox','--enable-unsafe-swiftshader'])
 for off in [False,True]:
  p=b.new_page(viewport={'width':1450,'height':1080})
  errors=[]
  p.on('pageerror',lambda e:errors.append(str(e)))
  if off:p.evaluate('HTMLCanvasElement.prototype.getContext=()=>null')
  p.set_content(Path('Atlas.html').read_text())
  assert p.evaluate('!!renderer')!=off,errors
  for i in range(8):
   p.locator('nav button').nth(i).click(timeout=5000)
   if not off and '--plates' in sys.argv:
    p.evaluate("document.querySelectorAll('.front,.legend,.tools,#title').forEach(x=>x.style.visibility='hidden')")
    p.locator('#stage').screenshot(path=f'plates/{i}.jpg',quality=96,type='jpeg')
   if off:assert p.evaluate("document.querySelector('#view').style.background.includes('data:image/jpeg')")
   if i==6:
    p.locator('#depth').evaluate("e=>{e.value=9;e.dispatchEvent(new Event('input',{bubbles:true}))}")
    assert 'Finish certain' in p.locator('#finding').inner_text()
    p.locator('#strip').check()
    assert 'dead end' in p.locator('#finding').inner_text()
   if i==7:
    p.locator('#goal').select_option(index=2)
    assert p.locator('#values strong').first.inner_text()=='4'
    p.locator('#stall').check()
    assert p.locator('#values strong').first.inner_text()=='∞'
   assert not errors,errors
  p.set_viewport_size({'width':390,'height':950})
  p.locator('summary').click()
  assert p.locator('article table').count()==2
  for i in range(8):
   p.locator('nav button').nth(i).click()
   assert p.evaluate('document.documentElement.scrollWidth<=innerWidth'),p.evaluate('document.documentElement.scrollWidth')
  print('passed',off,errors,flush=True)
  p.close()
 b.close()
