from pathlib import Path
from playwright.sync_api import sync_playwright
import shutil,sys
s=Path('orders.html').read_text().replace("DATA16",Path('data/orders.json').read_text().strip())
Path('atlas/orders.html').write_text(s)
with sync_playwright() as pw:
    b=pw.chromium.launch(executable_path=shutil.which('chromium'))
    p=b.new_page(offline=True)
    errors=[]
    p.on('pageerror',lambda e:errors.append(e.stack))
    p.set_content(s)
    for width in [1100,390]:
        p.set_viewport_size(dict(width=width,height=980))
        for name,h,siz in [('star',24,26),('edge',2,3),('taps',144,235)]:
            p.select_option('#m',name)
            assert p.inner_text('#num')==str(h) and str(siz) in p.inner_text('#price')
            p.screenshot(path=str(Path(sys.argv[1],name+str(width)+'.png')),full_page=True)
            assert p.evaluate("document.documentElement.scrollWidth<=innerWidth")
            assert p.evaluate("""()=>obj().paths.every(([w,v],k)=>{
               el('k').value=k;el('t').value=w.length;draw();
               for(let j=w.length;j>0;j--){
                 if(+el('undo').textContent!==w[j-1]||+el('tag').textContent!==v[j][0])return false;
                 step()
               }return el('tag').textContent==='0'
            })""")
    assert not errors,errors
    print('Order atlas, 170 histories and every predecessor at both viewport widths')
    b.close()
