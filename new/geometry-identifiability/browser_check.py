"""Load the standalone lab offline. Test DOM outcomes and layout, then both policies."""
from pathlib import Path
from playwright.sync_api import sync_playwright
from importlib.metadata import version
from model import length,examples
import os
assert __debug__
with sync_playwright() as api:
    b=api.chromium.launch(executable_path=os.environ.get('CHROMIUM','/usr/bin/chromium'),args=['--no-sandbox'])
    p=b.new_page(offline=True)
    print('Chromium',b.version,'Playwright',version('playwright'))
    p.set_default_timeout(5000)
    errors=[]
    p.on('pageerror',lambda e:errors.append(str(e)))
    p.set_content(Path('index.html').read_text())
    tab=lambda a:p.locator('[data-panel='+a+']').click()
    click=lambda a:p.locator('#'+a).click()
    for w in (320,380,780,870,1100):
        for theme in ['light','dark']:
            p.set_viewport_size({'width':w,'height':940});p.emulate_media(color_scheme=theme)
            for x in ('shapes','local','blind','price'):
                tab(x)
                assert p.evaluate('document.documentElement.scrollWidth<=innerWidth'),(w,x)
                assert p.evaluate('''()=>[...document.querySelectorAll("section:not([hidden]) svg text")].every(el=>{
                    let r=el.getBoundingClientRect(),s=el.ownerSVGElement.getBoundingClientRect();
                    return r.left>=s.left-1&&r.right<=s.right+1&&r.top>=s.top-1&&r.bottom<=s.bottom+1})'''),(w,x)
                if os.getenv('CAPTURE_DIR') and theme=='light' and w in (320,1100):
                    p.screenshot(path=str(Path(os.environ['CAPTURE_DIR'])/f'g{x}{w}.png'),full_page=True)
    tab('shapes')
    F=p.evaluate('B.frames')
    for i in (32,2,1,4,64):
        for j in (32,2,1,4,64):
            answer=p.evaluate("([a,b])=>{$('from').value=a;$('to').value=b;refresh();return [...document.querySelectorAll('#diagrams .num')].map(x=>+x.textContent)}",[i,j])
            assert answer==[length(E)[f.index(i)][f.index(j)] for f,E in zip(F,examples)]
    assert p.evaluate("""()=>B.path.every((x,i)=>seq(8).every(m=>{
        $('pinTrial').value=i; observations=new Set([1,2,3].filter(k=>(m>>(k-1))&1)); pins();
        const choices=B.path.filter(row=>[1,2,3].every(k=>!(m&(1<<(k-1)))||x[k]===row[k]));
        return [...$('pinTable').rows].every((r,j)=>+r.cells[2].textContent===12*choices.filter(z=>z[0]===j).length)
          && (m<4||$('pinAnswer').textContent.includes('forced'));
    }))""")
    click('reset')
    tab('local')
    assert p.evaluate('''()=>B.edges[0].every((_,i)=>{chosen=new Set([i]);reveal();return $('count').textContent==='3 frames remain'})''')
    click('isolate');assert p.locator('#count').inner_text()=='1 frame remains'
    click('clear');assert p.locator('#count').inner_text()=='8 frames remain'
    tab('blind')
    for mode in ('distance','contact'):
        p.select_option('#mode',mode)
        click('advance');click('undo')
        for i in (0,1,2,551,10101,51239):
            p.evaluate('i=>fresh(i)',i);click('end')
            assert p.evaluate("tree===worlds[target].j && log.length<=($('mode').value==='distance'?9:15)")
    tab('price')
    for g in (0,1):
        costs=p.evaluate('''g=>{$('goal').value=g;return seq(61).map(i=>{$('ratio').value=i+100;price();return Math.round(100*Number(document.querySelector('tr.active td:last-child').textContent))})}''',g)
        assert costs==[min(2100,18*i) if g==0 else min(2700,900+15*i) for i in range(100,161)]
    assert not errors,errors
    print('40 responsive views, 25 site pairs, 120 path filters, 12 one-link filters, 12 policy trials, 122 prices, no page errors')
    b.close()
