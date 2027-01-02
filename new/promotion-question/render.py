from playwright.sync_api import sync_playwright
from pathlib import Path
import fitz,json,os,shutil,xml.etree.ElementTree as ET
assert __debug__
def read(k):return json.loads(Path('evidence/'+k+'.json').read_text())
data=dict(cases=read("cases"),audit=read("audit"),continuation=read("continuation"))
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
 for i,m in enumerate(["LIVE  0","TURN MINIMUM","INVOLUTION","NO EXTENSION"]):
    t.locator('nav button').nth(i).click()
    check(m)
    with t.expect_download() as x:t.locator('#save').click()
    svg=x.value.path().read_text()
    ET.fromstring(svg)
    Path('plates/'+str(i+1)+'.svg').write_text(svg+'\n')
 assert t.evaluate("""()=>{
   go(0)
   const stage=s=>$('stage').textContent.includes(s)
   for(let k=0;k<4;k++)for(let x=0;x<4;x++)for(let n=0;n<2;n++){
      $('fix').value=k;$('probe').value=x;$('signal').value=n;draw()
      let d=data.cases.demo[0]
      if(!stage('LIVE  '+d.f[x]+'     /     FROZEN  '+d.grid[k][x]))return false
   }
   go(1)
   for(let [x,y,z,u,v,w,o]of data.audit.gate){
     $('x').value=x;$('y').value=y;$('z').value=z;draw()
     if(!stage('w + v  =  '+lab[w]+' + '+lab[v])||!$('caption').textContent.includes('outputs '+lab[o]+'.'))return false
   }
   go(2)
   for(let n=0;n<2;n++){
     $('r').value=n;$('r').dispatchEvent(new Event('input',{bubbles:true}))
     let d=data.cases.demo[1+n]
     $('move').click()
     if(get('x')!==d.moved[1])return false
     for(let x in d.g){
        $('x').value=x;draw()
        if(!$('caption').textContent.includes('Input '+x+' goes to '+d.g[x]+' and back to '+x+'.'))return false
     }
   }
   go(3)
   for(let i=0;i<8;i++)for(let j=0;j<4;j++){
     $('one').value=i&1;$('two').value=i>>1&1;$('both').value=i>>2;$('lift').value=j;draw()
     if(!stage([0,3,5,6].includes(i)?'EXTENDS':'NO EXTENSION'))return false
   }
   return true
 }""")
 t.set_viewport_size({'width':375,'height':840})
 for i in range(4):
    t.evaluate('go('+str(i)+')');check()
    assert t.evaluate('document.documentElement.scrollWidth<=375 && $("stage").scrollWidth>750')
 b.close()
 print('Four exported plates. All 32 reader, 64 gate, 272 feedback and 32 projection states and four mobile layouts passed.')
