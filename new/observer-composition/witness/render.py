from pathlib import Path
import json,base64
from playwright.sync_api import sync_playwright
from pypdf import PdfReader,PdfWriter
from io import BytesIO
dest=Path('evidence')
D=json.loads(Path('data.json').read_text())
D.update(pairs=json.loads(Path('pairs.json').read_text()),tape=base64.b64encode(Path('fold.bin').read_bytes()).decode())
page=Path('index.html')
page.write_text(Path('desk.html').read_text().replace('__DATA__',json.dumps(D,separators=(',',':'))))
def choose(p,i,**opts):
 p.evaluate('v=>{Object.assign(s,init,v);render()}',dict(tab=i,**opts))
def inspect(p):
 p.evaluate("""()=>{
  function ok(b){if(!b)throw Error('atlas assertion')}
  for(let k=0;k<18;k++)for(let mask=0;mask<16;mask++){Object.assign(s,{k,mask});render()}
  for(let row=0;row<25;row++){Object.assign(s,{tab:2,row});render()}
  let v=run(28455),u=run(56910)
  ok(v.a[203]===1&&v.a[234]+2*v.a[235]+4*v.a[236]===6)
  ok(v.events.length===20&&u.events.length===40&&u.counts[1]===15520&&!u.a.slice(29).some(a=>a))
  ok(run(946).a[54]===18)
 }""")
 for i in range(1,7):
  p.keyboard.press(str(i));assert p.evaluate('s.tab')==i-1
 p.keyboard.press('4')
 p.locator('#cursor').fill('21969')
 assert p.evaluate('s.pc')==21969
 p.locator('[data-key=pc][data-value="21970"]').click()
 assert p.evaluate('s.pc')==21970
 p.mouse.move(0,0)
 print('Verified all 288 history views, 25 signatures, keyboard selection, full tape and inverse.')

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
        for i,opts in [(j,{}) for j in range(6)]+[(3,dict(pc=56910)),(4,dict(age=8)),(1,dict(t=5,h=13)),(0,dict(k=17))]:
            choose(p,i,**opts)
            assert p.evaluate('document.documentElement.scrollWidth<=innerWidth'),(i,w,opts)
            if w==390 and not opts:p.screenshot(path=str(dest/f'mobile-{i+1}.png'),full_page=True)
    p.set_viewport_size(dict(width=1190,height=1230))
    p.add_style_tag(content="""nav,.line button,.line input,.tools button:not(.on){display:none}main{padding:20px 32px}
    h1{font-size:42px;margin:8px 0}header{padding-bottom:5px}article,aside{padding:16px}
    .tools,.line{margin:10px 0}footer{margin-top:10px}button,input,select{appearance:none}
    .grid{gap:8px;margin:10px 0}.split,.scores{margin:13px 0}.tile{padding:4px 0}""")
    pdf=PdfWriter()
    for i,opts in enumerate([{},dict(h=13),dict(row=16),dict(pc=28455),dict(age=5),dict(selector=4)]):
        choose(p,i,**opts)
        height=p.evaluate("Math.ceil(document.querySelector('main').getBoundingClientRect().height)")
        print('Plate',i+1,'height',height)
        assert height<1220
        p.screenshot(path=str(dest/f'plate-{i+1}.png'),clip=dict(x=0,y=0,width=1190,height=height))
        doc=PdfReader(BytesIO(p.pdf(width='1190px',height=str(height+7)+'px',print_background=True)))
        assert len(doc.pages)==1
        assert 'OBELISK' in doc.pages[0].extract_text().upper()
        pdf.add_page(doc.pages[0])
    pdf.add_metadata({'/Title':'Obelisk 38 | PairFold and physical binding'})
    pdf.write(dest/'plates.pdf')
    assert len(PdfReader(dest/'plates.pdf').pages)==6
    assert not errors,errors
    print('Chromium',b.version,'offline. Widths 320, 390, 780, 825, 960 and 1240 passed. Six plates and one PDF.')
    b.close()
