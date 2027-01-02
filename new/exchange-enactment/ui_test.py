from playwright.sync_api import sync_playwright
import shutil
from pathlib import Path
with sync_playwright() as app:
 b=app.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
 for width in [1280,390]:
  p=b.new_page(viewport={'width':width,'height':1200})
  errors=[];p.on('pageerror',lambda e:errors.append(str(e)))
  p.set_content(Path('Lab.html').read_text())
  assert not errors,errors
  assert p.inner_text('#early')=='9' and p.inner_text('#full')=='56'
  if width==1280:p.screenshot(path='Preview.png',full_page=True)
  p.click('#all');assert p.inner_text('#early')=='0'
  p.click('#hint');assert p.inner_text('#price')=='1'
  p.click('#one');p.click('.pt');assert p.inner_text('#full')=='0'
  p.evaluate("""()=>{for(let i=0;i<8;i++){gram=i;mask()}
    for(let j=0;j<2;j++){
     $('hint').checked=!!j;for(let i=1;i<256;i++){
      setX(i);let a=D.choice[j?'marked':'anonymous'][i];
      if((!!a)!==($('price').textContent==='1')||(a&&!B(a,i)))throw Error(i)
     }
    }
    for(let t of D.tours){
      let seen=new Set();let r=t.route;
      r.forEach((x,i)=>{let y=r[(i+1)%r.length];
        if(!B(x,x^y)||!D.production.terms[x^y]||D.production.terms[x^y][0]>t.depth||x===r[(i+2)%r.length])throw Error(i);
        seen.add(x*256+y)});
      if(seen.size!==t.length)throw Error('coverage')
    }}""")
  for i,n in enumerate([3808,4896,6720,8640]):
   p.select_option('#tour',str(i));p.click('#prev');assert p.input_value('#idx')==str(n-1)
   p.click('#next');assert p.input_value('#idx')=='0'
   assert p.evaluate('document.documentElement.scrollWidth<=innerWidth')
  assert not errors,errors
  p.close()
 b.close()
print('PASS 1280 and 390, all targets with and without hint, all diagrams, all directed tour steps and seams')
