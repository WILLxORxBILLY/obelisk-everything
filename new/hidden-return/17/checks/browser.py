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
    for width in [1120,390]:
        p.set_viewport_size(dict(width=width,height=930))
        for j in range(7):
            p.evaluate('setup('+str(j)+')')
            p.screenshot(path=str(Path(sys.argv[1],f'v{width}-{j}.png')),full_page=True)
            assert p.evaluate("document.documentElement.scrollWidth<=innerWidth")
        assert p.evaluate("""()=>{
        setup(0)
        for(const s of D.service.filter(x=>x.k<=6)){
          el('k').value=s.k-1
          el('k').dispatchEvent(new Event('input',{bubbles:true}))
          el('m').value=s.m
          let v=s.paths.at(-1)
          el('w').value=s.paths.length-1
          for(let t=0;t<=2*s.k;t++){
            el('t').value=t
            draw()
            if(+el('point').textContent!==v.forward[Math.min(t,2*s.k-t)])return false
          }
          if(s.m){
            el('err').value=1; draw()
            if(!el('body').textContent.includes('Wrong inverse'))return false
            el('err').value=0
          }
        }
        setup(1)
        el('h').value=0;el('s').value=3;el('t').value=4;draw()
        if(!el('body').textContent.includes('Delivered 1 · true tag 0'))return false
        for(let q=0;q<2;q++)for(let s=0;s<=8;s++)for(let h=0;h<8;h++){
          el('q').value=q;el('s').value=s;el('h').value=h
          draw()
          D.infer[q][s][h].addresses.forEach((x,i)=>{
            el('t').value=i;draw()
            if(!el('body').innerText.includes('POINT '+x))throw Error('Address mismatch')
          })
        }
        setup(2)
        for(let i=0;i<3;i++){el('copy').value=i;for(let t=0;t<7;t++){el('t').value=t;draw()}}
        setup(3)
        for(let i=0;i<52;i++)for(let a=0;a<4;a++){
          el('d').value=i;el('p').value=a;draw()
          el('t').value=el('t').max;draw()
          let panel=el('body').querySelector('aside .chips')
          if(a&&panel.children.length!==1||panel.querySelector('.mark').textContent!=D.panel.rows[i][0])return false
        }
        setup(4)
        for(let i=0;i<=40;i++){el('err').value=i;draw();if(el('body').innerHTML.includes('NaN'))return false}
        setup(5)
        for(let i=0;i<3;i++){
          el('c').value=i;el('c').dispatchEvent(new Event('input',{bubbles:true}))
          for(let j=0;j<el('b').options.length;j++){
            el('b').value=j;draw()
            if(el('body').textContent.includes('and -1'))return false
          }
        }
        setup(6)
        for(let i=0;i<52;i++)for(let j=0;j<2;j++){
          el('choice').value=i;el('wire').value=j;draw()
          let end=+el('t').max
          for(let t=0;t<=end;t++){
            el('t').value=t;draw()
            if(!el('addr')||t===end&&+el('addr').textContent!==0)return false
          }
        }
        return true}""")
    assert not errors,errors
    print('Offline atlas checked on desktop and phone. Seven experiments, 144 posterior paths, 104 chronological boundary paths, every panel route, every illustrated frontier, 41 errors and all 168 parity masks.')
    b.close()
