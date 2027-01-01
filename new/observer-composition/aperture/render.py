"""Exercise the offline document directly, then typeset its computed views."""
from playwright.sync_api import sync_playwright
from pathlib import Path
from io import BytesIO
from reportlab.pdfgen.canvas import Canvas
from reportlab.lib.utils import ImageReader
from pypdf import PdfReader,PdfWriter
html=Path('index.html').read_text()
import os
path=Path(os.getenv('FIGDIR','evidence'))
with sync_playwright()as pl:
 b=pl.chromium.launch(executable_path='/usr/bin/chromium',args=['--no-sandbox','--enable-unsafe-swiftshader'])
 p=b.new_page(viewport=dict(width=1300,height=1150),offline=True,device_scale_factor=1.45)
 errors=[]
 p.on('pageerror',lambda e:errors.append(str(e)))
 p.set_content(html)
 assert p.evaluate("!!renderer && glb().length==166")
 p.evaluate("action('explode',100)")
 assert p.evaluate('glb().some(([n,o])=>o.position.y>.12*1000)')
 p.locator('[data-key=camera]').first.click()
 p.keyboard.press('3')
 p.locator('[data-key=sample]').first.click()
 assert p.evaluate("facts.relative===-1")
 p.locator('[data-key=sample]').last.click()
 assert p.evaluate("facts.relative===1")
 p.keyboard.press('4')
 assert p.evaluate("facts.trace.toString()===R.E.runs.Cross.path.slice(0,97).toString()")
 p.locator('[data-key=detour]').last.click()
 assert p.evaluate("facts.gm===1&&facts.hit===1")
 p.keyboard.press('8')
 p.locator('[data-key=move]').last.click()
 assert p.evaluate('s.pos===20 && facts.roles[facts.ends.input+20][1]===1')
 p.locator('[data-key=move]').first.click()
 p.keyboard.press('ArrowRight')
 assert p.evaluate('s.pos===20')
 p.evaluate("""()=>{
  for(let [key,d] of Object.entries(data.trits)){
    let [m,p,a,b]=key.slice(1,5).split('').map(Number)
    Object.assign(s,{bank:+(key[0]=='U'),m,p,a,b,move:+key.endsWith('M'),pos:42})
    show()
    if(facts.key!=key || facts.series.at(-1).join()!=d.out.join() || facts.roles.at(-1).join()!=wrd().bank.join())throw Error(key)
  }
  action('tab',5)
  for(let [key,d] of Object.entries(data.traces)){
   let [a,b,l,r,k]=key.slice(1).split('').map(Number)
   Object.assign(s,{bank:+(key[0]=='U'),a,b,l,r,k,tick:0})
   show()
   if(facts.key!=key || facts.panels.at(-1).join()!=wrd().bank.join())throw Error(key)
  }
  action('tab',6)
  for(let law=0;law<3;law++)for(let n=0;n<4;n++){
    Object.assign(s,{n,law});show()
    if(facts.histogram.reduce((a,x)=>a+x,0)!=facts.n**2)throw Error('fibre')
  }
 }""")
 with p.expect_download() as dl:p.locator('#export').click()
 assert dl.value.suggested_filename.endswith('Receiver.json')
 print('All 144 mixers and detours, 64 controls, 12 receiver grids, Γ toggles, CAD, keyboard and export passed.')
 p.keyboard.press('9')
 p.locator('[data-key=bank]').first.click()
 p.locator('[data-key=plan]').filter(has_text='Silent substitution').click()
 assert p.evaluate('facts.key==="1001111011" && facts.offered[1]===facts.tests[1].goal[1]')
 p.locator('[data-key=plan]').filter(has_text='Intended').click()
 assert p.evaluate('facts.key==="1101111011"')
 p.evaluate('''()=>{
  for (let bank of [0,1])for (let rail of [0,1,2]){
    Object.assign(s,{bank,rail})
    show()
    const k=facts.feedback.change
    if(!facts.indistinguishable[rail].includes(k))throw Error('wrong substitution')
    action('plan',891^(1024>>k))
    if(facts.offered[rail]!=facts.tests[1].goal[rail])throw Error('broken launch')
  }
 }''')
 print('Routing substitution and recovery passed on both banks and every launch.')
 for w in [320,390,768,900,1170,1440]:
  p.set_viewport_size(dict(width=w,height=970))
  for i in range(9):
   p.evaluate("i=>{Object.assign(s,z0,{tab:i});show()}",i)
   assert p.evaluate('document.documentElement.scrollWidth<=innerWidth'),(i,w)
 print('9 views at 6 widths passed')
 p.set_viewport_size(dict(width=1310,height=1190))
 p.add_style_tag(content="""nav,.tools,#detail,#camera,input[type=range],.strip button{display:none} header{padding-top:14px} main{padding:0 20px} #scene{height:525px} #cursor{display:none} .strip p{margin-top:4px} footer span:last-child{display:none}""")
 pdf=PdfWriter()
 pdf.append('cad/Guide.pdf')
 for i in [0,1,2,3,4,5,6,7,7,8]:
  alt=len(pdf.pages)==11
  p.evaluate("""([i,alt])=>{Object.assign(s,z0,{tab:i},alt?{move:1,pos:20}:i==6?{law:2}:i==5?{tick:30}:i==0?{explode:70}:{});az=null;show()}""",[i,alt])
  p.wait_for_timeout(90)
  raw=p.locator('main').screenshot(type='jpeg',quality=94,animations='disabled')
  paper=BytesIO();im=ImageReader(BytesIO(raw));x,y=im.getSize()
  c=Canvas(paper,pagesize=(x*.54,y*.54),invariant=1)
  c.drawImage(im,0,0,x*.54,y*.54);c.save();paper.seek(0)
  pdf.append(PdfReader(paper))
 pdf.add_metadata({'/Title':'Obelisk 45 | The missing operation','/Author':'Observer research'})
 pdf.write(path/'plates.pdf')
 assert len(PdfReader(path/'plates.pdf').pages)==13 and not errors,errors
 b.close()
 print('13 pages including three engineering plates checked with Chromium',b.version)
 b=pl.chromium.launch(executable_path='/usr/bin/chromium',args=['--no-sandbox','--disable-webgl'])
 p=b.new_page(offline=True)
 p.on('pageerror',lambda e:errors.append(str(e)))
 p.set_content(html)
 p.evaluate('()=>{for(let i=0;i<9;i++)action("tab",i)}')
 assert not errors and p.evaluate("!renderer")
 print('Graphics fallback and alternate data views passed.')
 b.close()
