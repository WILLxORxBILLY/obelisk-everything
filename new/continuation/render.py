from relation import *
from playwright.sync_api import sync_playwright
import fitz,os,shutil
def load(k):return json.loads(Path('data/'+k+'.json').read_bytes())
D=dict(routing=load('routing'),**load('census'),banks=load('banks'),fixed=load('native')['fixed'])
html=Path('lab.html').read_text().replace('DATA_HERE',json.dumps(D,separators=(',',':')))
Path('index.html').write_text(html)
with sync_playwright() as w:
    b=w.chromium.launch(executable_path=os.environ.get('CHROMIUM',shutil.which('chromium')),args=['--no-sandbox'])
    p=b.new_page(offline=True,viewport={'width':1250,'height':995})
    errs=[]
    p.on('pageerror',lambda e:errs.append(str(e)))
    p.set_content(html)
    pdf=fitz.open()
    for i in (5,0,1,2,3,4):
        p.evaluate(f'goto({i})')
        assert p.locator('#board svg').count()==1
        sheet=fitz.open(stream=p.pdf(prefer_css_page_size=True,print_background=True),filetype='pdf')
        assert len(sheet)==1,(i,len(sheet))
        pdf.insert_pdf(sheet)
    pdf.set_metadata({'title':'Obelisk  /  Which relations survive?','author':'Review Codex Sessions'})
    pdf.set_toc([[1,name,i+1] for i,name in enumerate(p.evaluate('order.map(j=>names[j])'))])
    pdf.save('plates/Field-notes.pdf',garbage=4,deflate=True,no_new_id=True)
    pdf.close()
    with fitz.open('plates/Field-notes.pdf') as doc:
        assert len(doc)==6
        for pg in doc:
            assert len(pg.get_text())>520 and all(pg.rect.contains(fitz.Rect(*v[:4]))for v in pg.get_text('words'))
    for width in [1250,370]:
        p.set_viewport_size(dict(width=width,height=910))
        for i in (5,0,1,2,3,4):
            p.locator('#tabs button').nth((i+1)%6).click()
            assert p.evaluate('document.documentElement.scrollWidth<=innerWidth+1')
            p.locator('#prev').click();p.locator('#next').click()
            for j in range(p.locator('#set button').count()):
                p.locator('#set button').nth(j).click()
                p.evaluate('t=limit;update()')
                assert p.locator('#board svg').count()==1
                if i==5:assert ('Equal replies' if j==0 else 'Different replies') in p.locator('#facts').inner_text()
                if i==0:assert 'Separated' in p.locator('#facts').inner_text()
                if i==1:assert 'Restored' in p.locator('#facts').inner_text()
                if i==4:assert p.evaluate("document.querySelectorAll('#board rect[fill=\"#416377\"]').length===0")
        p.evaluate('goto(0)')
        with p.expect_download() as down:p.locator('#save').click()
        assert down.value.path().read_bytes().startswith(b'<svg')
    assert not errs,errs
    b.close()
    print('six printable plates, two viewport sizes, SVG exports, all fixture and depth controls pass')
