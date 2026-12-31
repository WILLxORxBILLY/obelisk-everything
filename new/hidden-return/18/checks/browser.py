from pathlib import Path
from playwright.sync_api import sync_playwright
import shutil,sys
s=Path('atlas/index.html').read_text()
with sync_playwright() as pw:
    b=pw.chromium.launch(executable_path=shutil.which('chromium'))
    p=b.new_page(offline=True)
    errors=[]
    p.on('pageerror',lambda e:errors.append(e.stack))
    p.set_content(s)
    assert not errors,errors
    for width in [1120,390]:
        p.set_viewport_size(dict(width=width,height=930))
        for j in range(6):
            p.evaluate('setup('+str(j)+')')
            p.screenshot(path=str(Path(sys.argv[1],f'v{width}-{j}.png')),full_page=True)
            assert p.evaluate("document.documentElement.scrollWidth<=innerWidth"),(width,j)
        assert p.evaluate("""()=>{
        function set(i,v){el(i).value=v}
        function value(i){return el('body').querySelectorAll('.stat b')[i].textContent}
        setup(0)
        for(let i of R(6))for(let t of [0,8,9,10,11,19]){
           set('fault',i);set('t',t);draw()
           if(t===10 && ((value(2)==='!')!==(i>0&&i<5)))return false
           if(t===19 && (value(0)!=='0'||value(1)!==(i===5?'1/8':'0/8')))return false
        }
        for(let i of R(52))for(let q of R(4)){
           set('d',i);set('fault',0);set('read',q);set('t',10);draw()
           if(+value(2)!==odd(ids[i]&[63,281,1,62][q]))return false
        }
        setup(1)
        for(let i of R(3))for(let d of R(52))for(let l of [0,1,4,6]){
           set('pg',i);set('d',d);set('fail',l);set('r',d%5);draw()
           let x=P[i].path[ids[d]],w=l&&l<=x.length?x.slice(0,l-1)+'!':x
           set('t',w.length);draw()
           if(+value(0)!==P[i].nodes.indexOf(w))return false
           set('t',w.length*2);draw()
           if(+value(0)!==0||+value(1)>d%5)return false
        }
        setup(2)
        for(let i of R(5))for(let r of R(5))for(let t of R(6)){
           set('H',i);set('r',r);set('at',t);draw()
           if(+value(0)!==D.combined[i*5+r].size)return false
        }
        setup(3)
        for(let i of R(4))for(let r of R(5)){
           set('hw',i);set('b',4);set('r',r);draw()
           if(!document.querySelector(i?'.bad':'.ok'))return false
        }
        setup(4)
        for(let w of D.stream){
           set('k',w.k-1);el('k').dispatchEvent(new Event('input',{bubbles:true}))
           set('m',w.m);draw()
           if(+value(1)!==w.fault)return false
        }
        setup(5)
        for(let i of R(52))for(let j of R(4)){
          set('d',i);set('pattern',j);set('leak',i%21)
          for(let t of [0,8,11,16]){
            set('t',t);draw()
            if(+value(0).replaceAll(',','')!==D.routes.rows[ids[i]].examples[j].states[Math.min(t,16-t)][1])return false
          }
          if(value(3)!==i%21+'/20')return false
        }
        return !el('body').innerText.includes('undefined')
        }""")
        print(width,'offline. 6 views, 208 honest scans, 624 round trips, 150 budgets, 20 layouts, 36 streams, 208 routing histories')
    assert not errors,errors
    b.close()
