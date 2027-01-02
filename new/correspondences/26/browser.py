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
    for j,name in enumerate(['choice','axes','mask','closure']):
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
            p.evaluate("""()=>{for(let i=0;i<64;i++){setSigns(i);let [r,o,b]=routes[i];if(!str(i,6).match(/^(11|..11|....11)/)&&b)throw Error('sign')}}""")
        if j==1:
            p.evaluate("""()=>{for(let i=0;i<=180;i++){
              let p=weights(i)
              if(Math.abs(p.reduce((a,b)=>a+b,0)-1)>1e-12||(!i&&p[3]>1e-22)||(i==90&&Math.abs(p[3]-1024/3125)>1e-12))throw Error('weights')
            }}""")
        if j==2:
            p.evaluate("""()=>{for(let i=0;i<6561;i++)if(pathInfo(i)[3]==null)throw Error('rank')}""")
        if j==3:
            p.evaluate("()=>{$('rho').value=10;draw()}");assert '1 / 10' in svg.text_content()
    assert not errors,errors
    p.set_content('<style>@page{size:1120px 660px;margin:0}body{margin:0}svg{display:block;break-after:page}</style>'+''.join(svgs))
    if '--write'in sys.argv:p.pdf(path='Plates.pdf',prefer_css_page_size=True,print_background=True)
    b.close()
print('PASS 64 sign words, 181 angles, 6561 paths, closure, SVGs and both widths')
