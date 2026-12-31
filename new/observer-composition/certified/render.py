from pathlib import Path
from playwright.sync_api import sync_playwright
from pypdf import PdfWriter,PdfReader
from io import BytesIO
import json
def get(x):return json.loads(Path(x+'.json').read_text())
dest=Path('evidence')
D=dict(full=get('receiver/full'),checks=get('checks'),contact=get('receiver/contacts'),ledger=get('receiver/ledger'),
       learn=get('learned/panels'),margins=get('learned/margins'))
html=Path('desk.html').read_text().replace('__DATA__',json.dumps(D,separators=(',',':')))
Path('index.html').write_text(html)
examples=[{},{},{},{},dict(route=4),dict(noise=3),{}]
with sync_playwright() as pl:
    browser=pl.chromium.launch(executable_path='/usr/bin/chromium',args=['--no-sandbox'])
    p=browser.new_page(offline=True,locale='en-US')
    errors=[]
    p.on('pageerror',lambda e:errors.append(str(e)))
    p.set_content(html)
    assert not errors,errors
    p.evaluate("""()=>{
    window.pick=(i,x)=>{Object.assign(s,init,x,{tab:i});show()}
    for(let id of ids)for(let alt=0;alt<2;alt++)pick(0,{id,alt})
    for(let form of [0,75,656,800,432,1023])for(let fresh=0;fresh<2;fresh++)pick(1,{form,fresh})
    if(!reuseCheck())throw Error('repeat counts')
    function reuseCheck(){
      return [0,75,656,800].every(d=>{
        let M=mult(d),n=0
        for(let i=0;i<64;i++)for(let j=0;j<64;j++)n+=M(i,j)!=M(i,M(i,j))
        return n==(d<100?0:1728)})
    }
    for(let sharp of [0,1])pick(2,{sharp})
    for(let miss=0;miss<256;miss++)pick(3,{miss})
    for(let route=0;route<5;route++)for(let i=0;i<4;i++)for(let j=0;j<4;j++)pick(4,{route,i,j})
    for(let noise=0;noise<5;noise++)for(let prior=0;prior<2;prior++)pick(5,{noise,prior})
    for(let r of [5,6,9,32,128])pick(6,{r})
    }""")
    p.keyboard.press('4')
    p.locator('[data-v="183"][data-k="miss"]').first.click()
    assert p.evaluate('s.miss')==183
    p.keyboard.press('2')
    p.locator('#form').select_option('75')
    assert p.evaluate('s.form')==75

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
    pdf.add_metadata({'/Title':'Observer 41 | Certifying geometry'})
    pdf.write(dest/'plates.pdf')
    assert len(PdfReader(dest/'plates.pdf').pages)==7 and not errors,errors
    print('Offline Chromium',browser.version,'all seven panels, 66 installations, all 256 loss sets, all switching pairs, six widths, seven plates verified.')
    browser.close()
