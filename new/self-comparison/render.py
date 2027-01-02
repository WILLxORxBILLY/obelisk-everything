from playwright.sync_api import sync_playwright
from pathlib import Path
import fitz,json,os,shutil,xml.etree.ElementTree as ET
assert __debug__
def read(k):return json.loads(Path('evidence/'+k+'.json').read_text())
data=read('forms')
html=Path('lab.html').read_text().replace('DATA_HERE',json.dumps(data,sort_keys=True,separators=(',',':')))
Path('index.html').write_text(html)
with sync_playwright()as p:
 b=p.chromium.launch(executable_path=os.environ.get('CHROMIUM',shutil.which('chromium')),args=['--no-sandbox'])
 t=b.new_page(viewport={'width':1350,'height':1100})
 errors=[];t.on('pageerror',lambda e:errors.append(str(e)))
 t.set_content(html)
 assert not errors,errors
 def check(w=''):
    assert not errors,errors
    if w:assert w in t.locator('#stage').inner_text() or w in t.locator('#stage').text_content(), w
    out=t.evaluate('Array.from(document.querySelectorAll("svg text")).filter(t=>{let b=t.getBBox();return b.x<0 || b.y<0 || b.x+b.width>1200 || b.y+b.height>638}).map(t=>t.textContent)')
    assert not out,out
 for i,m in enumerate(['DIFFERENT','CONTRADICTION','CANDIDATES']):
    t.locator('nav button').nth(i).click()
    check(m)
    with t.expect_download() as x:t.locator('#save').click()
    svg=x.value.path().read_text()
    ET.fromstring(svg)
    Path('plates/'+str(i+1)+'.svg').write_text(svg+'\n')
 assert t.evaluate("""()=>{
    go(0)
    for(let i=0;i<6;i++){
      $('mode').value=i%2;$('probe').value=i%3;draw()
      if($('stage').textContent.includes('DIFFERENT') !== (i===0))return false
    }
    go(1)
    for(let i=0;i<4;i++){
      $('fn').value=i;draw()
      if($('stage').textContent.includes('CONTRADICTION') !== (i===0))return false
    }
    go(2)
    for(let i=1;i<=28;i++)for(let j=0;j<=5;j++){
      $('index').value=i;$('step').value=j;draw()
      if(j===5&&document.querySelectorAll("svg rect[fill='#e2f1eb']").length!==0)return false
    }
    return true
 }""")
 t.set_viewport_size({'width':375,'height':840})
 for i in range(3):
    t.evaluate('go('+str(i)+')');check()
    assert t.evaluate('document.documentElement.scrollWidth<=375 && $("stage").scrollWidth>750')
 b.close()
 print('Six basis cases, four products or controls, 168 transcript states, SVG and mobile layouts passed.')
