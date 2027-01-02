from playwright.sync_api import sync_playwright
from pathlib import Path
import fitz,json,csv,shutil,os
assert __debug__
data={k:json.loads(Path("evidence/"+k+".json").read_text())for k in ["parent","integration","parses","cad"]}
html=Path('lab.html').read_text().replace('DATA_HERE',json.dumps(data,sort_keys=True,separators=(',',':')))
Path('index.html').write_text(html)
with sync_playwright()as p:
 b=p.chromium.launch(executable_path=os.environ.get('CHROMIUM',shutil.which('chromium')),args=['--no-sandbox'])
 t=b.new_page(viewport={'width':1340,'height':1100})
 errors=[];t.on('pageerror',lambda e:errors.append(str(e)))
 t.set_content(html)
 assert not errors,errors
 book=fitz.open()
 names=t.evaluate('names')
 for i,m in enumerate(["2 blocks","256 / 256","Exact equality","Six other","10 represented","21 VALID"]):
    t.evaluate('go('+str(i)+')')
    assert not errors,errors
    assert m in t.locator('#stage').text_content(),(i,t.locator('#stage').text_content()[-300:])
    out=t.evaluate('Array.from(document.querySelectorAll("svg text")).filter(t=>{let b=t.getBBox();return b.x<0 || b.y<0 || b.x+b.width>1200 || b.y+b.height>590}).map(t=>t.textContent)')
    assert not out,(i,out)
    assert not t.evaluate('Array.from(document.querySelectorAll("svg text")).some(x=>/^#[a-z0-9]{6}$/.test(x.textContent))')
    a=fitz.open(stream=t.pdf(print_background=True,prefer_css_page_size=True),filetype='pdf')
    assert len(a)==1,(i,len(a))
    book.insert_pdf(a)
    with t.expect_download() as x:t.get_by_text('Save SVG').click()
    svg=x.value.path().read_text()
    assert svg.startswith('<svg')
    Path('plates/'+str(i+1)+'.svg').write_text(svg+'\n')
 book.set_toc([[1,s,i+1]for i,s in enumerate(names)])
 book.save('plates/Atlas.pdf',deflate=True,no_new_id=True)
 def has(word):return word in t.locator('#stage').text_content()
 t.evaluate('go(0);setv({cycle:1})');assert has('244')
 t.evaluate('go(1)')
 for v in range(8):t.evaluate('i=>setv({cut:i})',v)
 assert t.evaluate('chosen().s')==[96,20,38,36,194,98,182,242]
 t.evaluate('go(2);setv({cross:1})');assert has('Mismatch')
 t.evaluate('setv({convention:1,cross:0})');assert has('Exact equality')
 assert t.evaluate('''()=>{let n=0
 for(let conv of [0,1]){
  $('convention').value=conv
  for(let a=0;a<120;a++){
   $('actor').value=a
   for(let i=0;i<128;i++){
    $('which').value=i
    let {h,x,w,s}=chosen()
    if(new Set(s).size!==8||s.at(-1)!==tx(x,h))return false
    n++
   }
  }
 }
 return n}''')==30720
 t.evaluate('go(3)')
 for i in range(120):
    t.evaluate("i=>{$('actor').value=i;updateInputs()}",i)
    assert has('A common replacement')
 t.evaluate('go(4)')
 for i in range(1,9):
    t.evaluate('i=>{mask=0;setv({count:i})}',i)
    t.locator('svg [role=button]').first.click()
    assert has('7 + 1')
 t.set_viewport_size({'width':390,'height':840})
 for i in range(6):
    t.evaluate('i=>go(i)',i)
    assert t.evaluate('document.documentElement.scrollWidth')<=390
 assert not errors,errors
 b.close()
print('Six plates, SVG export, both sections, 30720 interactive routes, guards, reuse and phone width passed.')
