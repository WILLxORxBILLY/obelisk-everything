from playwright.sync_api import sync_playwright
from pathlib import Path
import fitz,json,os,shutil,xml.etree.ElementTree as ET
assert __debug__
def read(k):return json.loads(Path('evidence/'+k+'.json').read_text())
data=dict(atlas=read('atlas'),traces=read('traces'))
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
 for i,m in enumerate(['RANK 2','BROKEN OF','CROSS TERMS','ORDER FAILURE']):
    t.locator('nav button').nth(i).click()
    check(m)
    with t.expect_download() as x:t.locator('#save').click()
    svg=x.value.path().read_text()
    ET.fromstring(svg)
    Path('plates/'+str(i+1)+'.svg').write_text(svg+'\n')
 assert t.evaluate("""()=>{
   go(0)
   for(let i=0;i<2;i++){
     $('read').value=i;$('spin').value=i?74:16;draw()
   }
   go(1)
   for(let n=0;n<2;n++)for(let i=0;i<4;i++){
     $('bank').value=n;$('case').value=i;draw()
     let want=i>=2?0:data.atlas[1+n].products[i].broken
     if(document.querySelectorAll("svg rect[fill='#b5461d']").length!==want)return false
   }
   go(2)
   for(let i=0;i<3;i++){
     $('r').value=i;draw();$('x').value=1;$('y').value=2;draw()
     if(document.querySelectorAll("svg rect[fill='#b5461d']").length!==2)return false
   }
   go(3)
   for(let n=0;n<2;n++)for(let i=0;i<2;i++){
     $('fork').value=n;$('law').value=i;draw()
     for(let j=0;j<=Number($('step').max);j++){$('step').value=j;draw()}
     if(!$('stage').textContent.includes(i?'COHERENT':'ORDER FAILURE'))return false
   }
   return true
 }""")
 t.set_viewport_size({'width':375,'height':840})
 for i in range(4):
    t.evaluate('go('+str(i)+')');check()
    assert t.evaluate('document.documentElement.scrollWidth<=375 && $("stage").scrollWidth>750')
 b.close()
 print('Four figures: projection, eight triangle controls, three tensor ranks, four complete paths, export and mobile passed.')
