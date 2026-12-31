from pathlib import Path
from playwright.sync_api import sync_playwright
from pypdf import PdfWriter,PdfReader
from io import BytesIO
import json,base64,lzma
def get(x):return json.loads(Path(x+'.json').read_text())
dest=Path('evidence')
D=dict(price=get('price'),write=get('write'),cases=get('scalar/prices')['cases'],joint=get('joint'),
       tapes={x:base64.b64encode(lzma.decompress(Path(x+'.bin.xz').read_bytes())).decode() for x in
              ['6EHonest','6UHonest','6UCopy','6USplice','6URelocated']})
html=Path('desk.html').read_text().replace('__DATA__',json.dumps(D,separators=(',',':')))
Path('index.html').write_text(html)
examples=[{},dict(p=2),dict(pc=940),{},dict(sign=0),{},dict(m=1)]
with sync_playwright() as pl:
    browser=pl.chromium.launch(executable_path='/usr/bin/chromium',args=['--no-sandbox'])
    p=browser.new_page(offline=True,locale='en-US')
    errors=[]
    p.on('pageerror',lambda e:errors.append(str(e)))
    p.set_content(html)
    assert not errors,errors
    p.evaluate("""()=>{
    window.pick=(i,x)=>{Object.assign(s,init,x,{tab:i});show()}
    for(let k of Object.keys(raw)){
      let r=D.write[k],v=exec(k,r.mid).v,end=exec(k,r.calls)
      if(r.slotsAtRelease.some((d,i)=>v[d]!=r.entries[i])||end.count!=r.changed||end.v.some((x,i)=>x!=(r.boot[i]||0)))throw Error(k)
    }
    for(let t=0;t<2;t++){
      for(let f=0;f<10;f++)for(let j=0;j<4;j++)pick(0,{t,f,j})
      for(let p=0;p<8;p++)for(let n=0;n<2;n++)pick(1,{t,p,n})
    }
    for(let caseId=0;caseId<52;caseId++){pick(3,{caseId});pick(4,{caseId,sign:caseId})}
    for(let m=0;m<4;m++)pick(6,{m})
    for(let err=0;err<=100;err+=5)pick(5,{err})
    }""")
    p.keyboard.press('3');p.locator('#pc').fill('1880')
    assert p.evaluate('s.pc')==1880
    p.locator('[data-v="940"]').first.click()
    assert p.evaluate('s.pc')==940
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
    pdf.add_metadata({'/Title':'Observer 40 | The return path'})
    pdf.write(dest/'plates.pdf')
    assert len(PdfReader(dest/'plates.pdf').pages)==7 and not errors,errors
    print('Offline Chromium',browser.version,'all seven panels, 5 active tapes, full inverse, six widths, seven plates verified.')
    browser.close()
