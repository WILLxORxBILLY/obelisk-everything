import sys,shutil
from pathlib import Path
from playwright.sync_api import sync_playwright
with sync_playwright()as pw:
    b=pw.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
    p=b.new_page(viewport={'width':1160,'height':1040})
    errors=[];p.on('pageerror',lambda err:errors.append(str(err)))
    p.set_content(Path('atlas.html').read_text())
    assert not errors,errors
    assert p.locator('#ee option').count()==p.locator('#uu option').count()==120
    svgs=[]
    for j,name in enumerate(['pair','common','memory']):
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
            assert p.evaluate('frames.at(-1).s.map(s=>s[8])')==[17,65]
            p.click('#reverse')
            assert p.evaluate('frames.at(-1).s.every(s=>String(s)==String(X))')
            p.click('#reverse')
            p.evaluate("()=>{for(let i=0;i<120;i++){$('ee').selectedIndex=i;$('uu').selectedIndex=(i*17)%120;generate()}}")
        if j==1:
            assert 'common events   1' in svg.text_content()
            p.evaluate("pick('SASBSB')");assert 'common events   0' in svg.text_content()
            p.evaluate("pick('SSAB')");assert 'common events   2' in svg.text_content()
            p.click('#play');p.wait_for_function("$('play').textContent==='Play'")
        if j==2:
            p.evaluate("()=>{$('k').value=8;$('n').value=128;redraw()}")
            assert '256 masks' in svg.text_content()
    assert not errors,errors
    p.set_content('<style>@page{size:1120px 680px;margin:0}body{margin:0}svg{display:block;break-after:page}</style>'+''.join(svgs))
    if '--write'in sys.argv:p.pdf(path='Plates.pdf',prefer_css_page_size=True,print_background=True)
    b.close()
print('PASS 120 pairs, inverse, twins, cancellation, playback, large histogram, mobile and desktop')
