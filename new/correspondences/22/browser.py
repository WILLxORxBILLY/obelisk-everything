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
    for j,name in enumerate(['strip','joint','metric']):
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
            for k in ('6','8','9','-1'):
                p.select_option('#extra',k)
                assert ('256accessible' if k in ('6','8')else '128accessible')in svg.text_content()
            p.select_option('#mask','104');p.check('#alt')
            assert '53 · 36' in svg.text_content()
        if j==1:
            for signed in [False,True]:
                p.set_checked('#signed',signed)
                assert p.locator('#ee option').count()==(126 if signed else 63)
                assert p.evaluate('w.length')==(14 if signed else 13)
                p.evaluate("""()=>{const D=$('signed').checked?swords:words;
                    for(const k of Object.keys(D)){
                      let z=[5,5]; for(let a of D[k])z=[E,U].map((g,i)=>apply(g,a,z[i],$('signed').checked)[0])
                      if(z.join(',')!==k)throw Error('bad key')
                    }}""")
                p.evaluate("move(-1)")
                assert p.evaluate("val('step')===w.length-1")
        if j==2:
            p.evaluate('setT(1)');assert 'Fails rank' in svg.text_content()
            p.evaluate('setT(.5)');assert 'Exists' in svg.text_content()
    assert not errors,errors
    p.set_content('<style>@page{size:1120px 680px;margin:0}body{margin:0}svg{display:block;break-after:page}</style>'+''.join(svgs))
    if '--write'in sys.argv:p.pdf(path='Plates.pdf',prefer_css_page_size=True,print_background=True)
    b.close()
print('PASS all 19845 paths, support changes, metric controls and viewport widths')
