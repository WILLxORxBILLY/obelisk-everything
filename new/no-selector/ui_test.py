from playwright.sync_api import sync_playwright
from pathlib import Path
import shutil
with sync_playwright() as app:
 b=app.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
 for width in [1280,390]:
  p=b.new_page(viewport={'width':width,'height':1200})
  errors=[];p.on('pageerror',lambda e:errors.append(str(e)))
  p.set_content(Path('Lab.html').read_text())
  assert '8 ordered' in p.inner_text('#info')
  if width==1280:p.screenshot(path='Preview.png',full_page=True)
  p.click('#Root');assert 'Source' in p.inner_text('#info')
  p.evaluate("""()=>{
    for(let k of ['Last','Root']){
      draw(k)
      for(let i=1;i<256;i++){
        pick(i)
        if(!el('a'+i).classList.contains('sel'))throw Error('selection')
        for(let [x,y] of D.last[k].graph[i]||[])
          if(!(parity(D.rows[x]&y)&& (x^y)===i))throw Error('parents')
      }
    }
    for(let k of ['Full','Ports']){
      el('bank').value=k
      for(let j=0;j<=7;j++){
       el('count').value=j;let a=loops()
       if(a.length!==256>>j||!a.includes(0)||!a.includes(1))throw Error('loops')
      }
    }
    for(let k of Object.keys(D.budget)){
      el('role').value=k
      for(let j=1;j<=8;j++){el('cap').value=j;budget()}
    }
    for(let i=0;i<8;i++){
      el('update').value=i
      for(let x=0;x<256;x++){
        el('v').value=x;imageOf()
        if(!el('word').textContent.startsWith(x+' → '+D.updates[i].m[x]))throw Error('map')
      }
    }
  }""")
  assert p.evaluate('document.documentElement.scrollWidth<=innerWidth')
  assert not errors,errors
  p.close()
 b.close()
print('PASS 2 widths, 510 profile selections, 16 loop states, 32 budgets and 2048 update cases per width')
