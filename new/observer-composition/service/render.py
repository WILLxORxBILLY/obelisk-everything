import base64,json,sys
from pathlib import Path
from playwright.sync_api import sync_playwright
from pypdf import PdfReader,PdfWriter
from io import BytesIO
def read(f):return json.loads(Path(f+'.json').read_text())
D=dict(**read('confront'),program=base64.b64encode(Path('program.bin').read_bytes()).decode(),panel=read('progress/panel'),bench=read('lower')['Grouped']['summary'])
dest=Path('evidence')
page=Path('index.html')
page.write_text(Path('template.html').read_text().replace('__DATA__',json.dumps(D,separators=(',',':'))))
def choose(p,i,**opts):
    p.evaluate("o=>{s={...init,...o};render()}",dict(tab=i,**opts))
def inspect(p):
    p.evaluate("""()=>{
      for(let b=0;b<=1;b++){
        let [k,v]=[D.bench.cuts,D.bench.cuts.respond]
        let t=simulate(b,83,26,v),a=simulate(b,83,26,k.follow),f=simulate(b,83,26,L)
        if(t.first!==789||t.X[85]!==b||t.X[86]!==26+b||a.second!==code(26+b,5)||f.X.some((x,i)=>x!==f.start[i]))throw Error('consumer')
      }
      for(let i=1;i<=63;i++)for(let y=1;y<16;y++){
        let u=code(i,y)
        if(decode[u]!==i)throw Error('label')
        s.site=i;s.y=y;s.x=0;s.tab=1;render()
      }
      for(let i=0;i<16;i++)for(let j=0;j<3;j++){s.tab=0;s.trial=i;s.binding=j;render()}
    }""")
    for i in range(1,7):
        p.keyboard.press(str(i));assert p.evaluate('s.tab')==i-1
    p.locator('[data-do=reset]').click()
    p.locator('[data-do=tab3]').click()
    p.locator('[data-do=jump3]').click();assert p.evaluate('s.tick')==12846
    p.locator('#secret').select_option('0');p.locator('#tick').fill('132')
    p.locator('[data-do=next]').click();assert p.evaluate('s.tick')==133
    p.mouse.move(0,0)
    print('Offline browser ran both response paths, inverse, 945 codes, all 48 observer/history pairs and keyboard checks.')
with sync_playwright() as pl:
    b=pl.chromium.launch(executable_path='/usr/bin/chromium',args=['--no-sandbox'])
    p=b.new_page(offline=True,locale='en-US')
    errors=[]
    p.on('pageerror',lambda e:errors.append(str(e)))
    p.set_content(page.read_text())
    p.add_style_tag(content='*{caret-color:transparent!important}')
    assert not errors,errors
    inspect(p)
    for w in [320,390,780,825,960,1240]:
        p.set_viewport_size(dict(width=w,height=930))
        for i,opts in [(j,{}) for j in range(6)]+[(3,dict(tick=33050)),(4,dict(run=2,left=62)),(5,dict(goal=1)),(0,dict(trial=14))]:
            choose(p,i,**opts)
            assert p.evaluate('document.documentElement.scrollWidth<=innerWidth'),(i,w,opts)
            if w==390 and not opts:p.screenshot(path=str(dest/f'mobile-{i+1}.png'),full_page=True)
    p.set_viewport_size(dict(width=1190,height=1230))
    p.add_style_tag(content="""nav,.line button,.line input,.tools button:not(.on){display:none}main{padding:20px 32px}
    h1{font-size:42px;margin:8px 0}header{padding-bottom:5px}article,aside{padding:16px}
    .tools,.line{margin:10px 0}footer{margin-top:10px}button,input,select{appearance:none}
    .grid{gap:8px;margin:10px 0}.split,.scores{margin:13px 0}.tile{padding:4px 0}""")
    pdf=PdfWriter()
    for i,opts in enumerate([{}, {},{},dict(tick=14239),dict(run=2),dict(goal=1,copies=2)]):
        choose(p,i,**opts)
        height=p.evaluate("Math.ceil(document.querySelector('main').getBoundingClientRect().height)")
        print('Plate',i+1,'height',height)
        assert height<1220
        p.screenshot(path=str(dest/f'plate-{i+1}.png'),clip=dict(x=0,y=0,width=1190,height=height))
        doc=PdfReader(BytesIO(p.pdf(width='1190px',height=str(height+7)+'px',print_background=True)))
        assert len(doc.pages)==1
        assert 'OBELISK' in doc.pages[0].extract_text().upper()
        pdf.add_page(doc.pages[0])
    pdf.add_metadata({'/Title':'Obelisk | Causal witness atlas'})
    pdf.write(dest/'plates.pdf')
    assert len(PdfReader(dest/'plates.pdf').pages)==6
    assert not errors,errors
    print('Chromium',b.version,'offline. Widths 320, 390, 780, 825, 960 and 1240 passed. Six plates and one PDF.')
    b.close()
