from cad import layout
from playwright.sync_api import sync_playwright
from pathlib import Path
import fitz,json,csv,shutil,os
assert __debug__
data={k:json.loads(Path('evidence/'+k+'.json').read_text())for k in ['pack','search','atlas','signed','price']}
data['layout']=layout()
A=data['atlas']
def local(t):return sum((sum((x&a).bit_count()%2 for x in t)==2)<<i for i,a in enumerate(A['local']))
data['localMasks']=[local(list(map(int,t[:10])))for t in list(csv.reader(open('peer/charts.csv')))[1:]]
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
 for i,m in enumerate(['250 trees','First exchange','Exact return','60 SOLIDS','231','28/81','FREQUENCIES']):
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
 t.evaluate('go(0)');t.get_by_text('Drop fourth').click();assert has('16')
 t.get_by_text('Clear',exact=True).click();assert has('12,096')
 t.evaluate('go(1);setv({cut:0})');assert has('0 / 9')
 for i,k in enumerate(data['search']['ablate'][0]):
    assert t.evaluate("i=>[1,2,3].every(x=>[1,2,3].every(y=>{let w=D.search.flip,a=swap(x,y,w.map((k,j)=>j===i?null:k));a.splice(i+1,1);return JSON.stringify(a)===JSON.stringify(swap(x,y,w.filter((_,j)=>j!==i)))}))",i)
    t.evaluate('i=>setv({cut:i})',i+1);assert has(str(k)+' / 9')
 t.evaluate('go(2);setv({alt:1})');assert has('Sign defect')
 for j in range(6):
    t.evaluate('v=>setv({alt:0,x:v%3,sg:Math.floor(v/3)})',j);assert has('Exact return')
 t.evaluate('go(3);setv({yaw:55,tilt:24,pin:28})');assert has('PIN   28')
 t.evaluate('go(4);setv({key:1})');assert has('INVALID')
 t.evaluate('go(5);setv({dim:0})');assert has('One bit attains')
 t.evaluate('go(6);setv({seed:0,a:1,b:1})');assert has('third value wins')
 t.set_viewport_size({'width':390,'height':840})
 for i in range(7):
    t.evaluate('i=>go(i)',i)
    assert t.evaluate('document.documentElement.scrollWidth')<=390
 assert not errors,errors
 b.close()
print('Browser 7 print plates, SVG downloads, guard deletion, 11 skips, 6 lifts, 3D, alias, dimension, routing and mobile passed.')
