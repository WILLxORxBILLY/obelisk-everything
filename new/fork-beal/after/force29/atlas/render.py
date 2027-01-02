"""Pixel checks use the standalone report and the separately serialized inputs."""
from pathlib import Path
import json,hashlib,sys
from playwright.sync_api import sync_playwright
data=json.loads(Path('data.json').read_text())
with sync_playwright()as p:
    b=p.chromium.launch(executable_path='/usr/bin/chromium')
    page=b.new_page(viewport={'width':1240,'height':910})
    errors=[]
    page.on('pageerror',lambda e:errors.append(str(e)))
    page.set_content(Path('index.html').read_text())
    assert not errors,errors
    ev=page.evaluate
    assert ev('D')==data
    for i,s in enumerate(['clauses','price','inverse','repair','spectrum','receiver']):
        ev('i=>choose(i)',i)
        assert not errors,errors
        f=Path(s+'.png')
        v=page.screenshot(full_page=True)
        if '--write'in sys.argv:f.write_bytes(v)
        assert f.read_bytes()==v
        print(s,hashlib.sha256(v).hexdigest())
    ev('''()=>{
        const check=(id,w,h,colors)=>{
            let c=$(id),a=c.getContext("2d").getImageData(0,0,c.width,c.height).data,r=c.width/w
            if(c.height!==h*r)throw Error("aspect")
            for(let i=0;i<w*h;i++){
                let k=4*(i%w*r+Math.floor(i/w)*r*c.width)
                if((a[k]<<16|a[k+1]<<8|a[k+2])!==parseInt(colors(i).slice(1),16))throw Error(id+i)
            }
        }
        choose(4)
        check("wave",32,32,i=>({"-3":"#6c2c02","-1":"#dc9254","1":"#75bfc4","3":"#094965"})[W.W[i]])
        for(let j=0;j<4;++j)for(let k=0;k<2;k++){
            fixture=j;slot=k;row=0;choose(0)
            let c=C[j],n=c.X.length,t=c.cases[k],m=1<<t.code.length
            check("casegrid",n,n,i=>c.Q[Math.floor(i/n)][i%n]?i<n?hot:mint:light)
            check("classes",m,n,i=>t.labels[Math.floor(i/m)]===i%m?i<m?hot:ink:light)
        }
        for(let j=0;j<13;j++){
            mut=j;choose(2)
            check("keymap",32,32,i=>K.keys[idx]===i?hot:K.failures[j].includes(i)?mint:K.keys.includes(i)?ink:light)
        }
        for(let i=0;i<8;i++){
            choose(3);setPlan(i)
            let z=G.proof[i],w=new Set([...G.H,...P[i].selected])
            let c=G.demands.map(a=>a.filter(x=>w.has(x)).length)
            if(Math.min(...c)!==i+1||c.length!==4050||!Object.entries(z[5]).every(([a,b])=>c.filter(v=>v===Number(a)).length===b))throw Error("coverage")
        }
        for(let i=0;i<50;i++){
            chip=i;choose(1)
            let t=F[i],q=document.querySelector("main tbody tr").children
            if(Number(q[1].textContent)!==t.minimumWidthProducts||Number(q[0].textContent)!==t.a+t.c+1)throw Error("width")
        }
    }''')
    for j,t in enumerate(data['R']['traces']):
        ev('j=>changeTrace(j)',j)
        assert ev('Array.from(document.querySelectorAll("[data-score]"),x=>Number(x.dataset.score))')==t['recovered']['scores']
        page.locator('main summary').click()
        assert len(page.locator('main details tbody tr').all())==16
        assert ev('Array.from(document.querySelectorAll("main details tbody tr"),x=>x.children[2].innerText===x.children[3].innerText).every(Boolean)')
        ev('i=>selectSign(i)',t['recovered']['winner']^1)
        assert ev('document.querySelector("main details").open')
        assert ev('Array.from(document.querySelectorAll("main details tbody tr"),x=>x.children[2].innerText===x.children[3].innerText).filter(Boolean).length')==8
    for w in [1240,980,812,768,390,320]:
        page.set_viewport_size({'width':w,'height':844})
        for i in range(6):
            page.locator('nav button').nth(i).click()
            assert not errors,errors
            assert ev('document.documentElement.scrollWidth')<=w,(w,i)
            assert ev("Array.from(document.querySelectorAll('canvas')).every(c=>Math.abs(c.offsetHeight-c.height*c.offsetWidth/c.width)<2)")
            assert not any(z in page.locator('main').inner_text()for z in ['NaN','undefined','Infinity'])
        page.locator('nav button').nth(4).click()
        page.locator('canvas').click(position={'x':5,'y':5})
        page.locator('nav button').nth(3).click()
        page.get_by_text('Show a tight demand').click()
        assert ev('G.demands[focus].filter(x=>G.H.includes(x)||P[plan].selected.includes(x)).length===plan+1')
    b.close()
print('PASS 6 plates, 48 signed scores, 6 widths, 8 CNF grids, 13 faults, 50 size rows, 32400 demand hits, 1024 Walsh entries')
