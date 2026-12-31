from pathlib import Path
from playwright.sync_api import sync_playwright
from pypdf import PdfWriter,PdfReader
from io import BytesIO
import json,base64,lzma,sys
sys.path.insert(0,'splice')
from splice import AX
def get(x):return json.loads(Path(x+'.json').read_text())
dest=Path('evidence')
m=get('mass')
D=dict(mass=m,boot=AX+m['A']+m['B'],tree=get('contacts'),live=get('live'),moves=get('plans'),
    prices={a:list(map(int,r)) for a,*r in map(str.split,Path('motion.tsv').read_text().splitlines())},
    tape=base64.b64encode(lzma.decompress(Path('marked.bin.xz').read_bytes())).decode(),splice=get('splice/results'))
html=Path('desk.html').read_text().replace('__PACK__',json.dumps(D,separators=(',',':')))
Path('index.html').write_text(html)
examples=[{},dict(index=0,row=5,alt=2),dict(cut=12),dict(a=3,goal=1),dict(pc=112607),{},dict(module=4,drop=2)]
with sync_playwright() as pl:
    browser=pl.chromium.launch(executable_path='/usr/bin/chromium',args=['--no-sandbox'])
    p=browser.new_page(offline=True,locale='en-US')
    errors=[]
    p.on('pageerror',lambda e:errors.append(str(e)))
    p.set_content(html)
    assert not errors,errors
    p.evaluate("""()=>{
    const init={...s};window.pick=(i,x)=>{Object.assign(s,init,x,{tab:i});show()}
    if(exec(l.mid).v[l.status]!==1||exec(l.n).changes!==53900||exec(l.n).v.slice(65).some(x=>x))throw Error('tape');
    for(const [i,v] of l.events){if(exec(i).v[l.targets[l.events.findIndex(x=>x[0]==i)]]!=v)throw Error('contact')}
    for(let a=0;a<7;a++)for(let goal=0;goal<3;goal++)pick(3,{a,goal});
    for(let cut=0;cut<34;cut++)for(let variant=0;variant<3;variant++)pick(2,{cut,variant});
    for(let row=0;row<30;row++)for(let alt=0;alt<3;alt++)pick(1,{row,alt});
    for(let k=0;k<8;k++)pick(0,{case:k});
    for(let module=0;module<6;module++)for(let drop=0;drop<3;drop++)pick(6,{module,drop})
    }""")
    p.keyboard.press('5');p.locator('#pc').fill('225214')
    assert p.evaluate('s.pc')==225214
    p.locator('[data-v="112607"]').click()
    assert p.evaluate('s.pc')==112607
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
    pdf.add_metadata({'/Title':'Observer 39 | The source of the turn'})
    pdf.write(dest/'plates.pdf')
    assert len(PdfReader(dest/'plates.pdf').pages)==7 and not errors,errors
    print('Offline Chromium',browser.version,'all seven panels, 40 writes, full inverse, six widths, seven plates verified.')
    browser.close()
