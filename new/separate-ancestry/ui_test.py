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
  p.click('#leak');assert '32 and 35' in p.inner_text('#proof')
  p.click('#hidden');assert '59' in p.inner_text('#proof')
  count=p.evaluate("""()=>{
    let count=0
    for(let [k,f] of Object.entries(D.routes)){
      el('family').value=k;levels()
      for(let i=0;i<f.levels.length;i++){
        el('level').value=i;sites()
        for(let [j,r] of level().routes.entries()){
          el('site').value=j;count++
          for(let mode of ['travel','shortest']){
            el('policy').value=mode;probe()
            for(let u=0;u<256;u++){
              let v=u;for(let actor of r[mode])v=T(actor,v)
              if(B(r.read,v)!==B(f.root,u))throw Error('route')
            }
          }
        }
      }
    }
    for(let i=0;i<256;i++){el('input').value=i;probe()}
    for(let [m,c] of [['identity',100],['sample',50],['zero',0]]){
      el('field').value=m;
      for(let i=0;i<50;i++){
        el('split').value=i;field()
        if(parseInt(el('total').textContent)!==c)throw Error(m)
      }
    }
    return count
  }""")
  assert count==1574
  assert p.evaluate('document.documentElement.scrollWidth<=innerWidth')
  assert not errors,errors
  p.close()
 b.close()
print('PASS mobile and desktop, both forks, 1574 plans × 2 policies × 256 cases, 150 field views')
