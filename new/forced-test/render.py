"""Render the standalone lab, exercise every frame in Chromium and export three plates."""
from playwright.sync_api import sync_playwright
from pathlib import Path
import fitz,json,os,shutil,xml.etree.ElementTree as ET
assert __debug__
data=json.loads(Path('evidence/paths.json').read_text())
html=Path('lab.html').read_text().replace('DATA_HERE',json.dumps(data,sort_keys=True,separators=(',',':')))
Path('index.html').write_text(html)
with sync_playwright()as p:
 b=p.chromium.launch(executable_path=os.environ.get('CHROMIUM',shutil.which('chromium')),args=['--no-sandbox'])
 t=b.new_page(viewport={'width':1350,'height':1120})
 errors=[];t.on('pageerror',lambda e:errors.append(str(e)))
 t.set_content(html)
 assert not errors,errors
 for j,k in enumerate([0,2,4],1):
    t.locator('nav button').nth(k).click()
    with t.expect_download() as x:t.locator('#save').click()
    svg=x.value.path().read_bytes()
    ET.fromstring(svg);file=Path('plates/'+str(j)+'.svg');file.write_bytes(svg)
    with fitz.open(file) as f:assert f[0].get_pixmap().width>=800
 n=t.evaluate("""() => {
  let count=0
  for(let k=0;k<cases.length;k++){
    const items=data[cases[k][0]].events;
    for (let h=0;h<items.length-1;h++){
      set(k,h);
      const e=items[h],content=$('screen').textContent;
      if(!content.includes(e.action.join("  →  "))||!content.includes(e.rank+' / '))throw Error('bad step')
      for (const a of document.querySelectorAll('svg text')){
         const r=a.getBBox();if(r.x<0||r.x+r.width>1200||r.y<0||r.y+r.height>638)throw Error(a.textContent)
      }
      $('extract').click();if(!$('counter').textContent.includes('outside'))throw Error('missing control')
      count++
    }
  }
  return count
 }""")
 assert n==123,n
 t.locator('#next').click();assert t.locator('#position').text_content()=='1 / 59'
 t.locator('#play').click();t.wait_for_function("t>0");t.locator('#play').click()
 t.set_viewport_size({'width':375,'height':840})
 for i in range(5):
    t.locator('nav button').nth(i).click()
    assert t.evaluate('document.documentElement.scrollWidth<=375 && $("screen").scrollWidth>750')
 assert not errors,errors
 b.close()
 print('All',n,'frames, separating controls, 5 narrow layouts and 3 SVG exports passed.')
