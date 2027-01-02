from playwright.sync_api import sync_playwright
from pathlib import Path
import shutil,json
with sync_playwright() as app:
 b=app.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
 for width in (390,1280):
  p=b.new_page(viewport={'width':width,'height':1100})
  errors=[];p.on('pageerror',lambda e:errors.append(str(e)))
  p.set_content(Path('Lab.html').read_text())
  for d in json.loads(Path('data/cases.json').read_text())['continuations']:
   p.click('#reset')
   for a in d['word']:p.click('#'+a.lower())
   assert 'Map ['+', '.join(['0','P','Q','P+Q'][i]for i in d['map'])+']' in p.inner_text('#out')
   assert len(set(p.locator('.track i').all_inner_texts()))==1
  assert p.evaluate('document.documentElement.scrollWidth<=innerWidth')
  assert '8 hits' in p.inner_text('#result')
  if width==1280:p.screenshot(path='Preview.png',full_page=True)
  p.check('#wrap');assert 'No bound' in p.inner_text('#result')
  assert not errors
  p.close()
 b.close()
print('PASS both widths, six maps and wrap control')
