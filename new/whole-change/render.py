from playwright.sync_api import sync_playwright
from pathlib import Path
import fitz,json,os,shutil,xml.etree.ElementTree as ET
assert __debug__
def read(k):return json.loads(Path('evidence/'+k+'.json').read_text())
data=read('results')
data['cad']=read('cad')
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
 for i,m in enumerate(['NEW CHANGE','18 STEP','Survivors','16 REVERSIBLE','XOR OF TESTS','128 HOT']):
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
 for i in range(4):
    setv('who',i,'full',0);check('NEW CHANGE' if i in [0,1] else 'ENDPOINT ONLY')
 setv('who',0,'full',1);check('APPEARS PARTIAL')
 t.evaluate('go(1)')
 for s in [-65,0,60]:setv('yaw',s,'pitch',54)
 assert t.evaluate('''()=>V.slice(1).every(a=>{
  let n=pop(data.chart.dual[a])
  for(let k=0;k<n;k++)if(residual(a,k).filter(x=>x===3).length!==2**(n-k)-2)return false
  return true})''')
 t.evaluate('go(2)');setv('a',32,'n',2);check('Survivors = 2^1 − 2 = 0')
 t.evaluate('go(3)')
 for i in range(16):
    setv('mask',i)
    t.get_by_text('Complement',exact=True).click()
    assert t.evaluate('get("mask")')==15-i
 assert t.evaluate('''()=>list(128).every(i=>{
 let r=qstate(i,0),s=qstate(i,1)
 return (r.answers[0]^r.answers[1])===1 && r.answers.join()===s.answers.join() && r.weight+s.weight===64 &&
 [28,36].includes(r.weight) && !(qstate(i,2).answers[0]|qstate(i,3).answers[1])
 })''')
 t.evaluate('go(4)');setv('t',127,'flip',3);check('two zeroes')
 assert t.evaluate('''()=>Object.keys(data.chart.prices).every(k=>{
 let a=+k,n=data.chart.prices[k].length
 function pass(l){let {u,rem}=query(a,l);return rem.every(x=>x===u||x===(u^a))}
 return pass(n)&&!pass(n-1)
 })''')
 t.evaluate('go(5)');setv('type',119,'slot',8);check('ISOLATED')
 t.set_viewport_size({'width':375,'height':840})
 for i in range(6):
    t.evaluate('go('+str(i)+')');check()
    assert t.evaluate('document.documentElement.scrollWidth<=375 && $("stage").scrollWidth>750')
 b.close()
 print('Six interactive plates, 255 masks, 16 complements, 128 readers and 120 selectors, SVG and mobile layout passed.')
