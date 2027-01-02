"""Export and check the offline viewer against the charged incidence table."""
from playwright.sync_api import sync_playwright
from pathlib import Path
from audit import G,R
import fitz,json,os,shutil,xml.etree.ElementTree as ET
assert __debug__
data=dict(rows=G,charged=R)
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
 n=t.evaluate("""() => {
    let count=0
    for(let k=0;k<3;k++){
      choose(k)
      for(const item of $('grade').options){
        $('grade').value=item.value;
        for(let h=0;h<(k===2?28:1);h++){
          idx=h;
          for (let m=0;m<=1;m++){
            extra=!!m;draw();count++;
            if(m!==+$('more').textContent.includes('remain'))throw Error('control')
            if(h===0||h===27)for(const a of document.querySelectorAll('svg text')){
              const r=a.getBBox();if(r.x<0||r.x+r.width>1200||r.y<0||r.y+r.height>638)throw Error(a.textContent)
            }
          }
        }
      }
    }
    return count
 }""")
 assert n==6730,n
 t.set_viewport_size({'width':375,'height':840})
 for i in range(3):
    t.locator('nav button').nth(i).click()
    assert t.evaluate('document.documentElement.scrollWidth<=375 && $("screen").scrollWidth>750')
 t.locator('#next').click();assert t.evaluate("idx===1")
 t.locator('#back').click();assert t.evaluate("idx===0")
 t.locator('#test').click();assert t.evaluate("extra")
 assert not errors,errors
 b.close()
 print('All',n,'settings, sample text bounds, 3 narrow layouts and 3 SVG exports passed.')
