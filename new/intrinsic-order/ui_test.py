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
  for key in ['Full','Ports']:
   p.select_option('#bank',key)
   p.evaluate("""()=>{for(let i=0;i<D.swaps[$('bank').value].samples.length;i++){
      $('target').value=i;swap()}}""")
  p.evaluate("""()=>{
   for(let i=1;i<=41;i++){$('level').value=i;level()}
   for(let i=0;i<5;i++){
    $('ring').value=i;
    for(k=2;k<D.rings[i].n;k++){
      ring();
      if(!D.rings[i].star.some(v=>v.every(p=>p.includes(k))))throw Error('pair')
    }}
   for(let m of ['forward','backward']){mode=m;
    for(let i=1;i<=8;i++){$('step').value=i;step()}}
  }""")
  p.click('#forward');assert 'First mask 1 ·' in p.inner_text('#stxt')
  p.click('#backward');assert 'First mask 128 ·' in p.inner_text('#stxt')
  assert p.evaluate('document.documentElement.scrollWidth<=innerWidth')
  assert not errors,errors
  p.close()
 b.close()
print('PASS two widths, both families of reversals at mask 1, all ring pairs, 41 frontiers and both chains')
