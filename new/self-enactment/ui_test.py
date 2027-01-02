from playwright.sync_api import sync_playwright
import shutil
from pathlib import Path
with sync_playwright() as app:
 b=app.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
 for width in [1280,390]:
  p=b.new_page(viewport={'width':width,'height':1100})
  errors=[];p.on('pageerror',lambda e:errors.append(str(e)))
  p.set_content(Path('Lab.html').read_text())
  assert p.inner_text('#hot')=='12' and p.inner_text('#diff')=='8 / 8'
  def matrix():return p.locator('#mat').inner_text()
  before=matrix()
  if width==1280:p.screenshot(path='Preview.png',full_page=True)
  p.click('#next');assert p.inner_text('#diff')=='0 / 8'
  for m in ['2','8']:
   p.select_option('#mode',m);assert p.inner_text('#hot')=='12'
   assert (matrix()==before)==(m=='2')
   assert p.evaluate('document.documentElement.scrollWidth<=innerWidth')
  p.select_option('#mode','actor');assert p.inner_text('#hot')=='0' and p.inner_text('#rank')=='4'
  p.select_option('#mode','single')
  p.evaluate("""()=>{for(let i=0;i<12;i++){
   el('pair').value=i;el('step').value=1;draw()
   if(el('hot').textContent!='12'||el('diff').textContent=='0 / 8')throw Error(i)
   el('step').value=2;draw();if(el('diff').textContent!='0 / 8')throw Error(i)
  }}""")
  for label,button in [('No fixed','on'),('Activity alone','off'),('Both','on'),('Silence alone','off')]:
   assert p.inner_text('#why').startswith(label)
   p.click('#'+button)
  assert not errors,errors
  p.close()
 b.close()
print('PASS 1280 and 390, all twelve global turns, two orders, two parallel rules and four self-triggers')
