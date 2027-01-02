from pathlib import Path
import shutil
from playwright.sync_api import sync_playwright
with sync_playwright() as app:
 browser=app.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
 for width in (1280,390):
  p=browser.new_page(viewport=dict(width=width,height=900));errors=[]
  p.on('pageerror',lambda e:errors.append(str(e)))
  p.set_content(Path('Lab.html').read_text())
  assert p.evaluate('document.documentElement.scrollWidth<=innerWidth')
  if width==1280:p.screenshot(path='Preview.png',full_page=True)
  old=[]
  for i in range(2):
   p.click('#twin')
   old.append(p.inner_text('#adc'))
  assert old[0][:19]==old[1][:19] and old[0]!=old[1]
  p.evaluate("el('s').value=4319;el('j').value=64;draw()")
  assert '64 · ID 4319' in p.inner_text('#dec')
  p.click('#next')
  assert '1 · ID 4319' in p.inner_text('#dec')
  assert not errors,errors
  p.close()
 browser.close()
print('PASS browser')
