"""Render from the standalone HTML. Check the complete arrays and actual pixels."""
from pathlib import Path
import hashlib,json,sys
from playwright.sync_api import sync_playwright
D=json.loads(Path('data.json').read_text())
with sync_playwright()as p:
    b=p.chromium.launch(executable_path='/usr/bin/chromium')
    page=b.new_page(viewport={'width':1240,'height':940})
    errors=[]
    page.on('pageerror',lambda q:errors.append(str(q)))
    ev=page.evaluate
    page.set_content(Path('index.html').read_text())
    assert not errors,errors
    assert ev('sources')==D
    for i,s in enumerate(['keys','reads','gates','cut']):
        ev('i=>tab(i)',i)
        if i==2:ev('word=A.grid.findIndex(a=>dot(100,a[2]));gates()')
        assert not errors,errors
        shot=page.screenshot(full_page=True)
        out=Path(s+'.png')
        if '--write'in sys.argv:out.write_bytes(shot)
        assert out.read_bytes()==shot
        print(s,hashlib.sha256(shot).hexdigest())
    for w in [1240,1030,820,768,390,320]:
        page.set_viewport_size({'width':w,'height':824})
        for i in range(4):
            page.locator('nav button').nth(i).click()
            assert ev('document.documentElement.scrollWidth')<=w,(i,w)
            assert all(s not in page.locator('main').inner_text()for s in ('undefined','Infinity','NaN'))
            assert ev("Array.from(document.querySelectorAll('canvas')).every(t=>Math.abs(t.offsetHeight-t.height*t.offsetWidth/t.width)<2)")
        page.locator('#fixture').select_option(index=3)
        assert '64 prefixes' in page.locator('main').inner_text()
    ev('''() => {
     const check=(id,n,h,want)=>{
       let c=$(id),g=c.getContext('2d'),a=g.getImageData(0,0,c.width,c.height).data
       let size=c.width/n
       if(c.height!==h*size)throw Error('aspect')
       for(let t=0;t<n*h;t++){
         let i=4*((t%n)*size+c.width*Math.floor(t/n)*size)
         if(a[i]*65536+a[i+1]*256+a[i+2]!==parseInt(want(t).slice(1),16))throw Error(id+' '+t)
       }
     }
     key=145;tab(0)
     for(let [id,w,m]of [['in',32,L.states],['out',16,L.goal]]){
       check(id,w,w,i=>{
         let k=m.indexOf(i);return k<0?light:k===key?focus:(L.goal[k]&127)===(L.goal[key]&127)?teal:ink
       })
     }
     for(let j=0;j<2;j++){
       kind=j;tab(1)
       let S=j?D.six:L
       S.states.forEach((x,k)=>{
         let v=S.masks.reduce((a,q,i)=>a+(dot(x,q)<<i),0)
         if(v!==S.clean[k])throw Error('clean')
         for(let e=0;e<=S.masks.length;e++){
           let r=calc(S,k,e)
           if(r.out!==S.goal[k]||r.s!==(e?S.columns[e-1]:0)||r.u!==(v&((1<<S.pairs.length)-1)))throw Error('transcript')
         }
       })
       S.masks.forEach((z,i)=>{
          chooseError(i)
          let h=S.data.length
          check('parity',h,S.masks.length,t=>{
            let r=Math.floor(t/h)
            return bit(S.masks[r],t%h)?r===i?orange:ink:r===i?focus:light
          })
       })
     }
     tab(2)
     check('cut',64,32,t=>t===word?focus:dot(A.grid[t][2],100)?orange:light)
     A.scalar.forEach((m,i)=>{
       mask=i;gates()
       check('coupled',6,6,t=>dot(A.labels[Math.floor(t/6)]^A.labels[t%6],m.l)?light:teal)
     })
     tab(3)
     F.cases.forEach((z,i)=>{
       selectCase(i)
       let n=z.prefixes.length
       check('sat',n,n,t=>{
         let x=z.prefixes[Math.floor(t/n)],y=z.prefixes[t%n]
         return !t?focus:x===y&&(!+x.slice(0,z.a)||!+x.slice(z.a,z.a+z.b))?teal:light
       })
     })
    }''')
    assert not errors,errors
    print('PASS six widths, 3938 received words, 23 mask matrices, 2048 cut entries, 15 paired tables, 6400 SAT cells, 1280 key and label positions')
    b.close()
