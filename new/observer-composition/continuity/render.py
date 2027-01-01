from pathlib import Path
from playwright.sync_api import sync_playwright
from pypdf import PdfWriter,PdfReader
from io import BytesIO
import json
def get(x):return json.loads(Path(x+'.json').read_text())
dest=Path('evidence')
from screen import JS
D=dict(shift=get('shift'),dual=get('dual'),j=JS,screen=get('screen'),phase=get('phase/phase'),bridge=get('bridge'),times=[get('tape/timelines')[k]for k in ['compare','turn','literal','expanded']])
html=Path('desk.html').read_text().replace('__DATA__',json.dumps(D,separators=(',',':')))
Path('index.html').write_text(html)
examples=[dict(route=4),dict(layer=2),{},dict(epoch=1,pc=453),dict(err=4),{},dict(node=4)]
with sync_playwright() as pl:
    browser=pl.chromium.launch(executable_path='/usr/bin/chromium',args=['--no-sandbox'])
    p=browser.new_page(offline=True,locale='en-US')
    errors=[]
    p.on('pageerror',lambda e:errors.append(str(e)))
    p.set_content(html)
    assert not errors,errors
    p.evaluate("""()=>{
      window.pick=(i,x)=>{Object.assign(s,init,x,{tab:i});show()}
      for(let n of [6,8])for(let u of [0,1]){
        for(let i=0;i<6;i++)for(let bank of [0,1]){
          pick(0,{n,u,case:i,bank})
          for(s.phase=0;s.phase<512;s.phase++){
            let r=live()
            if(r.ok!=[0,3,5].includes(i)||r.r[5]!=T(r.v,r.x))throw Error('live contact')
          }
        }
        for(let route=0;route<6;route++)for(let bank of [0,1])pick(0,{n,u,route,bank})
        pick(0,{n,u,dual:0})
        for(let ext=0;ext<16;ext++)pick(0,{n,u,dual:2,ext})
        for(let layer=0;layer<5;layer++)pick(1,{layer,n,u})
        for(let sg=0;sg<4;sg++)pick(5,{sg,n,u})
      }
      for(let idx=0;idx<16;idx++)for(let code=0;code<4;code++)pick(2,{idx,code})
      for(let epoch=0;epoch<4;epoch++)for(let del=0;del<64;del++)pick(3,{del,epoch,pc:del?9999:1})
      for(let mask=0;mask<=15;mask++)for(let err=0;err<16;err++)pick(4,{mask,err})
      for(let node=0;node<8;node++)pick(6,{node})
    }""")
    p.keyboard.press('3')
    p.locator('[data-k="idx"][data-v="1"]').click()
    assert p.evaluate('s.idx==1')
    p.keyboard.press('4')
    p.locator('#del').select_option('63')
    assert p.evaluate('s.del==63')
    p.mouse.move(0,0)
    def setpage(i):
        p.evaluate('([i,x])=>pick(i,x)',[i,examples[i]])
    for w in [320,390,768,806,980,1240]:
        p.set_viewport_size(dict(width=w,height=900))
        for i in range(7):
            setpage(i)
            assert p.evaluate('document.documentElement.scrollWidth<=innerWidth'),(i,w)
            if w==390:p.screenshot(path=str(dest/f'mobile-{i+1}.png'),full_page=True)
    p.set_viewport_size(dict(width=1210,height=1320))
    p.add_style_tag(content="""nav,input{display:none}main{padding:20px 33px}
    h1{font-size:43px;margin-top:14px}.card{padding:17px}button{appearance:none}*{border-radius:0!important}""")
    pdf=PdfWriter()
    for i in range(7):
        setpage(i)
        h=p.evaluate("Math.ceil(document.querySelector('main').getBoundingClientRect().height)")
        assert h<1310
        p.screenshot(path=str(dest/f'plate-{i+1}.png'),clip=dict(x=0,y=0,width=1210,height=h))
        part=PdfReader(BytesIO(p.pdf(width='1210px',height=str(h+7)+'px',print_background=True)))
        assert len(part.pages)==1 and 'OBELISK' in part.pages[0].extract_text()
        pdf.add_page(part.pages[0])
    pdf.add_metadata({'/Title':'Observer 43 | Who performed the second turn?'})
    pdf.write(dest/'plates.pdf')
    assert len(PdfReader(dest/'plates.pdf').pages)==7 and not errors,errors
    print('Offline Chromium',browser.version,'all seven panels, 512 starts, 64 deletions, 256 sign trials, six widths, seven plates verified.')
    browser.close()
