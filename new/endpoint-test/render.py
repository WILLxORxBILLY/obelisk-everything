from playwright.sync_api import sync_playwright
from pathlib import Path
import fitz,json,os,shutil,xml.etree.ElementTree as ET
assert __debug__
def read(k):return json.loads(Path('evidence/'+k+'.json').read_text())
data=read('study')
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
 def setv(*a):
    t.evaluate('a=>{for(let i=0;i<a.length;i+=2){let v=$(a[i]);v.value=a[i+1];v.dispatchEvent(new Event("input",{bubbles:true}))}}',a)
    check()
 book=fitz.open()
 names=t.evaluate('names')
 for i,m in enumerate(['EXCHANGED','POSSIBLE PAIRS','SEPARATED','SHARP DEGREE']):
    t.locator('nav button').nth(i).click()
    check(m)
    a=fitz.open(stream=t.pdf(print_background=True,prefer_css_page_size=True),filetype='pdf')
    assert len(a)==1,(i,len(a))
    book.insert_pdf(a)
    with t.expect_download() as x:t.locator('#save').click()
    svg=x.value.path().read_text()
    assert svg.startswith('<svg')
    ET.fromstring(svg)
    Path('plates/'+str(i+1)+'.svg').write_text(svg+'\n')
 book.set_toc([[1,s,i+1]for i,s in enumerate(names)])
 book.save('plates/Atlas.pdf',deflate=True,no_new_id=True)
 t.evaluate('go(0)')
 for i in [-80,0,80]:setv('yaw',i,'elev',30,'end',1)
 t.evaluate('go(1)')
 assert t.evaluate("""()=>{
  for(let i=1;i<=255;i++){
     $('h').value=i; $('n').value=i%7; $('label').value=i%64; draw();
     if(document.querySelectorAll("svg rect[fill='#e2f1eb']").length !== (64>>(i%7)))return false
  }
  return true
 }""")
 t.evaluate('go(2)')
 for i in range(4):
    for j in range(3):
        setv('pair',i,'deg',j)
        check('SEPARATED' if j==2 else 'INDISTINGUISHABLE')
 t.evaluate('go(3)')
 for r in range(4):
    for j in range(3):setv('rank',r,'kind',j)
 t.set_viewport_size({'width':375,'height':840})
 for i in range(4):
    t.evaluate('go('+str(i)+')');check()
    assert t.evaluate('document.documentElement.scrollWidth<=375 && $("stage").scrollWidth>750')
 b.close()
 print('Four plates / 255 axes, 12 degree cases, 12 cost views, export and mobile layout passed.')
