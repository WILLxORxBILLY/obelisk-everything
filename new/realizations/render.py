"""Check the standalone diagrams and all displayed transitions."""
from playwright.sync_api import sync_playwright
from pathlib import Path
import fitz,json,os,shutil,xml.etree.ElementTree as ET
assert __debug__
data=json.loads(Path('evidence/atlas.json').read_text())
html=Path('lab.html').read_text().replace('DATA_HERE',json.dumps(data,sort_keys=True,separators=(',',':')))
Path('index.html').write_text(html)
with sync_playwright()as p:
 b=p.chromium.launch(executable_path=os.environ.get('CHROMIUM',shutil.which('chromium')),args=['--no-sandbox'])
 t=b.new_page(viewport={'width':1330,'height':1070})
 errors=[];t.on('pageerror',lambda e:errors.append(str(e)))
 t.set_content(html);assert not errors,errors
 for k in range(3):
    t.locator('nav button').nth(k).click()
    with t.expect_download() as x:t.locator('#save').click()
    svg=x.value.path().read_bytes()
    ET.fromstring(svg);file=Path('plates/'+str(k+1)+'.svg');file.write_bytes(svg)
    with fitz.open(file) as f:assert f[0].get_pixmap().width>=800
 count=t.evaluate("""() => {
 let count=0;
 function check(){
    count++;
    for(const a of document.querySelectorAll('svg text')){
      const r=a.getBBox();if(r.x<0||r.x+r.width>1200||r.y<0||r.y+r.height>638)throw Error(a.textContent)
    }
 }
 for(let [i,k]of ['Path','Square'].entries()){
   choose(i);
   for(let z of data[k].cycles){
      phases=[z.z,z.z];
      for(let grade of [false,true]){$('grade').checked=grade;draw();check()}
   }
 }
 choose(2);
 for(let j=0;j<=15;j++){$('steps').value=j;draw();check()}
 return count
 }""")
 assert count==232
 t.set_viewport_size({'width':375,'height':840})
 for k in range(3):
    t.locator('nav button').nth(k).click()
    assert t.evaluate('document.documentElement.scrollWidth<=375 && $("screen").scrollWidth>750')
 t.locator('#six').click()
 assert t.evaluate('+$("steps").value')==6
 t.locator('nav button').nth(1).click()
 t.locator('#grade').uncheck();t.select_option('#side','1')
 t.locator('#all').click();t.locator('#b').click()
 assert t.evaluate('phases')==[[0]*4,[1,2,1,1]]
 t.locator('#reset').click()
 assert t.evaluate('phases')==[[0]*4]*2
 assert not errors,errors
 b.close()
 print('All 216 individual phase/label variants, 16 product powers, 3 narrow layouts and 3 SVG exports passed.')
