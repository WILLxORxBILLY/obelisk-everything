"""Exercise the actual offline document including menu changes and inverse playback."""
from pathlib import Path
import shutil,sys
from playwright.sync_api import sync_playwright
with sync_playwright() as pw:
    browser=pw.chromium.launch(executable_path=shutil.which('chromium'))
    for width in (1170,390):
        p=browser.new_page(offline=True,viewport=dict(width=width,height=930))
        errors=[]
        p.on('pageerror',lambda e:errors.append(e.stack))
        p.set_content(Path('atlas/index.html').read_text())
        for i in range(7):
            p.locator('#tabs button').nth(i).click()
            p.screenshot(path=str(Path(sys.argv[1],f's{width}-{i}.png')),full_page=True)
        assert p.evaluate("""()=>{
        function ok(t){
          E('time').value=t;draw()
          if(+E('time').value!==t||/undefined|NaN/.test(E('body').innerText)||
             document.documentElement.scrollWidth>innerWidth)throw Error([tab,t,JSON.stringify(s)].join(' '))
          return [...document.querySelectorAll('.stats b')].map(x=>x.textContent)
        }
        show(0)
        for(let rank of [6,8]){
          setArg('rank',rank)
          for(let root of range(3))for(let square of range(2))for(let view of range(3)){
            Object.assign(s,{root,square,view})
            let h=ok(4)
            if(h[0]!=='7'||h[2]!==(!view?'hidden':square||root===2?'+':'−'))throw Error(JSON.stringify([s,tab,E("time").value,max(),[...document.querySelectorAll(".stats b")].map(x=>x.textContent)]))
            if(ok(5)[0]!==ok(11)[0]||ok(16)[0]!=='7')throw Error(JSON.stringify([s,tab,E("time").value,max(),[...document.querySelectorAll(".stats b")].map(x=>x.textContent)]))
          }
        }
        show(1)
        for(let mask of range(16)){
          setArg('mask',mask)
          let g=[]
          for(let w of range(5)){
            setArg('w',w)
            if(2*+E('time').value!==max())throw Error(JSON.stringify([s,tab,E("time").value,max(),[...document.querySelectorAll(".stats b")].map(x=>x.textContent)]))
            g.push(ok(max()/2))
            if(ok(max())[2]!=='0')throw Error(JSON.stringify([s,tab,E("time").value,max(),[...document.querySelectorAll(".stats b")].map(x=>x.textContent)]))
          }
          if(g[2][1]!==g[3][1]||(g[2][2]!==g[3][2])!==!!D.fixed[mask].central)throw Error(JSON.stringify([s,tab,E("time").value,max(),[...document.querySelectorAll(".stats b")].map(x=>x.textContent)]))
        }
        show(2)
        for(let v of range(256)){
          s.S=v
          if(+ok(4)[2]!==D.live[s.rank].cube[v].literal*8)throw Error(JSON.stringify([s,tab,E("time").value,max(),[...document.querySelectorAll(".stats b")].map(x=>x.textContent)]))
          if(v===3&&!E('body').innerText.includes('Opposite'))throw Error(JSON.stringify([s,tab,E("time").value,max(),[...document.querySelectorAll(".stats b")].map(x=>x.textContent)]))
        }
        show(3)
        for(let rec of range(17)){
          s.rank=rec%2?8:6;s.mode=rec%3?1:0;s.rec=rec
          let t=rec===16?511:31*rec,g=ok(t)
          if(document.querySelectorAll('.heat button').length!==512 ||
             +g[0]!==t||+E('phase').value!==t||+g[2]!==D.labels[rec].labels[D.packet.phase[t].x%64])throw Error(JSON.stringify([s,tab,E("time").value,max(),[...document.querySelectorAll(".stats b")].map(x=>x.textContent)]))
        }
        show(4)
        for(let plan of range(4))for(let duty of range(3))for(let t of range(17)){
          Object.assign(s,{plan,duty,attempt:t,phase:t*31})
          if(String(ok(t))!==String(ok(16-t)))throw Error(JSON.stringify([s,tab,E("time").value,max(),[...document.querySelectorAll(".stats b")].map(x=>x.textContent)]))
        }
        show(5)
        for(let bin of [1,0]){
          setArg('bin',bin)
          for(let pair of range(4))for(let cut of range(5+2*bin)){
            s.cut=1+cut;s.pair=pair
            for(let t of [0,1,2,3,12])if(ok(t)[1]!==D.bridge.walk[bin].values[pair][t][cut])throw Error(JSON.stringify([s,tab,E("time").value,max(),[...document.querySelectorAll(".stats b")].map(x=>x.textContent)]))
          }
        }
        show(6)
        for(let rank of [6,8]){
          setArg('rank',rank)
          let r=D.shift[s.rank]
          for(let row of r.cases){
            setArg('menu',row.menu.reduce((m,x)=>m|(1<<r.shifts.indexOf(x)),0))
            if(+ok(0)[3]!==row.literal)throw Error('shift size')
          }
          for(let j of range(5)){
            setArg('route',j)
            let h=[0,0]
            for(let t of range(max()/2+1)){
              ok(t)
              if(t)h=banks().act(h,r.orders[j][t-1])
              if(String(h)!==String(r.paths[j][t]))throw Error('shift arithmetic')
              ok(max()-t)
            }
          }
        }
        loadStock()
        let h=ok(4)
        if(String(h)!=='10,16,2,128')throw Error('Stock price')
        let hist=new Map()
        for(let m=1;m<1024;m++){
          s.menu=D.stock.admitted.reduce((v,x,i)=>v|((m>>i&1)<<D.shift[8].shifts.indexOf(x)),0)
          let {scale,nodes}=banks(),key=[Math.log2(nodes.length/scale),scale].join()
          hist.set(key,(hist.get(key)||0)+1)
        }
        for(let [d,k,num] of D.stock.counts)if(hist.get([d,k].join())!==num)throw Error('Stock subsets')
        loadStock()
        return true
        }"""),errors
        p.screenshot(path=str(Path(sys.argv[1],f's{width}-stock.png')),full_page=True)
        assert not errors,errors
        p.close()
        print(width,'offline. Seven views, 36 live settings, 80 held routes, 256 cube signs, 17 records, 204 joint comparisons, 240 readings, 10 shift routes, 1023 stock subsets.')
    browser.close()
