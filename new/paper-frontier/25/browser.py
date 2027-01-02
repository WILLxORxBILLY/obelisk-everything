from pathlib import Path
from playwright.sync_api import sync_playwright
import sys,shutil
out=Path(sys.argv[1])
with sync_playwright() as pw:
 b=pw.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox','--enable-unsafe-swiftshader'])
 p=b.new_page(viewport={'width':1320,'height':1040},device_scale_factor=1.25)
 errors=[];p.on('pageerror',lambda e:errors.append(str(e)))
 p.set_content(Path('atlas.html').read_text())
 assert not errors,errors
 assert p.evaluate('proof.gl')
 p.locator('#stage').screenshot(path=out/'history.png')
 for k in ('matrix','cases','memory','layers','route','roc','design','join'):
  (out/(k+'.svg')).write_text(p.locator('#'+k).inner_html()+'\n')
 assert "6, 8, 9" in p.locator('#mismatch').inner_text()
 p.select_option('#col','-2')
 assert '0 visible' in p.locator('#mismatch').inner_text()
 p.select_option('#col','-1')
 p.select_option('#trial','1')
 assert '0 visible' in p.locator('#mismatch').inner_text()
 p.locator('#stage').screenshot(path=out/'success.png')
 p.select_option('#trial','0')
 for id in ['iso','flat','home','plus','end','minus','best']:p.click('#'+id)
 assert p.evaluate("""()=>{let e=x=>document.getElementById(x)
 for(let id of ['case','dim','round','first','second']){
  let t=e(id); for(let i=+t.min;i<=+t.max;i++){t.value=i;t.oninput()}
 }
 for(let m of [0,1,2,3])for(let r=17;r<=23;r++){e('mode').value=m;e('round').value=r;proof.layers()}
 for(let d of [1,128,254])for(let a of [0,1]){e('dim').value=d;e('mix').value=a*1e6;proof.memory(false)}
 for(let i of [0,1,2]){e('budget').value=i;e('budget').onchange();for(let j=0;j<=+e('radius').max;j++){e('radius').value=j;e('radius').oninput()}}
 let hist=[0,0,0];for(let i=1;i<=1023;i++){e('label').value=i;hist[proof.route(false)-9]++}if(hist.join()!=='128,641,254')return false;
 return !document.body.innerText.match(/undefined|NaN/)}""")
 p.set_viewport_size({'width':390,'height':844})
 assert p.evaluate('document.body.scrollWidth<=390')
 p.close()
 p=b.new_page()
 p.on('pageerror',lambda e:errors.append(str(e)))
 p.evaluate("HTMLCanvasElement.prototype.getContext=()=>null")
 p.set_content(Path('atlas.html').read_text())
 assert not p.evaluate('proof.gl') and len(p.locator('svg').all())==8
 assert not errors,errors
 b.close()
print('Passed WebGL, eight SVG plates, failed projection and full return, camera and step controls, 45 cases, 255 dimensions, four schedules, 1023 live guards, narrow screen and no-WebGL replay.')
