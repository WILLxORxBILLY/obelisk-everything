from playwright.sync_api import sync_playwright
from pathlib import Path
import os
with sync_playwright() as s:
 b=s.chromium.launch(executable_path=os.getenv('CHROMIUM','/usr/bin/chromium'),args=['--no-sandbox'])
 errors=[]
 for width in (1420,390):
  p=b.new_page(viewport=dict(width=width,height=880),device_scale_factor=1.25)
  p.on('pageerror',lambda e:errors.append(str(e)));p.set_content(Path('Loop.html').read_text())
  for tab in ['run','loss','bank']:
   p.locator('[data-tab='+tab+']').click()
   if width==1420:p.screenshot(path=tab+'.png',full_page=True)
   assert p.evaluate('document.body.scrollWidth<=innerWidth'),(width,tab)
   if tab=='run':
    assert p.evaluate("""()=>{for(let m of ['early','mix','late'])for(let i of [0,1])for(let k=1;k<=24;k++){
     $('mode').value=m;$('avail').value=i;$('k').value=k;draw()
     if(+$('acts').textContent!==D.trials[m+i].hist[k-1][1])return false}return true}""")
   if tab=='loss':
    for k in (6,11,12,21,26):
     p.locator('#horizon').select_option(str(k))
     assert p.locator('#ways').inner_text()==str(1+(k-1)//5)
   if tab=='bank':
    for i in (0,1):
     p.locator('[data-log="'+str(i)+'"]').click()
     p.evaluate("()=>{$('n').value=943;draw()}")
     p.locator('#finish').click()
     assert p.evaluate('Z.slice(1).every((z,i)=>z===D.logs[which].score[i]/3840)')
  p.close()
 assert not errors,errors
 print('PASS. Two viewports, all six schedule and denial combinations, five collisions, 510 final margins.')
 b.close()
