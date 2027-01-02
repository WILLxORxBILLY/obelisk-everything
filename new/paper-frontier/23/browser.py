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
 p.locator('#stage').screenshot(path=out/'roots.png')
 for k in ('curve','gram','steps','growth','gaps','layers'):
  (out/(k+'.svg')).write_text(p.locator('#'+k).inner_html()+'\n')
 p.click('#flat');p.click('#home');p.select_option('#pair','27')
 p.select_option('#s','9')
 p.click('#best')
 assert p.evaluate('Math.abs(proof.curve()-784/89181388800)<1e-16')
 p.click('#exact')
 assert p.evaluate('Math.abs(proof.curve()-1/256)<1e-15')
 assert p.evaluate("""()=>{for(let [id,f] of [['calls',proof.steps],['m',proof.growth]]){let e=document.getElementById(id);for(let i=+e.min;i<=+e.max;i++){e.value=i;f()}}
 for(let i=0;i<4;i++){document.getElementById('gap').value=i;proof.gaps()}
 return !document.body.innerText.match(/undefined|NaN/)}""")
 p.set_viewport_size({'width':390,'height':844})
 assert p.evaluate('document.body.scrollWidth<=390')
 p.close()
 p=b.new_page()
 p.on('pageerror',lambda e:errors.append(str(e)))
 p.evaluate('HTMLCanvasElement.prototype.getContext=()=>null')
 p.set_content(Path('atlas.html').read_text())
 assert not p.evaluate('proof.gl')
 assert p.evaluate("""()=>{let e=document.getElementById("s");for(let v of e.options){e.value=v.value;proof.choose()}return e.options.length===135}""")
 assert not errors,errors
 print('WebGL, 135 singular panels, 14 budgets, 31 ranks, endpoint scores, narrow screen and fallback passed.')
 b.close()
