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
    for j,name in enumerate(['memory','tree','returns','frontier']):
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
            p.evaluate('set(0,0)');assert svg.text_content().count('50.0%')==2
            p.evaluate('set(100,180)');assert '100.0%' in svg.text_content()
        if j==1:
            p.check('#cut');assert '4 surviving' in svg.text_content()
            p.uncheck('#cut')
            p.evaluate("""()=>{for(let r=2;r<=9;r++){
              $('size').value=r;draw();for(let j=0;j<2**(r-1);j++){
                $('out').value=j;draw();if(!$('paper').textContent.includes('2 surviving'))throw Error('tree')
              }}}""")
        if j==2:
            p.evaluate('best()');assert 'n = 44' in svg.text_content()
            p.evaluate("()=>{$('D').value=10;draw()}");assert '2520' in svg.text_content()
        if j==3:
            assert p.evaluate("JSON.stringify(C[2])===JSON.stringify(price)")
            p.evaluate("budget(38)");assert svg.text_content().count('q = 15')==2
    assert not errors,errors
    p.set_content('<style>@page{size:1120px 680px;margin:0}body{margin:0}svg{display:block;break-after:page}</style>'+''.join(svgs))
    if '--write'in sys.argv:p.pdf(path='Plates.pdf',prefer_css_page_size=True,print_background=True)
    b.close()
print('PASS overlap, 510 tree selections, recurrences, cost curves and both widths')
