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
 p.locator('#stage').screenshot(path=out/'loops.png')
 for k in ('loop','matrix','delay','mass','sensor','guard'):
  (out/(k+'.svg')).write_text(p.locator('#'+k).inner_html()+'\n')
 p.locator("#history").screenshot(path=out/"history.png")
 p.select_option("#column","2");assert "0 visible" in p.locator("#actual").inner_text()
 p.select_option("#column","-1");p.click("#plan");p.click("#iso")
 p.click('#prev');p.click('#end');p.click('#flat');p.click('#home')
 p.select_option('#direction','inv')
 assert p.evaluate("""()=>{let by=id=>document.getElementById(id)
 for(let id of ['size','rank','label','layer','step','edge','row']){
  let e=by(id); for(let i=+e.min;i<=+e.max;i++){e.value=i;e.oninput()}}
 for(let p of by('pair').options){
  by('pair').value=p.value
  for(let t of by('term').options){by('term').value=t.value;proof.loops(true)}}
 return !document.body.innerText.match(/undefined|NaN/)}""")
 p.set_viewport_size({'width':390,'height':844})
 assert p.evaluate('document.body.scrollWidth<=390')
 p.close()
 p=b.new_page()
 p.on('pageerror',lambda e:errors.append(str(e)))
 p.evaluate('HTMLCanvasElement.prototype.getContext=()=>null')
 p.set_content(Path('atlas.html').read_text())
 assert not p.evaluate('proof.gl')
 assert not errors,errors
 print('WebGL, 3312 loop pairs, every slider, narrow screen and fallback passed.')
 b.close()
