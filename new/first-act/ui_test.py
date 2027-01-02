from pathlib import Path
import shutil
from playwright.sync_api import sync_playwright
with sync_playwright() as app:
 b=app.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
 for width in [1280,390]:
  p=b.new_page(viewport=dict(width=width,height=920));errors=[]
  p.on('pageerror',lambda e:errors.append(str(e)))
  p.set_content(Path('Lab.html').read_text())
  assert p.evaluate('document.documentElement.scrollWidth<=innerWidth')
  if width==1280:p.screenshot(path='Preview.png',full_page=True)
  assert p.inner_text('#def')=='4.0000 bits'
  p.click('#zero');assert p.inner_text('#def')=='0.0000 bits'
  assert p.inner_text('#D')=='0.000368640'
  p.click('#forward');assert float(p.inner_text('#speed'))>0
  p.click('#back');assert float(p.inner_text('#speed'))<0
  p.click('#rest');assert float(p.inner_text('#speed'))==0
  p.click('#flat');assert float(p.inner_text('#D'))==0
  p.click('#example');assert abs(float(p.inner_text('#D'))-(84/625)**2)<1e-10
  assert not errors,errors
  p.close()
 b.close()
print('PASS 1280 and 390')
