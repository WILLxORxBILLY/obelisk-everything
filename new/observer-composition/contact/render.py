from pathlib import Path
from playwright.sync_api import sync_playwright
from pypdf import PdfWriter,PdfReader
from io import BytesIO
import json
def get(x):return json.loads(Path(x+'.json').read_text())
dest=Path('evidence')
D=dict(**get('gate'),audit=get('audit'))
html=Path('desk.html').read_text().replace('__DATA__',json.dumps(D,separators=(',',':')))
Path('index.html').write_text(html)
examples=[{},dict(chart=0),dict(pc=3),dict(orient=1),{},dict(sel=1),dict(node=4)]
with sync_playwright() as pl:
    browser=pl.chromium.launch(executable_path='/usr/bin/chromium',args=['--no-sandbox'])
    p=browser.new_page(offline=True,locale='en-US')
    errors=[]
    p.on('pageerror',lambda e:errors.append(str(e)))
    p.set_content(html)
    assert not errors,errors
    p.evaluate("""()=>{
      window.pick=(i,x)=>{Object.assign(s,init,x,{tab:i});show()}
      if(W[9]!='ABCDEBCDA'||W[24]!='CBADEBADC'||Gamma()!=1||mat[9][24][1]!=1)throw Error('wrong selection')
      for(let h=0;h<256;h++){
        pick(1,{h,chart:h%6})
        if(D.audit.levels[h].E.some((v,i)=>q(1<<i,h)!=v))throw Error('wrong law')
      }
      for(let i=0;i<44;i++)for(let pc=0;pc<9;pc++)pick(2,{i,pc})
      for(let axis=0;axis<3;axis++)for(let orient=0;orient<3;orient++)pick(3,{axis,orient})
      for(let tap=0;tap<2;tap++)for(let dA of D.spectators)for(let dB of D.spectators)pick(4,{tap,dA,dB})
      for(let mark=0;mark<2;mark++)for(let sel=0;sel<2;sel++)pick(5,{sel,mark})
      for(let node=0;node<7;node++)pick(6,{node})
    }""")
    p.keyboard.press('1')
    p.locator('#i').select_option('11')
    assert p.evaluate('s.i')==11
    p.locator('rect[data-i="9"][data-j="24"]').click()
    assert p.evaluate('s.i==9&&s.j==24')
    p.keyboard.press('5')
    p.locator('#dA').select_option('0')
    assert p.evaluate('Gamma()')==0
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
        assert h<1310, (i,h)
        p.screenshot(path=str(dest/f'plate-{i+1}.png'),clip=dict(x=0,y=0,width=1210,height=h))
        part=PdfReader(BytesIO(p.pdf(width='1210px',height=str(h+7)+'px',print_background=True)))
        assert len(part.pages)==1 and 'OBELISK' in part.pages[0].extract_text()
        pdf.add_page(part.pages[0])
    pdf.add_metadata({'/Title':'Observer 44 | Which signed actions compose?'})
    pdf.write(dest/'plates.pdf')
    assert len(PdfReader(dest/'plates.pdf').pages)==7 and not errors,errors
    print('Offline Chromium',browser.version,'all seven panels, 256 refinements, 44 scripts, both phase tables, six widths, seven plates verified.')
    browser.close()
