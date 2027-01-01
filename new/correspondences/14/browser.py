from playwright.sync_api import sync_playwright
from pathlib import Path
with sync_playwright() as pw:
    b=pw.chromium.launch(executable_path='/usr/bin/chromium',args=['--no-sandbox'])
    p=b.new_page();errors=[]
    p.on("pageerror",lambda e:errors.append(str(e)))
    p.set_content(Path('atlas.html').read_text())
    assert p.evaluate("""()=>{let n=0; for(let l of D.p){
        el('bank').value=l.tag;el('birth').value=l.k;el('bad').checked=l.bad;draw(true)
        for(let o of el('fault').options)for(let d of [0,1]){
            el('fault').value=o.value;el('delta').checked=d;stopAt(n%10)
            if(!el('decoded').innerText.includes('= '+d+'.'))throw Error('decode')
            n++
        }
    } for(let w of Object.keys(D.routes)){el('route').value=w;for(let j=0;j<=9;j++)stopAt(j)}
    return n}""")==864
    for width in [390,1140]:
        p.set_viewport_size(dict(width=width,height=980))
        p.evaluate("document.querySelectorAll('details').forEach(d=>d.open=true)")
        assert p.evaluate("document.documentElement.scrollWidth<=innerWidth")
        assert p.evaluate("Array.from(document.querySelectorAll('svg text')).every(t=>t.getBBox().x+t.getBBox().width<1100)")
    assert not errors,errors
    print('PASS 864 syndrome choices, 440 route cuts, 390/1140 px')
    b.close()
