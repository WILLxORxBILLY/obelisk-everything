"""Standalone explorer. Exact archived rows plus literal, in-browser rank-four turn interpreter."""
import base64,json,sys
from pathlib import Path
from playwright.sync_api import sync_playwright
from pypdf import PdfReader,PdfWriter
from io import BytesIO
sys.path[:0]=['rails','priced']
from reuse import gates,spell
from lower import target
from prices import Trial
def read(f):return json.loads(Path(f+'.json').read_text())
q=read('priced/results')
t=Trial([0,1,5,13],[2,6,10],[1,1,1])
for obj,ret in [(q['sparse'],True),(q['sparse']['open'],False)]:
    obj['fixedRows']=t.traces([('baccab' if ret else 'bac',[1,3])]*4,ret)
z=read('priced/six')[-1]
def trace(x,w,s):
    u=[x];m=0
    for a in w:
        i='abcde'.index(a);b=z['actors'][i];m+=z['prices'][i]
        u.append(u[-1]^(b*int(sum((u[-1]>>j&1)*(b>>(j^1)&1) for j in range(6))%2)))
    return dict(x=x,word=w,samples=s,states=u,price=m,readings=[k>>1&1 for k in u],misses=sum(a==b for a,b in zip(u,u[1:])))
w='abacbadcbaedcba'
scan=[trace(i,w,[0,1,3,6,10,15]) for i in range(64)]
fixed=[trace(i,w+w[::-1],[0,1,3,6,10,15]) for i in range(64)]
adapt=[trace(r['x'],r['word'],r['samples']) for r in z['rows']]
for v in [scan,adapt,fixed]:
    assert len({tuple(r['readings'][j] for j in r['samples']) for r in v})==64
    if v is not scan:assert all(r['states'][-1]==r['x'] for r in v)
for a,r in zip(adapt,z['rows']):
    assert a['price']==r['price'] and a['misses']==r['silent'] and ''.join(str(a['readings'][i]) for i in r['samples'])==r['receipt']
q['six']=dict(actors=z['actors'],prices=z['prices'],rows=adapt,fixedRows=fixed,adaptive=z['restoredAdaptive'],fixed=z['restoredFixed'],
              open=dict(rows=scan,fixedRows=scan,adaptive=z['diagnosis'],fixed=z['diagnosis']))
data=dict(prices={k:q[k] for k in ['path','six','sparse']},geom=read('law/geometry'),joint=read('rails/joint'))
for n in (4,6):
    slots,words,_,_=gates(n)
    ops=[[target(op[0]),*op[1:-1],*([0]*(4-len(op))),spell(op)] for op in words]
    data[n]=dict(bin=base64.b64encode(Path(f'law/paths{n}.bin').read_bytes()).decode(),
        samples=read('law/results')[str(n)]['samples'],ops=ops,slots=slots,turns=sum(len(r[3]) for r in ops))
page=Path('index.html')
page.write_text(Path('template.html').read_text().replace('__DATA__',json.dumps(data,separators=(',',':'))))
dest=Path('evidence')
def choose(p,i,**opts):
    p.evaluate('([tab,opts])=>{document.activeElement.blur();s={...init,tab,...opts};draw()}',[i,opts])
def inspect(p):
    p.select_option('#n','4');p.click('[data-do="hard"]')
    p.click('[data-step="4"]')
    assert p.evaluate("s.step===4 && laws[s.n][s.idx].code===0")
    p.keyboard.press('ArrowRight');assert p.evaluate('s.step===5')
    p.click('[data-do="end"]');assert p.evaluate('s.step===8')
    p.click('[data-do="tab2"]');p.select_option('#kind','six');p.select_option('#x','63')
    p.select_option('#mode','fixed');p.select_option('#restore','0')
    assert p.evaluate("s.x===63 && s.restore===0")
    p.click('[data-do="tab4"]');p.select_option('#mark','0')
    assert 'Refusal' in p.locator('#out').inner_text()
    p.click('[data-do="reset"]')
    assert p.evaluate("""()=>{
    for(let n of [4,6]){
     for(let f of laws[n]){let count=0,code=0;
       for(let [i,[u,v,b]] of f.qs.entries()){
        if(B(n,f.h,u,v)!==(b&1))return false;
        if(b&2)count++;if(i<f.k)code|=(b&1)<<i
       }
       if(code!==f.code || count!==n*(n-2)/2)return false
     }
     for(let i=0;i<laws[n].length;i+=n===4?1:541){
      let f=laws[n][i];
      for(let [a,y] of [[1,10],[4,11],[i%(2**n),15]]){
       let r=run(f,n,D[n].turns,a,y),b=B(n,f.h,a,y);
       if(r.code!==f.code||r.a!==a||r.r!==b||r.y!==(y^a*b)||!r.clear)return false
      }
     }
    }
    for(let kind of ['six','sparse','path'])for(let restore of [1,0])for(let mode of ['fixed','adaptive'])
     for(let x of D.prices[kind].rows.map(r=>r.x)){s={...init,kind,restore,mode,x};restoration()}
    return true
    }"""
    )
    print('Checked the JS scalar results and code on all 13,916 laws, 162 complete F18 calls, all price rows, erasure and navigation.')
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
        for i,opts in [(j,{}) for j in range(5)]+[(0,dict(step=24)),(2,dict(kind='six',mode='fixed')),(3,dict(tick=159818)),(4,dict(mark=0))]:
            choose(p,i,**opts)
            assert p.evaluate('document.documentElement.scrollWidth<=innerWidth'),(i,w,opts)
            if w==390 and not opts:p.screenshot(path=str(dest/f'mobile-{i+1}.png'),full_page=True)
    p.set_viewport_size(dict(width=1190,height=1230))
    p.add_style_tag(content="""nav,.line button,.line input,.tools button:not(.on){display:none}main{padding:20px 32px}
    h1{font-size:42px;margin:8px 0}header{padding-bottom:5px}article,aside{padding:16px}
    .tools,.line{margin:10px 0}footer{margin-top:10px}button,input,select{appearance:none}
    .grid{gap:8px;margin:10px 0}.split,.scores{margin:13px 0}.tile{padding:4px 0}""")
    pdf=PdfWriter()
    for i,opts in enumerate([dict(step=24),{},dict(x=4),dict(tick=12),dict(j=4)]):
        choose(p,i,**opts)
        height=p.evaluate("Math.ceil(document.querySelector('main').getBoundingClientRect().height)")
        print('Plate',i+1,'height',height)
        assert height<1220
        p.screenshot(path=str(dest/f'plate-{i+1}.png'),clip=dict(x=0,y=0,width=1190,height=height))
        doc=PdfReader(BytesIO(p.pdf(width='1190px',height=str(height+7)+'px',print_background=True)))
        assert len(doc.pages)==1
        assert 'OBELISK' in doc.pages[0].extract_text().upper()
        pdf.add_page(doc.pages[0])
    pdf.add_metadata({'/Title':'Obelisk | A receipt in motion'})
    pdf.write(dest/'plates.pdf')
    assert len(PdfReader(dest/'plates.pdf').pages)==5
    assert not errors,errors
    print('Chromium',b.version,'offline. Widths 320, 390, 780, 825, 960 and 1240 passed. Five plates and one PDF.')
    b.close()
