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
    errors=[]
    p.on('pageerror',lambda e:errors.append(str(e)))
    p.set_content(Path('index.html').read_text())
    run=p.evaluate
    assert not errors,errors
    def sheet(i):run(f'reset({i},0)')
    assert run("""db.banks.E.length===8 && Object.entries(db.banks).every(([id,v])=>{
      let wanted=new Set(db.origins[id].map(p=>[p[1],p[3],p[0],p[2]].join('')))
      for(let i of offers){
        let h=step(v,i),u=exit(h)
        if(u.a!==(B(v[i[0]],v[i[1]])?v[i[0]]:0))return false
        for(let j of offers){
           let z=seed(v,i,j)
           if(Boolean(z.ok)!==wanted.has([...i,...j].join('')))return false
        }
      }
      let a=walk(v,0)
      return a[27].raw===1 && a[66].z+''===v+'' && a[67].ok===1 && a[67].z+''===path(v,'Y')+'' && A(67).every(i=>!walk(v,i+1)[67].ok)
    })""")
    print('Both banks, 6,498 offer pairs including idle, exits, cross term, reversal and 134 omitted calls verified.')
    p.locator('#i').select_option('0')
    assert run('S.i')==0 and 'Refuse' in p.locator('.read').inner_text()
    p.keyboard.press('5')
    p.locator('[data-k="66"]').click()
    assert run('S.t')==66
    p.keyboard.press('ArrowRight')
    assert run('S.t')==67
    p.locator('#omit').fill('9')
    assert 'Invalid' in p.locator('.read').inner_text()
    sheet(6)
    for i,x in enumerate(['Pass','Refuse','Refuse','Pass']):
        run('ui("scenario",'+str(i)+')')
        assert x in p.locator('.read').inner_text()
    for el in ['save','vector']:
        with p.expect_download() as e:p.locator('#'+el).click()
        data=Path(e.value.path()).read_text()
        if el=='save':assert len(json.loads(data)['db']['route'])==67
        else:assert data.startswith('<svg') and '<desc>' in data
    p.locator('#reset').click()
    for w in [320,390,768,940,1150,1440]:
        p.set_viewport_size({'width':w,'height':1000})
        for i in range(1,8):
            sheet(i)
            assert run('document.documentElement.scrollWidth')<=w,(w,i)
            assert run('document.querySelectorAll("svg text").length')>=5
            bad=run('[...document.querySelectorAll("svg text")].filter(e=>{let r=e.getBBox();return r.x<0||r.y<0||r.x+r.width>760||r.y+r.height>456}).map(e=>e.textContent)')
            assert not bad,(w,i,bad)
    print('42 layouts, keyboard, click, sliders, refusal states and downloads verified.')
    p.add_style_tag(content='@page{size:1350px 991px;margin:20px 27px} @media print{main{padding:0} #chart svg{max-height:535px}.hero{margin:17px 0} header{padding:8px 0}h1{font-size:41px}aside{font-size:14px}.read div{padding:10px 14px}}')
    p.emulate_media(media='print')
    doc=PdfWriter()
    for i in range(1,8):
        sheet(i)
        if i==3:run('ui("bank",1)')
        if i==5:run('ui("t",67)')
        if i==6:run('ui("scenario",3)')
        part=PdfReader(BytesIO(p.pdf(print_background=True,prefer_css_page_size=True)))
        assert len(part.pages)==1,(i,len(part.pages))
        assert 'OBELISK' in ''.join(part.pages[0].extract_text().split()),part.pages[0].extract_text()[:100]
        doc.append(part)
    doc.add_metadata({'/Title':'Observer 48 | The acquired frame','/Author':'Obelisk research'})
    doc.write(out/'plates.pdf')
    assert not errors,errors
    print('7 single-page vector plates. Browser checks passed.')
    b.close()
