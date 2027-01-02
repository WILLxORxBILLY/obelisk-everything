from playwright.sync_api import sync_playwright
from pathlib import Path
import shutil
with sync_playwright() as app:
 b=app.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
 for width in [1280,390]:
  p=b.new_page(viewport={'width':width,'height':1150})
  errors=[];p.on('pageerror',lambda e:errors.append(str(e)))
  p.set_content(Path('Lab.html').read_text())
  assert not errors,errors
  if width==1280:p.screenshot(path='Preview.png',full_page=True)
  for k in ['blind','ports','reverse']:
   p.click('#'+k)
   assert p.inner_text('#found')=='9'
   if k!='reverse':assert p.inner_text('#roots')=='9'
   print(width,k,p.inner_text('#roots'))
   p.evaluate("""()=>{for(let i=1;i<=255;i++){$('step').value=i;detail()}
     for(let i=1;i<=7;i++){$('m').value=i;wheel()}
     for(let i=1;i<=32;i++){$('f').value=i;tree();
       let [a,b]=P.parents[i],z=P.used[i];if(!hot(a,b)||!hot(i,z)||P.time[a]>=P.time[i]||P.time[b]>=P.time[i]||P.time[i]>=P.time[z])throw Error(i)}}""")
   assert p.evaluate('document.documentElement.scrollWidth<=innerWidth')
  assert not errors,errors
  p.close()
 b.close()
print('PASS 3 orders, all positions, 7 local models and 32 dependency views, two widths')
