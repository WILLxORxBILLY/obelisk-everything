"""Offline test and vector print of the same lab."""
from pathlib import Path
from playwright.sync_api import sync_playwright
from pypdf import PdfWriter,PdfReader
from io import BytesIO
import os,json
out=Path(os.getenv('FIGDIR','evidence'));out.mkdir(exist_ok=True,parents=True)
with sync_playwright()as pw:
    b=pw.chromium.launch(executable_path=os.getenv('CHROMIUM','/usr/bin/chromium'),args=['--no-sandbox'])
    print('Offline Chromium',b.version)
    c=b.new_context(offline=True,viewport={'width':1380,'height':1000})
    p=c.new_page();p.set_default_timeout(3000)
    errors=[];p.on('pageerror',lambda e:errors.append(str(e)))
    p.set_content(Path('index.html').read_text())
    run=p.evaluate
    assert not errors,errors
    def sheet(i):run(f'reset({i})')
    def click(s):p.get_by_role("button",name=s,exact=True).click()
    def stat(i):return run(f"$('.read div:nth-child({i}) b').textContent")
    assert stat(1)=='6'
    click('Start');assert stat(1)=='1'
    assert run("""Z.every(z=>z.events.every((a,i)=>{
      let g=hops(z.word).slice(0,i).reduce(write,z.events[0].g),w=z.word
      let a1=mof(g)
      return String(a1)===String(a.M)&&String(g)===String(a.g)&&pathTo(a1,+w[0],+w[1])[1].length===a.dist+1
    }))""")
    p.keyboard.press('2');assert stat(3)=='1'
    click("Constant");assert stat(3)=='13'
    click('Old degree');assert int(stat(3))>=2
    p.locator('[data-c="12"]').first.click();assert stat(1)=='8'
    sheet(4);assert stat(3)=='4';click('U 01');assert stat(3)=='14'
    sheet(5);click('Closure');assert stat(3)=='33,486'
    for k in range(9):
        run(f"ui('ix',{k})")
        assert int(stat(1)in 'EUV')
    sheet(6);click('All E');assert stat(2)=='24,025'
    sheet(7)
    for e in ['07','16']:p.locator(f'[data-e="{e}"]').click()
    assert stat(2)=='1' and stat(1)=='2'
    click('Undo')
    for _ in range(8):click('One forward')
    assert stat(2)=='8'
    for _ in range(8):click('Undo')
    assert stat(2)=='0'
    assert run("""(()=>{let seen=new Set(),n=0;
     function visit(g,h){if(seen.has(String(g)))throw Error('collision')
      seen.add(String(g));let back=0
      for(let i of I)for(let j of I){let e=i+''+j,v=gate(g,i,j)
       if(v)n++
       if(v===1)visit(write(g,e),h.concat(e))
       if(v===2){back++;if(h.at(-1)!==e)throw Error('reverse')}
      }
      if(back!==+!!h.length)throw Error('parent')
     }
     visit(U,[]);return seen.size===521&&n===1040})()""")
    sheet(8);click('Fifth hit');assert stat(4)=='hit'
    for el in ['save','vector']:
        with p.expect_download() as e:p.locator('#'+el).click()
        data=Path(e.value.path()).read_text()
        if el=='save':assert len(json.loads(data)['db']['forest']['V'])==1242
        else:assert data.startswith('<svg') and '<desc>' in data
    sheet(9)
    for i in range(24):
        run(f"ui('ix',{i})")
        assert stat(4) in ['0','1']
    sheet(10);assert stat(2)=='1'
    for i in range(9):run(f"ui('t',{i})")
    n=0
    for w in [320,390,768,940,1150,1440]:
        p.set_viewport_size({'width':w,'height':1000})
        for i in range(1,11):
            sheet(i)
            for j in range(2):
                if j:run(["","ui('t',0)","ui('mode',1)","ui('m',3)","ui('ix',2)","ui('ix',6)","ui('t',500)","offer('07')","ui('t',5)","ui('ix',19)","ui('t',8)"][i])
                assert run('document.documentElement.scrollWidth')<=w,(w,i)
                assert run('document.querySelectorAll("svg text").length')>=3,(w,i,j)
                if i==5:assert run('document.querySelectorAll("svg rect").length')==1244
                bad=run('[...document.querySelectorAll("svg text")].filter(e=>{let r=e.getBBox();return r.x<0||r.y<0||r.x+r.width>760||r.y+r.height>456}).map(e=>e.textContent)')
                assert not bad,(w,i,bad)
                n+=1
    print(n,'layouts, all 521 cuts, 1040 arcs, grade and distance witnesses, keyboard, clicks and downloads verified.')
    p.add_style_tag(content='@page{size:1350px 991px;margin:20px 27px} @media print{main{padding:0 6px}.tag{margin-right:5px} #chart svg{max-height:535px}.hero{margin:17px 0} header{padding:8px 0}h1{font-size:40px}aside{font-size:14px}.read div{padding:10px 14px}}')
    p.emulate_media(media='print')
    doc=PdfWriter()
    for i in range(1,11):
        sheet(i)
        if i==7:run("offer('07');offer('16')")
        part=PdfReader(BytesIO(p.pdf(print_background=True,prefer_css_page_size=True)))
        assert len(part.pages)==1,(i,len(part.pages))
        assert 'OBELISK' in ''.join(part.pages[0].extract_text().split()),part.pages[0].extract_text()[:100]
        doc.append(part)
    doc.add_metadata({'/Title':'Observer 53 | Which encounters remain possible?','/Author':'Obelisk research'})
    doc.write(out/'plates.pdf')
    assert not errors,errors
    print('10 single-page vector plates. Browser checks passed.')
    b.close()
