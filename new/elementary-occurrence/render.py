from playwright.sync_api import sync_playwright
from pathlib import Path
import fitz,json,os,shutil,xml.etree.ElementTree as ET
assert __debug__
def read(k):return json.loads(Path('evidence/'+k+'.json').read_text())
data=read('results')
data['memory']=read('memory')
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
 for i,m in enumerate(['OCCURRENCE FREE','CONSISTENT','80 VALID','POINT SUPPORT','15,360','FIRST MISSED','13 REUSABLE']):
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
 t.evaluate('go(0)');setv('access',1);check('RESOLVED')
 t.evaluate('go(1)');setv('lift',1,'split',1);check('FAILED')
 setv('split',0,'depth',6);check('531,441')
 t.evaluate('go(2)');setv('angle',-50,'height',58,'levels',2)
 assert t.locator('polygon').count()==78
 t.evaluate('go(3)');setv('arity',1,'look',4,'beyond',5);check('387,420,489')
 t.evaluate('go(4)')
 for r in range(2):
    for j in range(8):
        setv('order',r,'step',j,'level',5)
        check('Case '+str(data['strict'][r]['root'][1][j])+' survives')
 t.evaluate('go(5)')
 for i,kind in enumerate(['any','charged','basis']):
    setv('mode',i)
    l,tests=data['probes']['mon'][kind]
    for j,(m,ab)in enumerate(tests):
        setv('count',j)
        if m:
            s=''.join(str((data['probes']['B'][ab[0]]&y).bit_count()%2)for y in l[:j])or 'empty'
            assert [v for v in t.locator("svg text").all_text_contents() if v.startswith("grade ")]==["grade "+str(a).rjust(3)+"   "+s for a in ab]
        else:check('All edges visible')
 t.evaluate('go(6)')
 for i,(g,f,w) in enumerate(data['memory']['cases']):
    for v in range(1,4):
        setv('row',i,'input',v-1)
        check('Ever moved     '+('no' if v in f else 'yes'))
        check('Final grade     '+'0abc'[g[v]])
 t.set_viewport_size({'width':375,'height':840})
 for i in range(7):
    t.evaluate('go('+str(i)+')');check()
    assert t.evaluate('document.documentElement.scrollWidth<=375 && $("stage").scrollWidth>750')
 b.close()
 print('Seven interactive plates, two sign sections, failed splits, CAD rotation, all probe prefixes, 39 movement tests, SVG exports and phone layout passed.')
