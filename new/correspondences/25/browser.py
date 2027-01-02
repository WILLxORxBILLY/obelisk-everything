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
    for j,name in enumerate(['schedule','spectrum','rank','retry']):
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
            p.evaluate("""()=>{for(let t=1;t<8;t++)for(let h=0;h<8;h++){
               $('live').value=t;$('hist').value=h;draw()
               if(!$('paper').textContent.includes('Output bit  '+parity(t&h)))throw Error('history')
            }}""")
        if j==1:
            assert '26.214%' in svg.text_content()
            p.check('#wrong');assert '13.107%' in svg.text_content()
            p.evaluate("""()=>{for(let i=0;i<=50;i++)for(let b of [0,1]){
              let p=spectrum(i/10,b)
              if(Math.abs(p.reduce((a,b)=>a+b,0)-1)>1e-12||(!b&&p[7]>1e-22))throw Error('weights')
            }}""")
        if j==2:
            p.evaluate("()=>{$('size').value=6;draw()}");assert '26,387' in svg.text_content()
        if j==3:
            p.uncheck('#stop');assert '102' in svg.text_content()
    assert not errors,errors
    p.set_content('<style>@page{size:1120px 660px;margin:0}body{margin:0}svg{display:block;break-after:page}</style>'+''.join(svgs))
    if '--write'in sys.argv:p.pdf(path='Plates.pdf',prefer_css_page_size=True,print_background=True)
    b.close()
print('PASS all 56 history selections, 102 spectra, rank, retry and both widths')
