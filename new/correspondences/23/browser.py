import sys,shutil
from pathlib import Path
from playwright.sync_api import sync_playwright
with sync_playwright()as pw:
    b=pw.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
    p=b.new_page(viewport={'width':1160,'height':1040})
    errors=[];p.on('pageerror',lambda err:errors.append(str(err)))
    p.set_content(Path('atlas.html').read_text())
    assert not errors,errors
    svgs=[]
    for j,name in enumerate(['access','echo','joint','witness']):
        p.evaluate(f'view({j})')
        for w in [360,1160]:
            p.set_viewport_size({'width':w,'height':1040})
            assert p.evaluate('document.documentElement.scrollWidth<=innerWidth'),w
        svg=p.locator('svg')
        s=svg.evaluate('e=>e.outerHTML')+'\n';svgs.append(s)
        a=Path(name+'.svg')
        if '--write' in sys.argv:a.write_text(s)
        assert a.read_text()==s
        if j==0:
            p.check('#strict');assert 'Blocked' in svg.text_content()
            p.select_option('#edge','9');assert 'four-endpoint' in svg.text_content()
        if j==1:
            p.select_option('#back','0');assert '240°' in svg.text_content()
            p.select_option('#back','2');assert 'lost' in svg.text_content()
        if j==2:
            assert p.evaluate('w.length')==16
            p.evaluate("""()=>{for(const [key,word] of Object.entries(swords)){
                let z=[5,5];for(let a of word)z=[E,U].map((g,i)=>apply(g,a,z[i],true)[0])
                if(z.join(',')!==key || Math.max(level(F,z[0]),level(G,z[1]))!==word.filter(a=>a===197).length)throw Error('bad key')
            }}""")
            p.evaluate("move(-1)")
            assert p.evaluate("val('step')===w.length-1")
        if j==3:
            p.evaluate('zero()');assert '0.511' in svg.text_content()
            p.evaluate("()=>{$('p').value=16;draw()}");assert 'Inconclusive' in svg.text_content()
    assert not errors,errors
    p.set_content('<style>@page{size:1120px 680px;margin:0}body{margin:0}svg{display:block;break-after:page}</style>'+''.join(svgs))
    if '--write'in sys.argv:p.pdf(path='Plates.pdf',prefer_css_page_size=True,print_background=True)
    b.close()
print('PASS all 15876 signed paths and costs, edge, phase, witness, viewport widths')
