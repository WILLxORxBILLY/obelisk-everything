from pathlib import Path
import shutil
from playwright.sync_api import sync_playwright
with sync_playwright() as app:
 b=app.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
 for w in [1280,390]:
  p=b.new_page(viewport=dict(width=w,height=1050));errors=[]
  p.on('pageerror',lambda e:errors.append(str(e)))
  p.set_content(Path('Lab.html').read_text())
  p.click('#next');p.click('#next')
  assert p.evaluate('document.documentElement.scrollWidth<=innerWidth')
  if w==1280:p.screenshot(path='Preview.png',full_page=True)
  p.click('#end')
  assert 'Every' in p.inner_text('#match')
  p.select_option('#mode','empty');assert p.inner_text('#count')=='0 / 0'
  p.select_option('#mode','return')
  if w==1280:
   p.evaluate("""()=>{for(let a=0;a<24;a++)for(let n=4;n<=100;n++){
   $('pair').value=a;$('len').value=n;init()
   if(word.length!=n||!eq(word[0],pairs[a])||word.some((t,i)=>eq(t,word[(i+1)%n])))throw Error('bad word')
   }}""")
  p.select_option('#mode','tree')
  p.evaluate("""()=>{for(let a=0;a<85;a++){
   $('way').value=a;init();move(9)
   const v=frames[9],g=v.g
   if(!g.every(r=>pop(r)==3)||v.e%2!=1)throw Error('bad path')
  }}""")
  assert 'cube' in p.inner_text('#note')
  p.evaluate("()=>{$('price').value=20;budget()}")
  assert '9 hits' in p.inner_text('#priceinfo')
  assert p.evaluate('document.documentElement.scrollWidth<=innerWidth')
  assert not errors,errors
  p.close()
 b.close()
print('PASS 1280 and 390, 2328 return words and all 85 shortest histories')
