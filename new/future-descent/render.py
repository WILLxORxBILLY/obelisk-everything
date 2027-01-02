from core import *
from playwright.sync_api import sync_playwright
import fitz,shutil,os
data=json.load(open('evidence/hull.json'))
data['vis']=json.load(open('evidence/visibility.json'))
data['book']=json.load(open('evidence/compiler.json'))
html=Path('lab.html').read_text().replace('DATA_HERE',json.dumps(data,sort_keys=True))
Path('index.html').write_text(html)
with sync_playwright() as p:
 b=p.chromium.launch(executable_path=os.environ.get('CHROMIUM',shutil.which('chromium')),args=['--no-sandbox'])
 t=b.new_page(viewport={'width':1340,'height':1100})
 errors=[];t.on('pageerror',lambda e:errors.append(str(e)))
 t.set_content(html)
 assert not errors,errors
 book=fitz.open()
 names=t.evaluate('names')
 for i,m in enumerate(['ACC','Leaf 4','100 / 100','102 solids','53','28/81','9 / 27','648 failures']):
    t.evaluate('go('+str(i)+')')
    assert not errors,errors
    assert m in t.locator('#stage').text_content(),(i,t.locator('#stage').text_content()[-300:])
    assert t.evaluate('Array.from(document.querySelectorAll("svg text")).every(t=>{let b=t.getBBox();return b.x>=0 && b.y>=0 && b.x+b.width<=1200 && b.y+b.height<=590})'),i
    a=fitz.open(stream=t.pdf(print_background=True,prefer_css_page_size=True),filetype='pdf')
    assert len(a)==1,(i,len(a))
    book.insert_pdf(a)
    with t.expect_download() as x:t.get_by_text('Save SVG').click()
    assert x.value.path().read_text().startswith('<svg')
 book.set_toc([[1,s,i+1]for i,s in enumerate(names)])
 book.save('plates/Atlas.pdf',deflate=True,no_new_id=True)
 t.evaluate('go(0);advance()')
 t.evaluate('go(1)')
 for i,x in enumerate(H):
    t.evaluate("i=>{$('h').value=i;draw()}",i)
    assert string(x[:3])in t.locator('#stage').text_content()
 t.evaluate("go(2);$('step').value=100;draw()")
 for m,d in enumerate([ten,four]):
    for i,x in enumerate(H):
        v=t.evaluate("([i,m])=>{$('machine').value=m;$('h').value=i;draw();$('step').value=100;draw();return Array.from(document.querySelectorAll('svg text')).filter(t=>Math.floor(Number(t.getAttribute('y')))==485).map(t=>t.textContent).join('')}",[i,m])
        assert v==string(d[shift(x)]),(v,x)
 t.evaluate('go(3)')
 t.evaluate("$('rot').value=120;$('tilt').value=44;draw()")
 assert t.locator('svg ellipse').count()==200
 t.evaluate('go(4);preset(60,60)');assert 'corner alone' in t.locator('#stage').text_content()
 t.evaluate('go(5)')
 for j in range(4):
    for k in range(12):
        t.evaluate("([j,k])=>{$('d').value=j;$('k').value=k+1;draw()}",[j,k])
        assert data['vis'][str(3**(j+1))][k]in t.locator('#stage').text_content()
 t.evaluate('go(6);defect()')
 assert 'Wrong repeated value'in t.locator('#stage').text_content()
 t.evaluate('go(7)')
 t.locator('[data-pair="0,1"]').click()
 assert t.evaluate("num('a')==0 && num('b')==1")
 t.set_viewport_size({'width':375,'height':810})
 for i in range(8):
    t.evaluate('go('+str(i)+')')
    assert t.evaluate('document.documentElement.scrollWidth<=375 && document.querySelector("#stage").scrollWidth>=850'),i
 assert not errors,errors
 print('8 vector plates / 8 SVG exports / 2 viewport sizes / 27 preparations / 54 advances / 48 visibility points / 2 negative views')
 b.close()
