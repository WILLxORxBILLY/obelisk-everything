from playwright.sync_api import sync_playwright
from pathlib import Path
import fitz,json,csv,shutil,os
assert __debug__
data={k:json.loads(Path("evidence/"+k+".json").read_text())for k in ["cut","panels","moving"]}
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
 for i,m in enumerate(['Matches S','6 of 6','Reject','97,155']):
    t.evaluate('go('+str(i)+')')
    assert not errors,errors
    assert m in t.locator('#stage').text_content(),(i,t.locator('#stage').text_content()[-300:])
    out=t.evaluate('Array.from(document.querySelectorAll("svg text")).filter(t=>{let b=t.getBBox();return b.x<0 || b.y<0 || b.x+b.width>1200 || b.y+b.height>590}).map(t=>t.textContent)')
    assert not out,(i,out)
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
 for w in [0,1]:
    t.evaluate('v=>setv({word:v,view:0})',w)
    assert has('Matches S')
    for j in range(3+w*2):
        t.evaluate('i=>setv({view:1,cut:i})',j)
        assert has('Different')
 t.evaluate('go(2);setv({source:0})')
 assert has('Accept')
 for v in range(1,26):
    t.evaluate('i=>setv({source:1,r:i})',v)
    assert has('Reject')
 t.set_viewport_size({'width':390,'height':840})
 for i in range(4):
    t.evaluate('i=>go(i)',i)
    assert t.evaluate('document.documentElement.scrollWidth')<=390
 assert not errors,errors
 b.close()
print('Offline lab, 4 print plates, SVG, both traces, all 25 rivals and small screen passed.')
