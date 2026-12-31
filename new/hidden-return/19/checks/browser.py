from pathlib import Path
from playwright.sync_api import sync_playwright
import shutil,sys
with sync_playwright() as pw:
    b=pw.chromium.launch(executable_path=shutil.which('chromium'))
    p=b.new_page(offline=True)
    errors=[]
    p.on('pageerror',lambda e:errors.append(e.stack))
    p.set_content(Path('atlas/index.html').read_text())
    assert not errors,errors
    for width in (1120,390):
        p.set_viewport_size(dict(width=width,height=950))
        for j in range(6):
            p.evaluate('setup('+str(j)+')')
            p.screenshot(path=str(Path(sys.argv[1],f'v{width}-{j}.png')),full_page=True)
            assert p.evaluate('document.documentElement.scrollWidth<=innerWidth'),(width,j)
        s=p.evaluate("""()=>{
        function set(i,v){el(i).value=v}
        function ok(){draw();if(/NaN|undefined/.test(el('body').innerText)||document.documentElement.scrollWidth>innerWidth)throw Error('render '+tab)}
        setup(0)
        for(let i of R(512)){
          set('phase',i);set('policy',i%4);set('depth',i%9);set('rec',i%17);ok()
          let {r,z,y}=state()
          if(r.colors[y]!==r.public[labels.indexOf(z)])return false
        }
        setup(1)
        for(let k of R(3))for(let v of R(6))for(let t of R(7)){
          set('site',v);set('lane',k);set('t',t);ok()
        }
        setup(2)
        for(let i of R(17))for(let t of [0,1,51,63]){set('rec',i);set('reader',t);ok()}
        setup(3)
        for(let j of R(8))for(let h of R(6)){
          set('trial',j);set('slack',h);ok()
          for(let t of [0,trials[j].length,2*trials[j].length]){set('t',t);ok()}
        }
        setup(4)
        for(let h of R(6))for(let j of R(8)){set('slack',h);set('jobs',j);ok()}
        setup(5)
        for(let i of R(17)){set('rec',i);ok()}
        return true
        }""")
        assert s and not errors,errors
        print(width,'offline. Six views, 512 starts, 126 lane cuts, 68 exposures, 48 stops, 48 log budgets, 17 cuts on the advancing packet.')
    b.close()
