from pathlib import Path
import shutil
from playwright.sync_api import sync_playwright
with sync_playwright() as app:
 b=app.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
 for w in (1280,390):
  p=b.new_page(viewport=dict(width=w,height=1100));errors=[]
  p.on('pageerror',lambda e:errors.append(str(e)))
  p.set_content(Path('Lab.html').read_text())
  assert p.evaluate('document.documentElement.scrollWidth<=innerWidth')
  assert p.inner_text('#score')=='0'
  if w==1280:p.screenshot(path='Preview.png',full_page=True)
  p.locator('#right button.one').first.click()
  assert p.inner_text('#score')!='0'
  for k in [2,3,4,5]:
   p.click(f'#menu button:nth-child({k})')
   assert p.inner_text('#score')==('40,320' if k==5 else '0')
  p.select_option('#model','passive')
  assert 'other(' in p.inner_text('#meaning')
  p.click('#forbid');assert p.is_disabled('#back')
  p.click('#permit');p.click('#back')
  assert '10024' in p.inner_text('#desc')
  p.evaluate('()=>{for(let i=0;i<=26;i++){get("cut").value=i;draw()}}')
  assert p.evaluate('document.documentElement.scrollWidth<=innerWidth')
  assert not errors,errors
  p.close()
 b.close()
print('PASS 1280 and 390, all panels, toggles, passive control, all past cuts')
