from pathlib import Path
import shutil
from playwright.sync_api import sync_playwright
with sync_playwright() as app:
 browser=app.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
 for width in (1280,390):
  p=browser.new_page(viewport=dict(width=width,height=930))
  errors=[]
  p.on('pageerror',lambda e:errors.append(str(e)))
  p.set_content(Path('Lab.html').read_text())
  assert not errors,errors
  assert p.evaluate("""D.cuts.every(([z,v,x,i])=>code(z)===v && cost(D.tree,z)<=11 && cost(D.local,z)<=15 && D.routes[x][i].join()==z.join())""")
  assert p.evaluate('document.documentElement.scrollWidth <= innerWidth')
  if width==1280:p.screenshot(path='Preview.png',full_page=True)
  p.click('#next')
  assert 'Measured' in p.inner_text('#ticket')
  p.click('#example')
  assert '39' in p.inner_text('#status')
  p.locator('#bank button').nth(6).click()
  assert 'release' in p.inner_text('#status')
  p.select_option('#control','repeat')
  assert 'Two effective' in p.inner_text('#collision')
  p.check('#minus')
  assert '11 linear' in p.inner_text('#growth')
  assert p.evaluate('document.documentElement.scrollWidth <= innerWidth')
  assert not errors,errors
  print(width,'PASS')
  p.close()
 browser.close()
