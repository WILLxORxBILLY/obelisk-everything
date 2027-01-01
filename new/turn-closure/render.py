from gates import *
from playwright.sync_api import sync_playwright
import fitz,os,shutil
D={k:json.load(open('data/'+k+'.json'))for k in ['atlas','gates','resident']}
html=Path('lab.html').read_text().replace('DATA_HERE',json.dumps(D,separators=(',',':')))
Path('index.html').write_text(html)
with sync_playwright() as tool:
    b=tool.chromium.launch(executable_path=os.environ.get('CHROMIUM',shutil.which('chromium')),args=['--no-sandbox'])
    p=b.new_page(offline=True,viewport={'width':1250,'height':1040})
    errors=[]
    p.on('pageerror',lambda e:errors.append(str(e)))
    p.set_content(Path("index.html").read_text())
    assert not errors,errors
    pdf=fitz.open()
    for i,txt in enumerate(['9 of 9','9 / 27','1,296 / 1,296','14,400 / 14,400','11 / 11','28 turns','Return 0','28 pairs','Input 2']):
        p.evaluate(f'goto({i})')
        assert txt in p.locator('#facts').inner_text(),(i,p.locator('#facts').inner_text())
        page=fitz.open(stream=p.pdf(prefer_css_page_size=True,print_background=True),filetype='pdf')
        assert len(page)==1,(i,len(page))
        pdf.insert_pdf(page)
    pdf.set_toc([[1,n,i+1] for i,n in enumerate(p.evaluate('names'))])
    pdf.save('plates/Atlas.pdf',garbage=4,deflate=True,no_new_id=True)
    pdf.close()
    with fitz.open('plates/Atlas.pdf')as v:
        for page in v:
            assert len(page.get_text())>540 and all(page.rect.contains(fitz.Rect(*x[:4])) for x in page.get_text('words'))
    for width in [1250,370]:
        p.set_viewport_size(dict(width=width,height=938))
        for i in range(9):
            p.locator('#tabs button').nth(i).click()
            assert p.evaluate('document.documentElement.scrollWidth<=innerWidth+1'),(width,i)
            p.locator('#prev').click();p.locator('#next').click()
            assert p.locator('#board svg').count()==1
            assert p.evaluate("Array.from(document.querySelectorAll('svg text')).every(e=>{let q=e.getBBox();return q.x>0&&q.y>0&&q.x+q.width<800&&q.y+q.height<520})"),i
        p.evaluate('goto(1)')
        p.locator('#set button').nth(1).click()
        assert '64 / 64' in p.locator('#facts').inner_text()
        p.evaluate('goto(3)')
        p.locator('#board svg').click(position={'x':125,'y':120})
        p.locator('#set button').nth(1).click()
        assert p.evaluate('page==4 && t==limit')
        p.evaluate('goto(5)')
        for key in D['gates']:
            p.locator('#set select').select_option(key)
            assert p.evaluate("""()=>{for(fault=-1;fault<D.gates[bank].log.length;fault++){
              update();let v=document.querySelector('#facts table tr:last-child td:last-child').textContent;
              if(+v!== (fault<0? D.gates[bank].target:0))return false}return true}""")
        p.evaluate('goto(4)')
        with p.expect_download()as down:p.locator('#save').click()
        assert down.value.path().read_bytes().startswith(b'<svg')
    assert p.evaluate("""()=>{goto(6);for(t=0;t<1024;t++){silent();if(!$('facts').innerText.startsWith('Return '+(t?0:1)))return false}return true}""")
    assert not errors,errors
    b.close()
    print('9 printable plates, 2 offline viewports, SVG export, selection, all inverse controls and 1024 silent tests')
