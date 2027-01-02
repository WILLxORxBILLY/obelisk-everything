from playwright.sync_api import sync_playwright
from pathlib import Path
import fitz,json,csv,shutil,os
assert __debug__
data={k:json.loads(Path("evidence/"+k+".json").read_text())for k in ["bank","orders"]}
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
 for i,m in enumerate(["accepted","Word 12","TESSERACT","matching cases","Split detected","Exact table"]):
    t.evaluate('go('+str(i)+')')
    assert not errors,errors
    assert m in t.locator('#stage').text_content(),(i,t.locator('#stage').text_content()[-300:])
    out=t.evaluate('Array.from(document.querySelectorAll("svg text")).filter(t=>{let b=t.getBBox();return b.x<0 || b.y<0 || b.x+b.width>1200 || b.y+b.height>590}).map(t=>t.textContent)')
    assert not out,(i,out)
    assert not t.evaluate('Array.from(document.querySelectorAll("svg text")).some(x=>/^#[a-z0-9]{6}$/.test(x.textContent))')
    if i==1:assert t.evaluate('Array.from(document.querySelectorAll("svg text")).filter(x=>x.textContent==="12").length')==1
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
 t.evaluate('go(0)')
 for i,d in enumerate(data['bank']['examples']):
    t.evaluate('([i,k])=>setv({ex:i,div:k})',[i,d[3]])
    assert has('accepted') and has('Absent')
 t.evaluate('go(1);setv({order:1})')
 assert t.evaluate('Array.from(document.querySelectorAll("svg text")).filter(x=>x.textContent==="12").length')==0
 t.evaluate('go(2)')
 for i,r in enumerate(data['orders']['four']['records']):
    t.evaluate('i=>setv({rec:i,angle:i*15})',i)
    assert has('   →   '.join(map(str,r['w'])))
 t.evaluate('go(3)')
 for i in range(10):
    for a in [[4,1,2,32],[223,37,78,113],[0,0,0,0]]:
        t.evaluate('([i,a])=>setv({case:i,probe0:a[0],probe1:a[1],probe2:a[2],probe3:a[3]})',[i,a])
        assert has('matching cases') and t.evaluate('Array.from(document.querySelectorAll("svg text")).filter(x=>x.textContent.endsWith(" / 10")).every(x=>x.textContent==="0 / 10")')
 t.evaluate('go(4)')
 for i in range(90):
    t.evaluate('i=>setv({split:i})',i)
    assert has('Split detected')
 for i in [1,2]:
    t.evaluate('i=>setv({side:i})',i)
    assert has('Endpoint matches')
 t.evaluate('go(5)')
 for i in [1,2,3]:
    t.evaluate('i=>setv({cut:i})',i)
    assert has('Rival table') and has('Absent')
 t.set_viewport_size({'width':390,'height':840})
 for i in range(6):
    t.evaluate('i=>go(i)',i)
    assert t.evaluate('document.documentElement.scrollWidth')<=390
 assert not errors,errors
 b.close()
print('Offline lab, six plates, SVG, 74 splits, 24 orders, 30 panels, 90 guards, 3 actual tables and phone layout passed.')
