from cycles import *
from playwright.sync_api import sync_playwright
import fitz,os,shutil
D={k:json.load(open('data/'+k+'.json'))for k in ["cycles","roots","windows","lower"]}
D["G"]={k:v["turn"]["start"] for k,v in json.load(open("inputs.json")).items()}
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
    for i,txt in enumerate(["9 / 9","14,400 pairs","30 / 48","216 / 216","Round 3","12 / 27","27 phases","5 survive"]):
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
        for i in range(8):
            p.locator('#tabs button').nth(i).click()
            assert p.evaluate('document.documentElement.scrollWidth<=innerWidth+1'),(width,i)
            p.locator('#prev').click();p.locator('#next').click()
            assert p.locator('#board svg').count()==1
            assert p.evaluate("Array.from(document.querySelectorAll('svg text')).every(e=>{let q=e.getBBox();return q.x>0&&q.y>0&&q.x+q.width<800&&q.y+q.height<520})"),i
            p.evaluate('t=limit;update()')
            assert p.evaluate('document.documentElement.scrollWidth<=innerWidth+1'),(width,i,'max')
        p.evaluate('goto(0)')
        p.locator('#set button').nth(1).click()
        assert '3 / 9' in p.locator('#facts').inner_text()
        p.evaluate('goto(1)')
        for k in D['roots']:
            p.locator('#set button',has_text=k).click()
            p.locator('#board svg').click(position={'x':115,'y':107})
            assert p.evaluate('t>1')
        p.evaluate('goto(4)')
        p.locator('#set button').last.click()
        assert p.evaluate('page===3&&t===36')
        with p.expect_download()as down:p.locator('#save').click()
        assert down.value.path().read_bytes().startswith(b'<svg')
    assert p.evaluate("""()=>{for(let i of [2,3]){goto(i);for(let j=0;j<=limit;j++){t=j;loop();if(!document.getElementById('facts').innerText.includes(i==3?'216 / 216':'30 / 48'))return false}}return true}""")
    assert not errors,errors
    b.close()
    print('8 plates, 2 offline viewports, SVG export, all 264 step views and bank controls')
