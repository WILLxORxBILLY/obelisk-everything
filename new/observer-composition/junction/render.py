import json,base64,struct,sys
from pathlib import Path
from playwright.sync_api import sync_playwright
from pypdf import PdfReader,PdfWriter
from io import BytesIO
sys.path.insert(0,'machine')
from lower import schedule,T
from physical import P
from three import program,WORDS
def read(name):
    return json.loads(Path(name+'.json').read_text())
def pack(w):
    return base64.b64encode(b''.join(struct.pack('<iHH',*op,*([65535]*(3-len(op)))) for op in w)).decode()
data={k:read('machine/'+k) for k in ('tree','space','ledger','physical')}
data.update(paths=read('machine/traces'),cuts=read('geometry/data')['cuts'],words=T,edge=pack(schedule('edge')),point=pack(P))
_,extra=program('edge')
data.update(three=pack([op[:-1] for op in extra]),kind=''.join(op[-1] for op in extra),letters=WORDS,threeLedger=read('machine/three')['edge'])
page=Path('index.html')
page.write_text(Path('template.html').read_text().replace('__DATA__',json.dumps(data,separators=(',',':'))))
dest=Path('evidence')
def choose(p,i,opts={}):
    p.evaluate('([page,opts])=>{document.activeElement.blur();s={...init,page,...opts};swapCase();draw()}',[i,opts])
def inspect(p):
    p.select_option('#route','1')
    p.click('#inspect')
    assert p.evaluate('sample().ret')==1
    p.click('#rewind')
    assert p.evaluate('s.round')
    p.select_option('#cmd','5')
    assert p.evaluate('sample().status')==0
    p.click('#look')
    p.fill('#at','310841')
    p.press('#at','Enter')
    p.locator('#at').blur()
    assert p.evaluate('s.at')==310840
    p.select_option('#machine','1')
    p.select_option('#cmd','0')
    assert p.evaluate('sample().ret')==1
    p.click('#next');p.press('#next','Enter')
    assert p.evaluate('s.at')==4
    p.click('#rewind')
    assert p.evaluate('s.round')
    p.select_option('#machine','2')
    p.select_option('#cmd','0')
    assert p.evaluate('sample().ret===1 && sample().count===2399462')
    p.click('#rewind')
    assert p.evaluate('s.round')
    p.click('#tab3')
    for i in range(11):
        p.select_option('#k',str(i))
        assert str(data['cuts'][i]['classes']) in p.text_content('.line').replace(',','')
    for i in range(6):
        for j in range(2):choose(p,4,dict(budget=i,bound=j))
    assert p.evaluate('''()=>{
    for(let r=0;r<2;r++){
      let w=r?[4,1]:[1,4]; w=w.concat([1,4,4,4,4,4,4,4])
      for(let j=0;j<10;j++){
        let x=BigInt(D.paths[r][j]),y=BigInt(D.paths[r][j+1])
        let u=actual(edge,45653,x,w[j],56),v=actual(edge,45653,y,0,56)
        if(u.out!==y||v.out!==x||!u.status||!v.status||v.ret!==w[j]||u.ret||u.count!==4664022)return false
        let h=actual(three,45653,x,w[j],56),k=actual(three,45653,y,0,56)
        if(h.out!==y||k.out!==x||!h.status||!k.status||k.ret!==w[j]||h.ret||k.count!==2399462)return false
        if(j<2){
          x=BigInt(D.physical.records[r][j]);y=BigInt(D.physical.records[r][j+1])
          if(actual(point,79,x,w[j],57).out!==y||actual(point,79,y,0,57).out!==x)return false
        }
      }
    }return true}''')
    print('Both 40-call chronological schedules and eight pointed transitions in the two histories passed in the browser. Controls, undo, rejection, keyboard and 11 cuts passed.')
    p.mouse.move(2,2)
with sync_playwright() as pl:
    b=pl.chromium.launch(executable_path='/usr/bin/chromium',args=['--no-sandbox'])
    p=b.new_page(offline=True,locale='en-US')
    errors=[]
    p.on('pageerror',lambda e: errors.append(str(e)))
    p.set_content(page.read_text())
    p.add_style_tag(content='*{animation:none!important;transition:none!important;caret-color:transparent!important}')
    assert not errors,errors
    inspect(p)
    for w in [320,390,780,825,960,1240]:
        p.set_viewport_size(dict(width=w,height=930))
        for i,opts in [(j,{}) for j in range(5)]+[(2,{'machine':1,'at':2499}),(4,{'budget':2}),(2,{'machine':2,'at':182964}),(4,{'budget':5})]:
            choose(p,i,opts)
            assert p.evaluate('document.documentElement.scrollWidth<=innerWidth'),(i,w,opts)
            if w==390 and not opts:
                p.screenshot(path=str(dest/f'mobile-{i+1}.png'),full_page=True)
    p.set_viewport_size(dict(width=1190,height=1100))
    p.add_style_tag(content="""nav,.go,#reset{display:none}main{padding:23px 30px}section{padding:19px}
        h1{font-size:37px;margin-top:13px}svg{max-height:218px}header{padding-bottom:9px}
        .controls{margin:10px 0}.note{margin-top:13px}footer{margin-top:11px}
        *{-webkit-print-color-adjust:exact}""")
    pdf=PdfWriter()
    for i in range(5):
        choose(p,i,{'budget':5} if i==4 else {'machine':2,'at':8} if i==2 else {})
        height=p.evaluate("Math.ceil(document.querySelector('main').getBoundingClientRect().height)")
        print('Plate',i+1,'height',height)
        assert height<1100
        p.screenshot(path=str(dest/f'plate-{i+1}.png'),clip=dict(x=0,y=0,width=1190,height=height))
        doc=PdfReader(BytesIO(p.pdf(width='1190px',height=str(height+6)+'px',print_background=True)))
        assert len(doc.pages)==1
        assert 'OBELISK' in doc.pages[0].extract_text().upper()
        pdf.add_page(doc.pages[0])
    pdf.add_metadata({'/Title':'Obelisk | The junction experiment'})
    pdf.write(dest/'plates.pdf')
    assert len(PdfReader(dest/'plates.pdf').pages)==5
    assert not errors,errors
    print('Chromium',b.version,'offline. Widths 320, 390, 780, 825, 960 and 1240 passed. Five plates and one PDF.')
    b.close()
