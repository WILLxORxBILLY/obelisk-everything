"""Optional browser smoke test. Use Chromium via Playwright."""
from pathlib import Path
from playwright.sync_api import sync_playwright
import shutil
with sync_playwright() as runner:
 browser=runner.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
 for width in (1280,390):
  p=browser.new_page(viewport=dict(width=width,height=980))
  errors=[]
  p.on('pageerror',lambda e:errors.append(str(e)))
  p.set_content(Path('Return.html').read_text())
  assert not errors,errors
  print(width,p.locator('#limit').inner_text(),p.locator('#desc').inner_text())
  assert p.locator('#grid button').count()==256
  if width==1280:p.screenshot(path='Lab.png',full_page=True)
  assert p.evaluate('document.documentElement.scrollWidth <= innerWidth')
  p.locator('#grid button').nth(0).click()
  assert 'alarm' in p.inner_text('#info')
  p.select_option('#bank','1')
  p.locator('#grid button').nth(1).click()
  assert '39' in p.inner_text('#info')
  p.click('#jump')
  assert '→' in p.inner_text('#event')
  p.click('#bad')
  assert 'decay' in p.inner_text('#limit')
  p.click('#safe')
  assert 'sustainable' in p.inner_text('#limit')
  p.select_option('#spacing','2')
  assert 'lossless' in p.inner_text('#desc')
  p.fill('#n','80')
  assert '640' in p.inner_text('#history') or '639' in p.inner_text('#history')
  assert p.evaluate('document.documentElement.scrollWidth <= innerWidth')
  assert not errors,errors
  p.close()
 browser.close()
