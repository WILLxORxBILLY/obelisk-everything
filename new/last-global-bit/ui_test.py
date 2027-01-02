from playwright.sync_api import sync_playwright
from pathlib import Path
import shutil
with sync_playwright() as app:
 b=app.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
 for width in [1280,390]:
  p=b.new_page(viewport={'width':width,'height':1200})
  errors=[];p.on('pageerror',lambda e:errors.append(str(e)))
  p.set_content(Path('Lab.html').read_text())
  assert '8 effective' in p.inner_text('#status')
  assert '0 / 289' in p.inner_text('#verdict')
  if width==1280:p.screenshot(path='Preview.png',full_page=True)
  p.click('button');assert p.input_value('#launch')=='8'
  p.evaluate("""()=>{
   for(let x=0;x<256;x++){
     el('launch').value=x;render()
     if(D.hot.includes(x)&&!el('verdict').textContent.startsWith('0 / 289'))throw Error(x)
     for(let i=0;i<32;i++){
       el('layer').value=i
       let y=layer(),L=D.layers[i]
       if(x===1&&y!==L.image)throw Error('image')
       if(L.image===254&&y!==T(255,x))throw Error('turn')
       if(L.image===1&&y!==x)throw Error('identity')
     }
   }
   for(let x of D.hot){
    el('launch').value=x
    for(let j=0;j<9;j++){el('step').value=j;render()}
   }
   for(let j=0;j<3;j++){el('sample').value=j;example()}
  }""")
  assert p.evaluate('document.documentElement.scrollWidth<=innerWidth')
  assert not errors,errors
  p.close()
 b.close()
print('PASS 2 widths, all launches and 8192 layer evaluations, 144 all-hot cuts, 3 change-only examples per width')
