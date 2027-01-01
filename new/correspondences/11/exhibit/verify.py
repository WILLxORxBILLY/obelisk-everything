"""Headless geometry, arithmetic, interaction and layout verification."""
from pathlib import Path
import shutil
from playwright.sync_api import sync_playwright
with sync_playwright() as pw:
    b=pw.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox','--enable-unsafe-swiftshader'])
    p=b.new_page(viewport={'width':1300,'height':960})
    errors=[]
    p.on('pageerror',lambda e:errors.append(str(e)))
    p.context.set_offline(True)
    p.set_content(Path('Obelisk.html').read_text())
    print('Renderer',p.evaluate('atlas.view().renderer'))
    assert p.evaluate('''()=>{
    const {mask,scalar,power,mRank,d}=atlas
    const bins=Array(16).fill(0)
    d.all.forEach(c=>bins[mask(c)]++)
    for(let m=0;m<16;m++){
        const q=scalar(m),r=mRank(m)
        if(bins[m]!==120*(r===1))return false
        for(let g=0;g<16;g++)for(let k=1;k<=q;k++){
            const a=power(m,k,g)
            if(a.reduce((s,t)=>s+t*t,0)!==4**k)return false
            if(k<q&&Math.abs(a[0])===2**k)return false
            if(k===q&&a[0]!==2**k*(r===1?-1:1))return false
        }
    }
    if(d.square.map(mask).join()!=='15,3,12,0,5,10,10,5,0,12,3,15')return false
    for(let i=0;i<512;i++){
      const [a,j,k]=d.repairs[i]
      for(let v of [i,(i+1)%512])if(d.hits[a][v]!=='1'||d.hits[j][v]===d.hits[k][v])return false
      for(const e of d.lag[i])for(const v of [i,(i+3)%512])if(!d.E[e].every(h=>d.hits[h][v]==='1'))return false
    }
    return d.lag.flat().length===10780&&d.lag[89].length===Math.min(...d.lag.map(x=>x.length))&&d.lag[57].length===Math.max(...d.lag.map(x=>x.length))
    }'''
    )
    def change(k,v):p.evaluate("([k,v])=>atlas.change(k,v)",[k,v])
    p.get_by_text('Silence',exact=True).click()
    p.locator('[data-call="inspect 0"]').click()
    assert p.evaluate('atlas.S.m')==0
    p.locator('[data-call="m 15"]').last.click()
    change('route',1)
    assert 'A − B' in p.locator('#graphic').text_content()
    change('route',0)
    change('page',2)
    p.evaluate('''()=>{const e=document.querySelector('#graphic svg'),a=new DOMPoint(86,53).matrixTransform(e.getScreenCTM());e.dispatchEvent(new MouseEvent('click',{clientX:a.x,clientY:a.y,bubbles:true}))}''')
    assert p.evaluate('atlas.S.shield')==1
    p.locator('[data-bind=paid]').fill('6')
    assert '4 / 256' in p.locator('#controls').text_content()
    p.locator('[data-bind=paid]').fill('7')
    assert '1 / 256' in p.locator('#controls').text_content()
    change('page',3)
    p.locator('[data-bind=phase]').fill('511')
    assert '511 → 0' in p.locator('#graphic').text_content()
    p.locator('[data-call="phase 0"]').click()
    change('page',4)
    p.locator('[data-bind=flip]').select_option('-1')
    assert '+1' in p.locator('#graphic').text_content()
    change('centre',2)
    p.locator('[data-bind=u]').fill('71')
    assert 'x142' in p.locator('#facts').text_content()
    for w in [320,390,768,920,1300]:
        p.set_viewport_size({'width':w,'height':970})
        for i,k,v in [(0,'family',0),(0,'family',1),(1,'route',0),(1,'route',1),(2,'paid',6),(3,'lag',0),(3,'lag',1),(4,'centre',0),(4,'centre',1),(4,'centre',2),(5,'mode',0),(5,'mode',1),(5,'mode',2)]:
            p.evaluate('''([i,k,v])=>{atlas.S[k]=v;atlas.change('page',i)}''',[i,k,v])
            problem=p.evaluate('''()=>{
                const a=document.querySelector('#graphic'),b=document.querySelector('#stage').getBoundingClientRect()
                if(document.documentElement.scrollWidth>innerWidth+1)return 'width '+document.documentElement.scrollWidth
                if(a.hidden)return false
                const c=a.querySelector('svg').getBoundingClientRect()
                if(c.bottom>b.bottom+1||c.right>b.right+1)return 'SVG overflow'
                return [...a.querySelectorAll('text')].filter(t=>{const r=t.getBoundingClientRect();return r.top<b.top||r.left<b.left||r.right>b.right||r.bottom>b.bottom}).map(t=>t.textContent).join()
            }''')
            assert not problem,(w,i,k,v,problem)
    change('page',0)
    for name in ['extra','labels','spin','pose']:p.locator('#'+name).click()
    downloads=[]
    p.on('download',lambda a: downloads.append(a))
    p.locator('#save').click()
    for i in range(60):
        p.wait_for_timeout(100)
        if len(downloads)==2:break
    assert len(downloads)==2 and all(a.path().stat().st_size>100 for a in downloads),[errors,downloads]
    p.evaluate('''()=>{const c=document.createElement('canvas');HTMLCanvasElement.prototype.getContext=()=>null}''')
    p.set_content(Path('Obelisk.html').read_text())
    assert p.evaluate("atlas.view().renderer==='Vector' && document.querySelectorAll('#ann line').length>10")
    assert not errors,errors
    print('PASS arithmetic, 256 sign choices, 1080 trees, 12 decompositions, 512 starts, 65 layouts, controls, PNG and JSON')
    b.close()
