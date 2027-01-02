from playwright.sync_api import sync_playwright
from pathlib import Path
import shutil
with sync_playwright() as app:
 b=app.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
 for width in [1280,390]:
  p=b.new_page(viewport={'width':width,'height':1200})
  errors=[];p.on('pageerror',lambda e:errors.append(str(e)))
  p.set_content(Path('Lab.html').read_text())
  assert 'Two-sided' in p.inner_text('#outcome')
  if width==1280:p.screenshot(path='Preview.png',full_page=True)
  p.select_option('#law','4')
  assert 'No predecessor' in p.inner_text('#detail')
  p.click('#cuts button:last-child')
  assert 'First actor 255' in p.inner_text('#outcome')
  p.select_option('#mode','shore2')
  assert '0 of 4' in p.inner_text('#outcome')
  p.evaluate("""()=>{
   for(let i=0;i<5;i++){
    el('law').value=i;response()
    if(+el('lost').textContent!==[0,0,488,488,488][i])throw Error('contacts')
    for(let x of V){
     el('mask').value=x;inspect()
     if(!el('detail').textContent.startsWith('Mask '+x+' → '+D.maps[i][x]+' '))throw Error('mask')
    }
   }
   for(let name of Object.keys(D.states)){
    el('mode').value=name
    for(let x of V.filter(x=>B(255,x))){
     el('probe').value=x;choose()
     if(seq[0][0]!==x||boundary!==-1||seq.filter(q=>q[1]===-1)[1][0]!== (x^255))throw Error('return')
     for(let i=0;i<seq.length;i++){
      el('cuts').children[i+1].click()
      if(!el('outcome').textContent.includes('First actor '+(seq[i][0]^seq[(i+1)%seq.length][0])+'.'))throw Error('cut')
     }
    }
   }
  }""")
  assert p.evaluate('document.documentElement.scrollWidth<=innerWidth')
  assert not errors,errors
  p.close()
 b.close()
print('PASS 2 widths, 5 response laws × 256 masks, 6 controllers × 128 public probes, all cuts')
