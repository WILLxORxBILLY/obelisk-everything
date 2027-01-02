from playwright.sync_api import sync_playwright
from pathlib import Path
import fitz,json,os,shutil,xml.etree.ElementTree as ET
assert __debug__
def read(k):return json.loads(Path('evidence/'+k+'.json').read_text())
data=read("audit")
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
 for i,m in enumerate(["DIRECT ROW","ACCESS TEST","512 PEER"]):
    t.locator('nav button').nth(i).click()
    check(m)
    with t.expect_download() as x:t.locator('#save').click()
    svg=x.value.path().read_text()
    ET.fromstring(svg)
    Path('plates/'+str(i+1)+'.svg').write_text(svg+'\n')
 count=t.evaluate("""()=>{
  let count=0
  for(let p=0;p<3;p++){
   go(p)
   for(let s=0;s<[1,4,64][p];s++){
    if(p)$(['','test','hit'][p]).value=s
    draw()
    let r=p===0?data.tests[1]:p===1?data.tests[s]:data.banks[s]
    for(let w=0;w<r.M.length;w++)for(let j=0;j<(p?2:3);j++){
       $('w').value=w;$(p?'access':'probe').value=j;draw();count++
       let content=$('stage').textContent
       if(p){
          let a=terminal(r,w,!j)
          if(!content.includes(a.label)||((a.n>=0)!==(a.readings[0]!==a.readings[1])))return -1
       }else if(w===1&&(!content.includes('DIRECT ROW   SAME')||!content.includes(j?'1 → 1':'1 → 0')))return -2
    }
   }
  }
  return count
 }""")
 assert count==1062,count
 t.set_viewport_size({'width':375,'height':840})
 for i in range(3):
    t.evaluate('go('+str(i)+')');check()
    assert t.evaluate('document.documentElement.scrollWidth<=375 && $("stage").scrollWidth>750')
 b.close()
 print('Three plate exports, all',count,'settings and three mobile layouts passed.')
