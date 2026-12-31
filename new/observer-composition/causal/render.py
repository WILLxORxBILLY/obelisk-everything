"""Standalone explorer. Exact archived rows plus literal, in-browser two-rank turn interpreter."""
import base64,json,sys
from pathlib import Path
from playwright.sync_api import sync_playwright
from pypdf import PdfReader,PdfWriter
from io import BytesIO
from compose import build
import struct,subprocess
def read(f):return json.loads(Path(f+'.json').read_text())
D=dict(audit=read('recheck'),proof={k:v['proofs'] for k,v in read('trees').items()},role=read('compatible'),arc=read('supplement/results'),run=read('composition'))
D['twins']=json.loads(subprocess.check_output([sys.executable,'-B','-c','import json,twins;print(json.dumps(list(twins.twins(96))))'],cwd='../internal/peer'))
D['tri']=[sum(1<<j for j,(i,k) in enumerate(__import__('itertools').combinations(range(6),2)) if (u>>i)&(u>>k)&1) for u in range(64)]
D['charts']=[q for q in range(64) if sum(((t&656).bit_count()+(q&i).bit_count())%2 for i,t in enumerate(D['tri']))==28]
for n in (4,6):
    I,ops,hooks,answers,A,P,w,g,leaves,info=build(n)
    d=D['run'][str(n)];assert info['digest']==d['digest']
    d.update(init=I,secret=w[g.private],reply=w[g.out],status=w[g.status],ans=answers,A=A,P=P,
             word=base64.b64encode(b''.join(struct.pack('<HH',*o) for o in ops)).decode())
    for row in d['native']:row['packet']=str(row['packet'])
dest=Path('evidence')
page=Path('index.html')
page.write_text(Path('template.html').read_text().replace('__DATA__',json.dumps(D,separators=(',',':'))))
def choose(p,i,**opts):
    p.evaluate("o=>{s={...init,...o};render()}",dict(tab=i,**opts))
def inspect(p):
    p.evaluate("""()=>{
    for(let n of [4,6]){
       let H=lawlist(n),d=D.run[n]
       for(let [h,seq,trace,k,omit] of D.audit[n].trace){
         if(match(n,H,seq).length!==1||match(n,H,trace.filter(t=>t[2])).length!==1)throw Error('trace')
         let R=D.proof[n][h]
         if(omit.some((g,j)=>R.some(([x,y],i)=>B(n,g,x,y)!==+(i!==j))))throw Error('omission')
       }
       for(let r of d.native){
         for(let y of [0,1]){
           let v=simulate(n,r.h,y,d.turns)
           if(v.status!==r.valid||v.reply!==r.reply*y||v.ans.join()!=r.answers.join()||BigInt('0b'+v.A.reverse().join(''))!==BigInt(r.packet))throw Error('execution')
         }
       }
    }
    for(let q of D.charts){s.q=q;render();if(document.querySelectorAll('.score strong')[3].textContent!==(D.role.example.yes.includes(q)?'Fits':'Refuse'))throw Error(q)}
    }""")
    for i in range(1,7):
        p.keyboard.press(str(i));assert p.evaluate('s.tab')==i-1
    p.locator('[data-do=reset]').click()
    p.locator('[data-do=tab4]').click()
    p.locator('[data-do=back]').click();assert p.evaluate('s.tick')==131810
    p.locator('#n').select_option('4');p.locator('[data-do=rival]').click()
    assert p.evaluate('s.h')==22
    p.locator('#tick').fill('77');assert p.evaluate('s.tick')==77
    p.locator('[data-do=next]').click();assert p.evaluate('s.tick')==78
    print('Offline browser matched all laws, omission witnesses, 36 role tests and both private values on six native graphs. Navigation and slider passed.')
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
        for i,opts in [(j,{}) for j in range(6)]+[(4,dict(tick=14505)),(3,dict(ex=0)),(1,dict(n=4,h=22))]:
            choose(p,i,**opts)
            assert p.evaluate('document.documentElement.scrollWidth<=innerWidth'),(i,w,opts)
            if w==390 and not opts:p.screenshot(path=str(dest/f'mobile-{i+1}.png'),full_page=True)
    p.set_viewport_size(dict(width=1190,height=1230))
    p.add_style_tag(content="""nav,.line button,.line input,.tools button:not(.on){display:none}main{padding:20px 32px}
    h1{font-size:42px;margin:8px 0}header{padding-bottom:5px}article,aside{padding:16px}
    .tools,.line{margin:10px 0}footer{margin-top:10px}button,input,select{appearance:none}
    .grid{gap:8px;margin:10px 0}.split,.scores{margin:13px 0}.tile{padding:4px 0}""")
    pdf=PdfWriter()
    for i,opts in enumerate([{},dict(drop=3),dict(step=9),{},dict(tick=14505),dict(ids=1,age=7)]):
        choose(p,i,**opts)
        height=p.evaluate("Math.ceil(document.querySelector('main').getBoundingClientRect().height)")
        print('Plate',i+1,'height',height)
        assert height<1220
        p.screenshot(path=str(dest/f'plate-{i+1}.png'),clip=dict(x=0,y=0,width=1190,height=height))
        doc=PdfReader(BytesIO(p.pdf(width='1190px',height=str(height+7)+'px',print_background=True)))
        assert len(doc.pages)==1
        assert 'OBELISK' in doc.pages[0].extract_text().upper()
        pdf.add_page(doc.pages[0])
    pdf.add_metadata({'/Title':'Obelisk | Causal execution'})
    pdf.write(dest/'plates.pdf')
    assert len(PdfReader(dest/'plates.pdf').pages)==6
    assert not errors,errors
    print('Chromium',b.version,'offline. Widths 320, 390, 780, 825, 960 and 1240 passed. Six plates and one PDF.')
    b.close()
