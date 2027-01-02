"""Browser regression tests and vector plates. No server, network or prior browser state."""
from pathlib import Path
from playwright.sync_api import sync_playwright
from pypdf import PdfWriter,PdfReader
from io import BytesIO
import os,json
out=Path(os.getenv('FIGDIR','evidence'))
out.mkdir(exist_ok=True,parents=True)
with sync_playwright() as pw:
    b=pw.chromium.launch(executable_path=os.getenv('CHROMIUM','/usr/bin/chromium'),args=['--no-sandbox'])
    print('Offline Chromium',b.version)
    c=b.new_context(offline=True,viewport={'width':1380,'height':1000})
    p=c.new_page()
    p.set_default_timeout(2400)
    errors=[]
    p.on('pageerror',lambda e:errors.append(str(e)))
    p.set_content(Path('index.html').read_text())
    run=p.evaluate
    assert not errors,errors
    def sheet(i):run(f'reset({i},0)')
    assert run("""Object.entries(db.banks).every(([n,v])=>{
      for(let i=0;i<8;i++){
        let x=seq(v,db.audit[n].plan[i])
        if(triple(x)!==i||triple(seq(x,echo))!==[0,1,2,3,4,6,5,7][i]||seq(seq(x,echo),echo)+''!==x+'')return false
      }
      for(let a of offers)for(let p of offers){
        let [i,j]=a,[k,l]=p
        let yes=j===k&&new Set([i,j,l]).size===3&&B(v[i],v[j])&&B(v[i],v[l])&&!B(v[j],v[l])
        let z=seq(v,[a,p]),d=decode(z)
        if(!!d.yes!==!!yes||d.back+''!==(yes?v:z)+''||d.e+d.u!==d.yes)return false
      }
      return seq(v,chain)+''===seq(v,detour)+''
    })""")
    print('All 6498 offer pairs, 16 triple preparations and both detours verified.')
    p.locator('#val').fill('7')
    p.get_by_text('Omit',exact=True).click()
    assert run('S.val===7 && S.omit===1')
    p.keyboard.press('2')
    p.locator('[data-k="4"]').click()
    assert run('S.val===4')
    sheet(3)
    p.get_by_text('Reverse',exact=True).first.click()
    assert run('S.j===idx(2,1)')
    p.locator('#i').select_option('0')
    assert run('S.i===0')
    sheet(4)
    p.keyboard.press('ArrowLeft')
    assert run('S.t===2')
    for el in ['save','vector']:
        with p.expect_download() as e:p.locator('#'+el).click()
        data=Path(e.value.path()).read_text()
        if el=='save':assert len(json.loads(data)['db']['audit'])==2
        else:assert data.startswith('<svg') and '<desc>' in data
    p.locator('#reset').click()
    for w in [320,390,768,940,1150,1440]:
        p.set_viewport_size({'width':w,'height':1000})
        for i in range(1,6):
            sheet(i)
            assert run('document.documentElement.scrollWidth')<=w,(w,i)
            assert run('document.querySelectorAll("svg text").length')>=5
            bad=run('[...document.querySelectorAll("svg text")].filter(e=>{let r=e.getBBox();return r.x<0||r.y<0||r.x+r.width>760||r.y+r.height>456}).map(e=>e.textContent)')
            assert not bad,(w,i,bad)
    print('30 layouts, keyboard, click, sliders, refusal states and downloads verified.')
    p.add_style_tag(content='@page{size:1350px 991px;margin:20px 27px} @media print{main{padding:0} #chart svg{max-height:535px}.hero{margin:17px 0} header{padding:8px 0}h1{font-size:41px}aside{font-size:14px}.read div{padding:10px 14px}}')
    p.emulate_media(media='print')
    doc=PdfWriter()
    for i in range(1,6):
        sheet(i)
        if i==3:run('ui("bank",1)')
        if i==5:run('ui("bank",1)')
        part=PdfReader(BytesIO(p.pdf(print_background=True,prefer_css_page_size=True)))
        assert len(part.pages)==1,(i,len(part.pages))
        assert 'OBELISK' in ''.join(part.pages[0].extract_text().split()),part.pages[0].extract_text()[:100]
        doc.append(part)
    doc.add_metadata({'/Title':'Observer 49 | The comparison is the write','/Author':'Obelisk research'})
    doc.write(out/'plates.pdf')
    assert not errors,errors
    print('5 single-page vector plates. Browser checks passed.')
    b.close()
