from playwright.sync_api import sync_playwright
from pathlib import Path
with sync_playwright() as pw:
    b=pw.chromium.launch(executable_path='/usr/bin/chromium',args=['--no-sandbox'])
    p=b.new_page();errors=[]
    p.on("pageerror",lambda e:errors.append(str(e)))
    p.set_content(Path('atlas.html').read_text())
    print(p.evaluate("""()=>{
    let n=0,j=0,k=0;for(let bank of ['E','U']){
      el('bank').value=bank;tag()
      for(let o of el('hit').options){el('hit').value=o.value;pick()
         for(let i=0;i<=r.path.length+1;i++){shift(i);j++}
         for(let a of [true,false])for(let t of [true,false]){
             el('thin').checked=t;el('reverse').checked=a;grid();n++
         }
      }
    }
    for(let o of el('group').options)for(let s=0;s<4;s++)for(let t=-1;t<9;t++){
       el('group').value=o.value;el('err').value=code(s);wrong=t<0?0:1<<t;report()
       if(!el('answer').innerText.includes('correct'))throw Error('receipt')
       k++
    }
    el('clear').click();tag();if(n!=192||k!=600)throw Error('short run');return [n,j,k]}"""))
    for width in [390,1140]:
        p.set_viewport_size(dict(width=width,height=980))
        p.evaluate("document.querySelectorAll('details').forEach(d=>d.open=true)")
        assert p.evaluate("document.documentElement.scrollWidth<=innerWidth")
        assert p.evaluate("Array.from(document.querySelectorAll('details svg text')).every(t=>t.getBBox().x+t.getBBox().width<1060)")
    assert not errors,errors
    print('PASS windows, frames, noisy reports, 390/1140 px')
    b.close()
