"""Standalone explorer. Exact archived rows plus literal, in-browser rank-four turn interpreter."""
import base64,json,sys
from pathlib import Path
from playwright.sync_api import sync_playwright
from pypdf import PdfReader,PdfWriter
from io import BytesIO
from physical import initial,records,standard,polar,code
def read(f):return json.loads(Path(f+'.json').read_text())
D={k:read(k) for k in ('net','activation','native','stars')}
D.update(laws={n:sorted(r[0] for r in records(n)) for n in (4,6)},
         serve={k:v['serve'] for k,v in read('code/streams').items()},
         ledger={k:v['serve'] for k,v in read('code/ledger').items()},
         lift=read('lift/result')['examples'],
         traces=[dict(h=h,q=q,run=[r[1:] for r in tr]) for h,q,tr in read('game/traces')])
for k,d in D['net'].items():
    d['init']=initial(d)
    d.pop('names')
    d['op']=base64.b64encode(Path(k+'.bin').read_bytes()[:d['stop']*4]).decode()
dest=Path('evidence')
page=Path('index.html')
page.write_text(Path('template.html').read_text().replace('__DATA__',json.dumps(D,separators=(',',':'))))
def choose(p,i,**opts):
    p.evaluate("o=>{s={...init,...o};render()}",dict(tab=i,**opts))
def inspect(p):
    for j in range(1,7):
        p.keyboard.press(str(j))
        assert p.evaluate('s.tab')==j-1
    p.locator('[data-do=reset]').click()
    p.locator('#n').select_option('4')
    p.locator('#mode').select_option('s')
    p.locator('[data-do=end]').click()
    assert p.evaluate('s.step')==9
    p.locator('[data-do=t4]').click()
    p.locator('[data-do=end]').click()
    assert p.evaluate('s.tick')==4676
    p.evaluate("""()=>{
    for(let n of [4,6]){
      s={...init,n};for(let i=0;i<(n===4?280:D.lift.length);i++){
        s.case=i;s.k=example().run.length;
        if(!game().includes('class="rust">1<'))throw Error('positive proof')}
      for(let r of D.stars[n].rivals)for(let m of ['s','p']){
        let y=run(n,m,r.h,r.q);if(y.code!==r.code||!y.clear)throw Error('star')}
      for(let h of [std(n),D.laws[n].at(-1),D.laws[n][7]])for(let q of charts(n,h)){
        let A=run(n,'s',h,q),C=run(n,'p',h,q);
        if(A.code!==C.code||!A.clear||!C.clear||C.log.filter(e=>e.take).length!==n*(n-2)/2)throw Error('install')
        for(let [a,x] of [[0,0],[9,1],[3,2],[4,10]]) {
          let y=service(n,C.code,a,x,D.ledger[n].turns),b=B(n,h,a,x),
          z=q^(Q(n,h,q,a)?0:range(n).reduce((v,i)=>v|(B(n,h,a,1<<i)<<i),0));
          if(y.key!==run(n,'s',h,z).code||y.x!==(x^(a*b))||y.flags[0]!==b||y.flags[1]!==Q(n,h,q,x)||y.busy)throw Error('service')
        }
      }
    }
    }""")
    for row in D['native']:
        assert p.evaluate("({n,h,q,short})=>run(n,short?'s':'p',h,q).code",row)==row['code']
    print('Offline browser checked positive law filters on all mixed paths provided, both installation networks, stars, 552 literal service calls, six native codes and navigation.')
    p.mouse.move(0,0)

with sync_playwright() as pl:
    b=pl.chromium.launch(executable_path='/usr/bin/chromium',args=['--no-sandbox'])
    p=b.new_page(offline=True,locale='en-US')
    errors=[]
    p.on('pageerror',lambda e:errors.append(str(e)))
    p.set_content(page.read_text())
    p.add_style_tag(content='*{caret-color:transparent!important}')
    assert not errors,errors
    inspect(p)
    for w in [320,390,780,825,960,1240]:
        p.set_viewport_size(dict(width=w,height=930))
        for i,opts in [(j,{}) for j in range(6)]+[(0,dict(step=30)),(1,dict(drive=1)),(4,dict(tick=13652)),(5,dict(mark=0))]:
            choose(p,i,**opts)
            assert p.evaluate('document.documentElement.scrollWidth<=innerWidth'),(i,w,opts)
            if w==390 and not opts:p.screenshot(path=str(dest/f'mobile-{i+1}.png'),full_page=True)
    p.set_viewport_size(dict(width=1190,height=1230))
    p.add_style_tag(content="""nav,.line button,.line input,.tools button:not(.on){display:none}main{padding:20px 32px}
    h1{font-size:42px;margin:8px 0}header{padding-bottom:5px}article,aside{padding:16px}
    .tools,.line{margin:10px 0}footer{margin-top:10px}button,input,select{appearance:none}
    .grid{gap:8px;margin:10px 0}.split,.scores{margin:13px 0}.tile{padding:4px 0}""")
    pdf=PdfWriter()
    for i,opts in enumerate([dict(step=18),dict(mode='s',drive=1),dict(k=21),dict(r=4),dict(tick=13652),dict(j=2)]):
        choose(p,i,**opts)
        height=p.evaluate("Math.ceil(document.querySelector('main').getBoundingClientRect().height)")
        print('Plate',i+1,'height',height)
        assert height<1220
        p.screenshot(path=str(dest/f'plate-{i+1}.png'),clip=dict(x=0,y=0,width=1190,height=height))
        doc=PdfReader(BytesIO(p.pdf(width='1190px',height=str(height+7)+'px',print_background=True)))
        assert len(doc.pages)==1
        assert 'OBELISK' in doc.pages[0].extract_text().upper()
        pdf.add_page(doc.pages[0])
    pdf.add_metadata({'/Title':'Obelisk | The moving reader'})
    pdf.write(dest/'plates.pdf')
    assert len(PdfReader(dest/'plates.pdf').pages)==6
    assert not errors,errors
    print('Chromium',b.version,'offline. Widths 320, 390, 780, 825, 960 and 1240 passed. Six plates and one PDF.')
    b.close()
