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
    assert stat(3)=="255" and stat(2)=="0"
    p.locator("aside select").select_option("7");click("First loss");assert stat(3)=="1"
    assert run("""db.L.every(z=>{let g=z.g,mask=A(256).map(d=>g.reduce((r,x,i)=>r+(B(d,x)<<i),0));return z.w.every((e,k)=>{g=write(g,e);mask=mask.map((r,d)=>r&g.reduce((q,x,i)=>q+(B(d,x)<<i),0));return mask.filter(x=>!x).length-1===z.record[k][0]})})""")
    sheet(1)
    assert stat(2)=='20'
    click('Slot 1');assert stat(2)=='39'
    click('Slot 3');assert stat(2)=='36'
    assert run("""R.every(z=>z.events.every((a,i)=>{
      let g=i?z.events[i-1].g:z.initial
      return String(write(g,a.q))===String(a.g)&&C(a.g).size===120
    }))""")
    p.keyboard.press('2');click('U');click('Positive')
    p.locator('[data-k="70"]').click();assert stat(3)=='28/28'
    sheet(3);click('Mixed');click('Finish');assert stat(3)=='2'
    assert run("""R.slice(2).every(z=>z.lines.every((l,h)=>{
        let col=z.rivals[h],c=x=>col[z.values.indexOf(x)],u=a=>total(a.map(c))%3
        return u(l)!==0&&l.every(x=>(c(x)+3-u(l))%3!==c(x))&&z.lines.every((q,i)=>i===h||u(q)===0)
    }))""")
    sheet(4);click("Split it");assert stat(4)!='none'
    assert run("""[0,1].every(b=>{ui('b',b);let z=R[b+2];return A(35).every(i=>{
      ui('t',i+1);return z.lines.filter(l=>l.includes(z.lines[i][S.sel])).length>1})})""")
    sheet(6)
    assert run("""F.growth.every((a,i)=>{let k=new Set([0,i+1]);for(let x of a){
        if(k.has(x))return false
        for(let y of [...k])k.add(x^y)
      }return k.size===256})""")
    run("ui('t',7)");assert stat(3)=='256'
    sheet(7);assert stat(3)=='5'
    click('Two slots');assert stat(3)=='0'
    sheet(8);click('Recipient');assert stat(1)=='2' and stat(2)=='1'
    click('Directed');assert stat(2)=='1,242'
    for el in ['save','vector']:
        with p.expect_download() as e:p.locator('#'+el).click()
        data=Path(e.value.path()).read_text()
        if el=='save':assert len(json.loads(data)['db']['R'])==4
        else:assert data.startswith('<svg') and '<desc>' in data
    n=0
    for w in [320,390,768,940,1150,1440]:
        p.set_viewport_size({'width':w,'height':1000})
        for i in range(1,10):
            sheet(i)
            for j in range(2):
                if j:run(["","ui('t',0)","ui('active',1)","ui('active',0)","ui('b',1)","ui('t',1)","ui('ix',254)","ui('mode',1)","ui('t',4)","ui('ix',12)"][i])
                assert run('document.documentElement.scrollWidth')<=w,(w,i)
                assert run('document.querySelectorAll("svg text").length')>=3,(w,i,j)
                bad=run('[...document.querySelectorAll("svg text")].filter(e=>{let r=e.getBBox();return r.x<0||r.y<0||r.x+r.width>760||r.y+r.height>456}).map(e=>e.textContent)')
                assert not bad,(w,i,bad)
                n+=1
    print(n,'layouts, 4 words, 70 deletion and split tests, 255 kernel witnesses, keyboard, clicks and downloads verified.')
    p.add_style_tag(content='@page{size:1350px 991px;margin:20px 27px} @media print{main{padding:0 6px}.tag{margin-right:5px} #chart svg{max-height:535px}.hero{margin:17px 0} header{padding:8px 0}h1{font-size:40px}aside{font-size:14px}.read div{padding:10px 14px}}')
    p.emulate_media(media='print')
    doc=PdfWriter()
    for i in range(1,10):
        sheet(i)
        part=PdfReader(BytesIO(p.pdf(print_background=True,prefer_css_page_size=True)))
        assert len(part.pages)==1,(i,len(part.pages))
        assert 'OBELISK' in ''.join(part.pages[0].extract_text().split()),part.pages[0].extract_text()[:100]
        doc.append(part)
    doc.add_metadata({'/Title':'Observer 54 | What must survive?','/Author':'Obelisk research'})
    doc.write(out/'plates.pdf')
    assert not errors,errors
    print('9 single-page vector plates. Browser checks passed.')
    b.close()
