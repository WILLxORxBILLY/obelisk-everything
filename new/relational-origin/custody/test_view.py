from pathlib import Path
from playwright.sync_api import sync_playwright
import os,json,shutil,tempfile
src=Path('../custody.html').read_text()
data=json.loads(Path('cases.json').read_text())
names=['P0','P1','P2','P3','P4','P5','A','X','J','W']
errors=[]
with sync_playwright() as pw:
    b=pw.chromium.launch(executable_path=os.getenv('CHROMIUM',shutil.which('chromium')),args=['--no-sandbox','--enable-unsafe-swiftshader'])
    p=b.new_page(viewport=dict(width=1380,height=900),offline=True)
    p.set_default_timeout(90000)
    p.on('pageerror',lambda e:errors.append(str(e)))
    p.set_content(src)
    p.evaluate('document.fonts.ready')
    assert p.evaluate('atlas.status().mode')=='iso'
    p.locator('#view').scroll_into_view_if_needed()
    def camera():
        return p.evaluate("Array.from(document.querySelectorAll('#overlay>*'),a=>a.style.left)")
    pos=camera()
    box=p.locator('#space').bounding_box()
    x,y=box['x']+box['width']/2,box['y']+box['height']/2
    p.mouse.move(x,y);p.mouse.down();p.mouse.move(x+90,y+25,steps=3);p.mouse.up()
    p.wait_for_function("a=>a.some((v,i)=>v!==document.querySelectorAll('#overlay>*')[i].style.left)",arg=pos)
    def save(ext):
        with p.expect_download() as dl:p.locator('#save').click()
        out=dl.value
        assert out.suggested_filename.endswith(ext)
        assert out.path().read_bytes().startswith(b'<svg' if ext=='.svg' else b'\x89PNG')
    save('.png')
    p.locator('#flat').click()
    save('.svg')
    print('Offline 3D, camera motion, PNG and SVG passed')
    for width in [360,390,780,1024,1380]:
        p.set_viewport_size(dict(width=width,height=860))
        p.evaluate("atlas.select('U','probe',1,0,4)")
        w=p.evaluate('document.documentElement.scrollWidth')
        assert w<=width,(w,width)
    print('No page overflow at widths 360, 390, 780, 1024 and 1380')
    p.locator('[data-time="1"][data-who="7"]').click()
    assert p.evaluate('atlas.status().cut')==1 and p.inner_text('#rowname').startswith('X')
    p.locator('[data-row="6"]').first.click()
    assert p.inner_text('#rowname').startswith('A')
    p.locator('#prev').click();assert p.evaluate('atlas.status().cut')==0
    p.locator('#next').click();assert p.evaluate('atlas.status().cut')==1
    p.locator('#loop').click();assert p.evaluate('atlas.status().cut')==4
    p.locator('[data-bank="U"]').click()
    assert p.evaluate('atlas.status().limit')==2
    p.locator('#play').click();p.wait_for_function("atlas.status().cut===2")
    print('Cut, matrix, bank, veto, play and step controls passed')
    tests=[];want=[]
    for bank,words in data.items():
        for label,z in words.items():
            ops=z['ops']
            for f,cuts in enumerate(z['cuts']):
                goal=words['one']['cuts'][f][-1]['values']
                for rule,lim in enumerate([len(ops),z['first']-1 if z['first'] else len(ops),next((u for u,a in enumerate(ops)if a[1]==9),len(ops))]):
                    tests.append([bank,label,f,rule])
                    for k,s in enumerate(cuts[:lim+1]):
                        mask=s['coeff'][7]
                        val=' ⊕ '.join(n for i,n in enumerate(names)if mask>>i&1)
                        ok=[any(a==6 for a,b in ops[:k]),bool(s['path'][7]&64),[6,7] in ops[:k],
                            all(b!=9 for a,b in ops[:k]),s['values']==goal]
                        want.append([k,lim,s,val,ok,''.join(s['gram'])])
    got=p.evaluate("""cases=>{
        const out=[]
        for(const [b,label,f,rule] of cases){
            atlas.select(b,label,f,rule,0)
            for(let i=0;i<=atlas.status().limit;i++){
                atlas.show(i)
                let {cut,limit,s}=atlas.status()
                out.push([cut,limit,s,document.getElementById('parity').textContent,
                    [...document.querySelectorAll('#metrics b')].map(b=>b.textContent==='Yes'),
                    [...document.querySelectorAll('[data-row]')].map(b=>b.textContent).join('')])
            }
        }
        return out
    }""",tests)
    assert got==want
    p=b.new_page(offline=True)
    p.evaluate("HTMLCanvasElement.prototype.getContext=()=>null")
    p.set_content(src)
    assert p.evaluate("atlas.status().mode==='flat' && document.getElementById('iso').disabled")
    assert not errors,errors
    print(len(tests),'settings and',len(got),'accessible cuts match the exact states, input masks, five badges and full tables. Flat fallback passed')
    b.close()
