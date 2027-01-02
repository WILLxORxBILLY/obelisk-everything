from playwright.sync_api import sync_playwright
from pathlib import Path
import runpy,shutil,sys
g=runpy.run_path('frame.py')
with sync_playwright() as pw:
    b=pw.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
    p=b.new_page(viewport=dict(width=1180,height=1000))
    errors=[];p.on('pageerror',lambda e:errors.append(e))
    p.set_content(Path('Atlas.html').read_text())
    assert p.locator('svg').evaluate('e=>[...e.querySelectorAll("text")].every(t=>t.getBBox().x+t.getBBox().width<1140)')
    if len(sys.argv)>1:p.screenshot(path=sys.argv[1])
    states=p.evaluate("""()=>F.flatMap((f,j)=>O.map((x,o)=>{el('ord').value=o;show(j);return ['bit0','bit1','bit2','num4'].map(k=>Number(el(k).textContent))}))""")
    for (ps,j,c),state in zip(g['rows'],states,strict=True):
        assert state==[*g['echo'](ps),g['T'][j],13]
    for k,goal in [('none','1 / 168 distinct records. Literal tag ambiguous.'),('tag','forced.'),('good','168 / 168 distinct records. Literal tag forced.')]:
        p.locator('#'+k).click()
        assert goal in p.locator('#summary').inner_text()
    assert p.evaluate("""()=>Array.from({length:256},(_,i)=>{el('z').value=i;twin();return el('ret0').textContent===el('ret1').textContent&&parseInt(el('ret1').textContent,2)===((i>>4)|((i&15)<<4))}).every(Boolean)""")
    p.set_viewport_size(dict(width=380,height=770))
    p.locator('#extra').click()
    assert p.locator('#bit0').text_content()=='1' and p.locator('#bit2').text_content()=='0'
    assert not errors,errors
    b.close()
print('PASS 168 ordered frames, 3 banks, 256 four-actor twins and mobile controls')
