"""Check the standalone diagrams and all displayed transitions."""
from playwright.sync_api import sync_playwright
from pathlib import Path
from dynamics import BANK
import fitz,json,os,shutil,xml.etree.ElementTree as ET
assert __debug__
data=dict(bank=BANK,factor=json.loads(Path('evidence/factor.json').read_text()),**json.loads(Path('evidence/dynamics.json').read_text()))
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
 let n=0
 for(let v=0;v<=2;v++){
  choose(v)
  for(let b of (v==2?['E']:['E','U']))for(let s of (v==2?[1]:[1,-1]))for(let i=0;i<(v==2?1:6);i++)for(let j=0;j<[2,6,1][v];j++){
   $('bank').value=b;$('law').value=s;idx=i;$('grade').checked=v==0&&j==1;$('slot').value=v==1?j:0;draw();n++
   for(const a of document.querySelectorAll('svg text')){
    const r=a.getBBox()
    if(r.x<0||r.x+r.width>1200||r.y<0||r.y+r.height>638)throw Error(a.textContent)
   }
  }
 }
 return n
 }""")
 assert n==193
 t.set_viewport_size({'width':375,'height':840})
 for i in range(3):
    t.locator('nav button').nth(i).click()
    assert t.evaluate('document.documentElement.scrollWidth<=375 && $("screen").scrollWidth>750')
 t.locator('nav button').first.click()
 for d in (1,-1):
    t.locator('#law').select_option(str(d))
    t.locator('#next').click();assert t.evaluate("idx")==d%6
    t.locator('#back').click();assert t.evaluate('idx===0')
 t.locator('#grade').check()
 t.locator('#bank').select_option('U')
 t.locator('#next').click();t.locator('#start').click()
 assert t.evaluate('idx===0')
 assert not errors,errors
 b.close()
 print('All',n,'settings, SVG text bounds, 3 narrow layouts, 3 SVG exports and both directions passed.')
