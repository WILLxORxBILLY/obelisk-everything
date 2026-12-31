from pathlib import Path
from playwright.sync_api import sync_playwright
from pypdf import PdfWriter,PdfReader
from io import BytesIO
import json
def get(x):return json.loads(Path(x+'.json').read_text())
dest=Path('evidence')
import csv
D={'drift':get('coupling'),'bound':get('boundary/counts'),'packet':get('packet/packet'),'order':get('order')}
for k in ['clean','damage']:
    d=get(k)
    D[k]={f:d[f] for f in ['width','ops','taps','phases','emitted']}
D['raw']=[[None]*512 for _ in range(8)]
for row in csv.DictReader(open('peer/packet.csv')):
    if row['phase']:D['raw'][int(row['name'])-286][int(row['phase'])]=int(row['leaves'])
html=Path('desk.html').read_text().replace('__DATA__',json.dumps(D,separators=(',',':')))
Path('index.html').write_text(html)
examples=[{},dict(route=3),{},dict(rank=144,mask=14),dict(fault=1),dict(bad=0,bank=0,lock=0),dict(node=7)]
with sync_playwright() as pl:
    browser=pl.chromium.launch(executable_path='/usr/bin/chromium',args=['--no-sandbox'])
    p=browser.new_page(offline=True,locale='en-US')
    errors=[]
    p.on('pageerror',lambda e:errors.append(str(e)))
    p.set_content(html)
    assert not errors,errors
    p.evaluate("""()=>{
      window.pick=(i,x)=>{Object.assign(s,init,x,{tab:i});show()}
      for(let i of [0,1])for(let bank of [0,1])for(let route=0;route<8;route++){
        pick(i,{bank,route})
        if(run().ok!=[0,6,7].includes(route))throw Error('route')
      }
      for(let fault of [0,1])for(let pc of Object.values((fault?D.damage:D.clean).phases))pick(2,{pc,fault})
      for(let mask=0;mask<16;mask++)pick(3,{mask,rank:719-mask})
      for(let fault of [0,1])for(let site=0;site<8;site++)for(let phase of [0,1,25,156,511]){
        pick(4,{site,phase,fault})
        let r=run(),x=D.packet.phase[phase]
        if(!r.rest||r.t.rawX[0]!=x||+r.ok!=D.packet[fault?'damaged':'clean'][x][4])throw Error([site,phase,x])
      }
      for(let bad=0;bad<10;bad++)pick(5,{bad})
      for(let bank of [0,1])for(let lock of [0,1])for(let flip=0;flip<16;flip++)pick(5,{bank,lock,flip})
      for(let node=0;node<8;node++)pick(6,{node})
    }""")
    p.keyboard.press('3')
    p.locator('#route').select_option('4')
    assert p.evaluate('s.route==4 && !run().ok')
    p.locator('#route').blur()
    p.keyboard.press('4')
    p.locator('[data-v="14"][data-k="mask"]').first.click()
    assert p.evaluate('s.mask')==14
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
    pdf.add_metadata({'/Title':'Observer 42 | Common realization'})
    pdf.write(dest/'plates.pdf')
    assert len(PdfReader(dest/'plates.pdf').pages)==7 and not errors,errors
    print('Offline Chromium',browser.version,'all seven panels, eight routes, sixteen masks, both returns, six widths, seven plates verified.')
    browser.close()
